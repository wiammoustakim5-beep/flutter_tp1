import 'package:flutter/material.dart';
import '../models/user.dart';
import 'login_page.dart';

class HomePage extends StatefulWidget {
  const HomePage({super.key});

  @override
  State<HomePage> createState() => _HomePageState();
}

class _HomePageState extends State<HomePage> {
  bool _isAuthenticated = false;
  User? _currentUser;

  // Callback appelé par LoginPage après une connexion réussie
  void _onLoginSuccess(User user) {
    setState(() {
      _isAuthenticated = true;
      _currentUser = user;
    });
  }

  void _logout() {
    setState(() {
      _isAuthenticated = false;
      _currentUser = null;
    });
    Navigator.pop(context); // ferme le Drawer
  }

  void _goToLogin() {
    Navigator.pop(context); // ferme le Drawer
    Navigator.push(
      context,
      MaterialPageRoute(
        builder: (context) => LoginPage(onLogin: _onLoginSuccess),
      ),
    );
  }

  Widget _buildDrawer() {
    if (_isAuthenticated && _currentUser != null) {
      final user = _currentUser!;
      return Drawer(
        child: ListView(
          padding: EdgeInsets.zero,
          children: [
            UserAccountsDrawerHeader(
              accountName: Text(user.name),
              accountEmail: Text(user.email),
              currentAccountPicture: CircleAvatar(
                backgroundColor: Colors.white,
                child: Text(
                  user.getInitials(),
                  style: const TextStyle(
                    fontSize: 24,
                    fontWeight: FontWeight.bold,
                    color: Colors.deepPurple,
                  ),
                ),
              ),
            ),
            ListTile(
              leading: const Icon(Icons.logout),
              title: const Text('Logout'),
              onTap: _logout,
            ),
          ],
        ),
      );
    }

    return Drawer(
      child: ListView(
        padding: EdgeInsets.zero,
        children: [
          const DrawerHeader(
            decoration: BoxDecoration(color: Colors.blue),
            child: Text(
              'Menu',
              style: TextStyle(color: Colors.white, fontSize: 24),
            ),
          ),
          ListTile(
            leading: const Icon(Icons.login),
            title: const Text('Login'),
            onTap: _goToLogin,
          ),
        ],
      ),
    );
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(title: const Text('Accueil')),
      drawer: _buildDrawer(),
      body: Center(
        child: Text(
          _isAuthenticated
              ? 'Bienvenue ${_currentUser!.name} !'
              : 'Vous n\'êtes pas connecté',
          style: const TextStyle(fontSize: 18),
        ),
      ),
    );
  }
}