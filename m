From: "Rafael Ieda" <git@ieda.me>
To: nixpkgs@nixlore.dev
Subject: [PATCH 3/5] tecnoballz: store high scores in the config directory
Date: Sat, 05 Dec 2026 10:47:40 +0000
Message-ID: <597884.patch.0986a8aa8ebe@nixpkgs.nixlore.dev>
In-Reply-To: <597884@nixpkgs.nixlore.dev>
References: <597884@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/597884/commits/0986a8aa8ebe23b5e8cd41d0cc37da7ab19601c3
X-GitHub-Login: iedame
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Assisted-by: Claude Code (claude-opus-5-5)
---
 pkgs/by-name/te/tecnoballz/package.nix        |  2 +
 .../te/tecnoballz/scores-in-config-dir.patch  | 65 +++++++++++++++++++
 2 files changed, 67 insertions(+)
 create mode 100644 pkgs/by-name/te/tecnoballz/scores-in-config-dir.patch

diff --git a/pkgs/by-name/te/tecnoballz/package.nix b/pkgs/by-name/te/tecnoballz/package.nix
index c5cd35fdec1b..c9bdd9f51784 100644
--- a/pkgs/by-name/te/tecnoballz/package.nix
+++ b/pkgs/by-name/te/tecnoballz/package.nix
@@ -38,6 +38,8 @@ stdenv.mkDerivation (finalAttrs: {
     tinyxml
   ];
 
+  patches = [ ./scores-in-config-dir.patch ];
+
   # The data directory src/TecnoballZ clashes with the tecnoballz binary on
   # case-insensitive file systems, so build it under another name
   postPatch = lib.optionalString stdenv.hostPlatform.isDarwin ''
diff --git a/pkgs/by-name/te/tecnoballz/scores-in-config-dir.patch b/pkgs/by-name/te/tecnoballz/scores-in-config-dir.patch
new file mode 100644
index 000000000000..c63b136d842f
--- /dev/null
+++ b/pkgs/by-name/te/tecnoballz/scores-in-config-dir.patch
@@ -0,0 +1,65 @@
+Keep the high scores next to the config file, in ~/.config/tlk-games,
+instead of the compiled-in /var/games path, which needs a setgid games group.
+
+diff --git a/include/configfile.h b/include/configfile.h
+index 8c60b25..c29077c 100644
+--- a/include/configfile.h
++++ b/include/configfile.h
+@@ -73,6 +73,7 @@ private:
+   static char stringname[7];
+   std::string conf_filename; 
+   std::string conf_dirname; 
++  std::string scores_filename;
+   //char config_dir[512];
+   //char configname[512];
+   char thePlayer1[7];
+@@ -94,6 +95,7 @@ public:
+   const char *get_player_name (Uint32 playernum);
+   void set_player_name (Uint32 playernum, const char *name);
+   const char * get_language ();
++  const char * get_scores_filename ();
+ 
+ private:
+   bool check_and_create_dir ();
+diff --git a/src/configfile.cc b/src/configfile.cc
+index ad130a6..5e54a3a 100644
+--- a/src/configfile.cc
++++ b/src/configfile.cc
+@@ -178,6 +178,17 @@ configfile::get_fullpathname ()
+       conf_dirname += "/.config/" + CONF_DIR_NAME;
+     }
+   conf_filename += conf_dirname + "/" + CONF_FILENAME;
++  scores_filename = conf_dirname + "/tecnoballz.hi";
++}
++
++/**
++ * Return the full path of the high scores file, next to the config file
++ */
++const char *
++configfile::get_scores_filename ()
++{
++  get_fullpathname ();
++  return scores_filename.c_str ();
+ }
+ 
+ /**
+diff --git a/src/handler_resources.cc b/src/handler_resources.cc
+index ff87b9b..a34d03f 100644
+--- a/src/handler_resources.cc
++++ b/src/handler_resources.cc
+@@ -803,6 +803,7 @@ char *
+ handler_resources::load_high_score_file ()
+ {
+   char* filedata = NULL;
++  const char *fnamescore = config_file->get_scores_filename ();
+   try
+     {
+       filedata = load_file (fnamescore, &last_filesize_loaded);
+@@ -826,6 +827,7 @@ handler_resources::save_high_score_file (char *buffer, Uint32 size)
+ {
+   size_t left;
+   ssize_t bytes_written;
++  const char *fnamescore = config_file->get_scores_filename ();
+   /* set umask so that files are group-writable */
+   umask (0002);
+   Sint32 fhand = open (fnamescore, O_WRONLY | O_CREAT, 00666);
