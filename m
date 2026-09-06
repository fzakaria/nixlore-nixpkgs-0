From: "alex" <alexandermathe1992@gmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] cliamp: installed cliamp.desktop and icon with makeDesktopItem
Date: Sun, 06 Sep 2026 20:25:48 +0000
Message-ID: <560675.patch.223679bbbf82@nixpkgs.nixlore.dev>
In-Reply-To: <560675@nixpkgs.nixlore.dev>
References: <560675@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/560675/commits/223679bbbf82ecf241cf376e4605bfcfa273789d
X-GitHub-Login: Mrx436
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/by-name/cl/cliamp/package.nix | 36 ++++++++++++++++++++++++++++++
 1 file changed, 36 insertions(+)

diff --git a/pkgs/by-name/cl/cliamp/package.nix b/pkgs/by-name/cl/cliamp/package.nix
index 55bd2fa4dc1c..adf3121983b9 100644
--- a/pkgs/by-name/cl/cliamp/package.nix
+++ b/pkgs/by-name/cl/cliamp/package.nix
@@ -14,6 +14,8 @@
   flac,
   yt-dlp,
   versionCheckHook,
+  copyDesktopItems,
+  makeDesktopItem,
 }:
 
 buildGoModule (finalAttrs: {
@@ -39,6 +41,7 @@ buildGoModule (finalAttrs: {
   nativeBuildInputs = [
     pkg-config
     makeWrapper
+    copyDesktopItems
   ];
 
   buildInputs = [
@@ -51,12 +54,45 @@ buildGoModule (finalAttrs: {
     alsa-lib
   ];
 
+  desktopItems = [
+    (makeDesktopItem {
+      name = "cliamp";
+      type = "Application";
+      desktopName = "Cliamp";
+      genericName = "Music Player";
+      comment = "A retro terminal music player inspired by Winamp 2.x";
+      icon = "cliamp";
+      exec = "cliamp";
+      terminal = true;
+      keywords = [
+        "music"
+        "audio"
+        "player"
+        "terminal"
+        "tui"
+        "winamp"
+        "radio"
+        "podcast"
+      ];
+      categories = [
+        "Audio"
+        "Music"
+        "Player"
+        "AudioVideo"
+        "ConsoleOnly"
+      ];
+      startupNotify = false;
+    })
+  ];
+
   # macOS limits Unix socket paths to 104 bytes; use a shorter TMPDIR.
   preCheck = lib.optionalString stdenv.hostPlatform.isDarwin ''
     export TMPDIR="$(mktemp -d /tmp/cliamp-XXXXXX)"
   '';
 
   postInstall = ''
+    mkdir -p "$out/share/icons/hicolor/512x512/apps";
+    cp "$src/Cliamp.png" "$out/share/icons/hicolor/512x512/apps/cliamp.png";
     wrapProgram $out/bin/cliamp \
       --prefix PATH : ${
         lib.makeBinPath [
