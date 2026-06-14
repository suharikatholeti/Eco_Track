import 'package:flutter/material.dart';

void main() {
  runApp(const EcoTrackApp());
}

class EcoTrackApp extends StatelessWidget {
  const EcoTrackApp({super.key});

  @override
  Widget build(BuildContext context) {
    return MaterialApp(
      debugShowCheckedModeBanner: false,
      title: 'EcoTrack',
      theme: ThemeData(
        useMaterial3: true,
        scaffoldBackgroundColor: const Color(0xFFF4F6F3),
      ),
      home: const EcoTrackHome(),
    );
  }
}

class EcoTrackHome extends StatefulWidget {
  const EcoTrackHome({super.key});

  @override
  State<EcoTrackHome> createState() => _EcoTrackHomeState();
}

class _EcoTrackHomeState extends State<EcoTrackHome> {
  int selectedIndex = 0;
  int points = 375;
  int streak = 7;

  List<Map<String, dynamic>> challenges = [
    {"title": "Use Public Transport", "xp": 30, "done": false},
    {"title": "Plant a Tree", "xp": 50, "done": false},
    {"title": "Avoid Plastic Bags", "xp": 20, "done": false},
    {"title": "Save Water", "xp": 25, "done": false},
  ];

  @override
  Widget build(BuildContext context) {
    final pages = [
      homePage(),
      challengesPage(),
      rewardsPage(),
      leaderboardPage(),
      profilePage(),
    ];

    return Scaffold(
      appBar: AppBar(
        backgroundColor: const Color(0xFF0B6E4F),
        centerTitle: true,
        title: const Row(
          mainAxisSize: MainAxisSize.min,
          children: [
            Icon(Icons.eco, color: Colors.lightGreen),
            SizedBox(width: 8),
            Text(
              "EcoTrack",
              style: TextStyle(
                color: Colors.white,
                fontWeight: FontWeight.bold,
              ),
            ),
          ],
        ),
      ),
      body: pages[selectedIndex],
      bottomNavigationBar: BottomNavigationBar(
        currentIndex: selectedIndex,
        type: BottomNavigationBarType.fixed,
        backgroundColor: const Color(0xFF0B6E4F),
        selectedItemColor: Colors.lightGreen,
        unselectedItemColor: Colors.white70,
        onTap: (i) => setState(() => selectedIndex = i),
        items: const [
          BottomNavigationBarItem(icon: Icon(Icons.home), label: "Home"),
          BottomNavigationBarItem(icon: Icon(Icons.flag), label: "Challenges"),
          BottomNavigationBarItem(
            icon: Icon(Icons.card_giftcard),
            label: "Rewards",
          ),
          BottomNavigationBarItem(
            icon: Icon(Icons.leaderboard),
            label: "Leaderboard",
          ),
          BottomNavigationBarItem(icon: Icon(Icons.person), label: "Profile"),
        ],
      ),
    );
  }

  Widget homePage() {
    return SingleChildScrollView(
      padding: const EdgeInsets.all(16),
      child: Column(
        children: [
          Card(
            color: Colors.white,
            child: Padding(
              padding: const EdgeInsets.all(16),
              child: Row(
                children: [
                  const CircleAvatar(
                    radius: 30,
                    backgroundColor: Color(0xFFE8F5E9),
                    child: Icon(
                      Icons.person,
                      color: Color(0xFF0B6E4F),
                      size: 35,
                    ),
                  ),
                  const SizedBox(width: 12),
                  Expanded(
                    child: Column(
                      crossAxisAlignment: CrossAxisAlignment.start,
                      children: [
                        const Text(
                          "Good Morning, Greenie! 🌱",
                          style: TextStyle(
                            fontSize: 22,
                            fontWeight: FontWeight.bold,
                            color: Color(0xFF0B6E4F),
                          ),
                        ),
                        Text(
                          "Daily Streak: $streak Days 🔥",
                          style: const TextStyle(fontSize: 16),
                        ),
                      ],
                    ),
                  ),
                  Text(
                    "$points XP",
                    style: const TextStyle(
                      fontSize: 24,
                      fontWeight: FontWeight.bold,
                      color: Color(0xFF0B6E4F),
                    ),
                  ),
                ],
              ),
            ),
          ),
          const SizedBox(height: 15),
          Row(
            children: [
              statCard("CO₂ Saved", "2.45 kg", Icons.cloud, Colors.green),
              statCard("Energy", "1.21 kWh", Icons.bolt, Colors.orange),
            ],
          ),
          Row(
            children: [
              statCard("Water", "152 L", Icons.water_drop, Colors.blue),
              statCard("Challenges", "4", Icons.emoji_events, Colors.purple),
            ],
          ),
          const SizedBox(height: 15),
          const Text(
            "🌿 Today's Challenge 🌿",
            style: TextStyle(
              fontSize: 24,
              fontWeight: FontWeight.bold,
              color: Color(0xFF0B6E4F),
            ),
          ),
          const SizedBox(height: 10),
          Card(
            color: Colors.white,
            child: ListTile(
              leading: const Icon(
                Icons.directions_bus,
                color: Color(0xFF0B6E4F),
              ),
              title: const Text(
                "Use Public Transport",
                style: TextStyle(fontWeight: FontWeight.bold),
              ),
              subtitle: const Text("+30 XP"),
              trailing: ElevatedButton(
                onPressed: () {},
                child: const Text("Mark as Done"),
              ),
            ),
          ),
        ],
      ),
    );
  }

  Widget challengesPage() {
    return ListView.builder(
      padding: const EdgeInsets.all(12),
      itemCount: challenges.length,
      itemBuilder: (context, index) {
        final c = challenges[index];
        return Card(
          color: Colors.white,
          child: ListTile(
            title: Text(c["title"]),
            subtitle: Text("+${c["xp"]} XP"),
            trailing: ElevatedButton(
              onPressed: c["done"]
                  ? null
                  : () {
                      setState(() {
                        c["done"] = true;
                        points += c["xp"] as int;
                      });
                    },
              child: Text(c["done"] ? "Completed" : "Complete"),
            ),
          ),
        );
      },
    );
  }

  Widget rewardsPage() {
    return ListView(
      padding: const EdgeInsets.all(12),
      children: [
        rewardTile("Eco Starter", 100),
        rewardTile("Green Warrior", 250),
        rewardTile("Water Saver", 350),
        rewardTile("Energy Saver", 500),
        rewardTile("Sustainability Champion", 1000),
      ],
    );
  }

  Widget rewardTile(String title, int req) {
    bool unlocked = points >= req;
    return Card(
      child: ListTile(
        leading: Icon(
          unlocked ? Icons.verified : Icons.lock,
          color: unlocked ? Colors.green : Colors.grey,
        ),
        title: Text(title),
        subtitle: Text("$req XP Required"),
      ),
    );
  }

  Widget leaderboardPage() {
    return ListView(
      children: const [
        ListTile(title: Text("🥇 Ravi"), trailing: Text("1200 XP")),
        ListTile(title: Text("🥈 Anjali"), trailing: Text("1000 XP")),
        ListTile(title: Text("🥉 Suharika"), trailing: Text("850 XP")),
        ListTile(title: Text("4. Kiran"), trailing: Text("700 XP")),
      ],
    );
  }

  Widget profilePage() {
    return Padding(
      padding: const EdgeInsets.all(20),
      child: Column(
        children: [
          const CircleAvatar(radius: 50, child: Icon(Icons.person, size: 50)),
          const SizedBox(height: 20),
          const Text(
            "Suharika",
            style: TextStyle(fontSize: 24, fontWeight: FontWeight.bold),
          ),
          const Text("greenhero@gmail.com"),
          const SizedBox(height: 20),
          profileTile("Level", "Green Hero"),
          profileTile("Points", "$points"),
          profileTile("Achievements", "8"),
          profileTile("Trees Planted", "12"),
        ],
      ),
    );
  }

  Widget profileTile(String title, String value) {
    return Card(
      child: ListTile(title: Text(title), trailing: Text(value)),
    );
  }

  Widget statCard(String title, String value, IconData icon, Color color) {
    return Expanded(
      child: Card(
        color: Colors.white,
        child: Padding(
          padding: const EdgeInsets.all(15),
          child: Column(
            children: [
              Icon(icon, color: color, size: 35),
              const SizedBox(height: 10),
              Text(
                value,
                style: TextStyle(
                  color: color,
                  fontSize: 22,
                  fontWeight: FontWeight.bold,
                ),
              ),
              Text(title),
            ],
          ),
        ),
      ),
    );
  }
}
