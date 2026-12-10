From: "proitheus" <me@mail.proitheus.top>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] ankiAddons.local-audio-yomichan: fix darwin db init
Date: Thu, 10 Dec 2026 16:24:36 +0000
Message-ID: <600400.patch.d5488557cafb@nixpkgs.nixlore.dev>
In-Reply-To: <600400@nixpkgs.nixlore.dev>
References: <600400@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/600400/commits/d5488557cafbd43268f030692d2b4feb6707d9b9
X-GitHub-Login: proItheus
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

This plugin will use `$HOME/Library/Application Support/local-audio-yomichan` on darwin as db path, also symlink userfiles there.
---
 .../addons/local-audio-yomichan/default.nix   | 19 ++++++++++++++++---
 1 file changed, 16 insertions(+), 3 deletions(-)

diff --git a/pkgs/by-name/an/anki/addons/local-audio-yomichan/default.nix b/pkgs/by-name/an/anki/addons/local-audio-yomichan/default.nix
index d2d0de074fad..296e330b347f 100644
--- a/pkgs/by-name/an/anki/addons/local-audio-yomichan/default.nix
+++ b/pkgs/by-name/an/anki/addons/local-audio-yomichan/default.nix
@@ -4,6 +4,7 @@
   fetchFromGitHub,
   python3,
   nix-update-script,
+  stdenv,
 }:
 anki-utils.buildAnkiAddon (finalAttrs: {
   pname = "local-audio-yomichan";
@@ -20,12 +21,24 @@ anki-utils.buildAnkiAddon (finalAttrs: {
     # Addon will try to load extra stuff unless Python package name is "plugin".
     temp=$(mktemp -d)
     ln -s $PWD $temp/plugin
-    # Addoon expects `user_files` dir at `$XDG_DATA_HOME/local-audio-yomichan`
-    ln -s $PWD/user_files $temp/local-audio-yomichan
 
+    ${
+      if stdenv.hostPlatform.isDarwin then
+        ''
+          # Addon expects `user_files` dir at `$HOME/Library/Application Support/local-audio-yomichan` on darwin
+          mkdir -p "$temp/Library/Application Support"
+          ln -s $PWD/user_files "$temp/Library/Application Support/local-audio-yomichan"
+        ''
+      else
+        ''
+          # Addon expects `user_files` dir at `$XDG_DATA_HOME/local-audio-yomichan`
+          ln -s $PWD/user_files $temp/local-audio-yomichan
+        ''
+    }
+
+    ${if stdenv.hostPlatform.isDarwin then "HOME=$temp" else "XDG_DATA_HOME=$temp"} \
     PYTHONPATH=$temp \
     WO_ANKI=1 \
-    XDG_DATA_HOME=$temp \
     ${lib.getExe python3} -c \
       "from plugin import db_utils; \
        db_utils.init_db()"
