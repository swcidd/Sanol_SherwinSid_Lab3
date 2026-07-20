import 'package:flutter/material.dart';

void main() => runApp(const ProfileApp());

class ProfileApp extends StatelessWidget {
  const ProfileApp({super.key});

  @override
  Widget build(BuildContext context) {
    return MaterialApp(
      theme: ThemeData.dark().copyWith(
        scaffoldBackgroundColor: const Color(0xFF111111),
        cardTheme: CardThemeData(
          color: const Color(0xFF1A1A1A),
          shape: RoundedRectangleBorder(
            borderRadius: BorderRadius.circular(16),
            side: const BorderSide(color: Color(0x38FF6B1A), width: 1),
          ),
          elevation: 0,
        ),
        appBarTheme: const AppBarTheme(
          backgroundColor: Color(0xFF111111),
          titleTextStyle: TextStyle(
            color: Color(0xFFFF6B1A),
            fontSize: 20,
            fontWeight: FontWeight.bold,
            fontFamily: 'Montserrat',
          ),
          iconTheme: IconThemeData(color: Color(0xFFFF6B1A)),
        ),
        textTheme: const TextTheme(
          bodyMedium: TextStyle(color: Color(0xFFF5F1EA)),
          bodyLarge: TextStyle(color: Color(0xFFF5F1EA)),
          bodySmall: TextStyle(color: Color(0xD9F5F1EA)),
        ),
      ),
      home: Scaffold(
        appBar: AppBar(title: const Text('My Profile')),
        body: Center(
          child: Card(
            margin: const EdgeInsets.all(16),
            child: Padding(
              padding: const EdgeInsets.all(24),
              child: Column(
                mainAxisSize: MainAxisSize.min,
                children: [
                  const CircleAvatar(
                    radius: 50,
                    backgroundColor: Color(0xFFFF6B1A),
                    backgroundImage: AssetImage(
                      'images/Sherwin_TransparentBG1.webp',
                    ),
                  ),
                  const SizedBox(height: 16),
                  const Text(
                    'Sherwin Sid S. Sañol',
                    style: TextStyle(
                      fontFamily: 'Montserrat',
                      fontSize: 28,
                      fontWeight: FontWeight.bold,
                      color: Color(0xFFFF6B1A),
                    ),
                  ),
                  const SizedBox(height: 8),
                  const Text(
                    'Centralian Software Engineering Student',
                    style: TextStyle(fontSize: 10, color: Color(0xD9F5F1EA)),
                  ),
                  const SizedBox(height: 5),
                  const Text(
                    'PIZZA | VIDEOGAMES | CALISTHENICS',
                    style: TextStyle(fontSize: 8, color: Color(0xD9F5F1EA)),
                  ),
                  const SizedBox(height: 24),
                  const StatsRow(),
                ],
              ),
            ),
          ),
        ),
      ),
    );
  }
}

class StatsRow extends StatelessWidget {
  const StatsRow({super.key});

  Widget _statItem(IconData icon, String value, String label) {
    return Expanded(
      child: Card(
        margin: const EdgeInsets.symmetric(horizontal: 4),
        child: Padding(
          padding: const EdgeInsets.symmetric(vertical: 16),
          child: Column(
            mainAxisSize: MainAxisSize.min,
            children: [
              Icon(icon, color: Color(0xFFFF6B1A), size: 24),
              SizedBox(height: 8),
              Text(
                value,
                style: const TextStyle(
                  fontSize: 20,
                  fontWeight: FontWeight.bold,
                  color: Color(0xFFF5F1EA),
                  fontFamily: 'Montserrat',
                ),
              ),
              Text(
                label,
                style: const TextStyle(
                  fontSize: 12,
                  color: Color(0xD9F5F1EA),
                  fontFamily: 'Inter',
                ),
              ),
            ],
          ),
        ),
      ),
    );
  }

  @override
  Widget build(BuildContext context) {
    return SizedBox(
      width: 320,
      child: Row(
        children: [
          _statItem(Icons.post_add, '8', 'Posts'),
          _statItem(Icons.people, '249', 'Followers'),
          _statItem(Icons.person_add, '295', 'Following'),
        ],
      ),
    );
  }
}
