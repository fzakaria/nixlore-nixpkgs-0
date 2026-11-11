From: "Keenan Weaver" <keenanweaver@protonmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 4/6] exult: look for game data in ~/.exult
Date: Wed, 11 Nov 2026 21:49:20 +0000
Message-ID: <586923.patch.691d828a93b1@nixpkgs.nixlore.dev>
In-Reply-To: <586923@nixpkgs.nixlore.dev>
References: <586923@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/586923/commits/691d828a93b18148943fbd970bf2840aabafc8e1
X-GitHub-Login: keenanweaver
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/by-name/ex/exult/game-data-in-home.patch | 42 +++++++++++++++++++
 pkgs/by-name/ex/exult/package.nix             |  5 ++-
 2 files changed, 46 insertions(+), 1 deletion(-)
 create mode 100644 pkgs/by-name/ex/exult/game-data-in-home.patch

diff --git a/pkgs/by-name/ex/exult/game-data-in-home.patch b/pkgs/by-name/ex/exult/game-data-in-home.patch
new file mode 100644
index 000000000000..91a00fe3c0b3
--- /dev/null
+++ b/pkgs/by-name/ex/exult/game-data-in-home.patch
@@ -0,0 +1,42 @@
+diff --git a/exultmenu.cc b/exultmenu.cc
+index 8873159..3551013 100644
+--- a/exultmenu.cc
++++ b/exultmenu.cc
+@@ -399,7 +399,6 @@ BaseGameInfo* ExultMenu::run() {
+ 				= "Please add the games in File Sharing";
+ 		const char close_screen_msg[] = "Touch screen for help!";
+ #else
+-		const char game_missing_msg[] = "Please edit the configuration file.";
+ 		const char close_screen_msg[] = "Press ESC to exit.";
+ #endif
+ 		// Create our message and programatically center it.
+@@ -408,9 +407,9 @@ BaseGameInfo* ExultMenu::run() {
+ 				"",
+ 				"To play you need the static data for either",
+ 				R"("The Black Gate" or "Serpent Isle".)",
+-				game_missing_msg,
+-				"",
+-				"",
++				"Please copy the GAMEDAT and STATIC directories",
++				"from either to the appropriate game directory",
++				"in ~/.exult/ (e.g. ~/.exult/blackgate).",
+ 				close_screen_msg,
+ 		};
+ 		const int total_lines
+diff --git a/files/utils.cc b/files/utils.cc
+index bd0b11d..6860def 100644
+--- a/files/utils.cc
++++ b/files/utils.cc
+@@ -960,8 +960,10 @@ static string Get_gamehome_dir(
+ 	gamehome_dir += "/config/non-packaged/data/exult";
+ 	return gamehome_dir;
+ #elif defined(XWIN)
+-	ignore_unused_variable_warning(home_dir, config_dir);
+-	return EXULT_DATADIR;
++	ignore_unused_variable_warning(config_dir);
++	string gamehome_dir(home_dir);
++	gamehome_dir += "/.exult";
++	return gamehome_dir;
+ #else
+ 	ignore_unused_variable_warning(home_dir, config_dir);
+ 	return ".";
diff --git a/pkgs/by-name/ex/exult/package.nix b/pkgs/by-name/ex/exult/package.nix
index 40f9b35b5122..44013bde1444 100644
--- a/pkgs/by-name/ex/exult/package.nix
+++ b/pkgs/by-name/ex/exult/package.nix
@@ -52,7 +52,10 @@ stdenv.mkDerivation (finalAttrs: {
     "man"
   ];
 
-  patches = [ ./bundled-mods.patch ];
+  patches = [
+    ./bundled-mods.patch
+    ./game-data-in-home.patch
+  ];
 
   postPatch = lib.optionalString stdenv.hostPlatform.isDarwin ''
     substituteInPlace macosx/macosx.am \
