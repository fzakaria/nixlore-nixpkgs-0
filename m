From: "Rafael Ieda" <git@ieda.me>
To: nixpkgs@nixlore.dev
Subject: [PATCH 3/4] ufoai: add desktop entries, icons and man pages
Date: Fri, 27 Nov 2026 22:42:06 +0000
Message-ID: <594366.patch.88d44e4ac601@nixpkgs.nixlore.dev>
In-Reply-To: <594366@nixpkgs.nixlore.dev>
References: <594366@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/594366/commits/88d44e4ac601ff95729aee0c0d71304de0c2ffdd
X-GitHub-Login: iedame
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Assisted-by: Claude Code (claude-opus-5-5)
---
 pkgs/by-name/uf/ufoai/package.nix | 39 ++++++++++++++++++++++++++++++-
 1 file changed, 38 insertions(+), 1 deletion(-)

diff --git a/pkgs/by-name/uf/ufoai/package.nix b/pkgs/by-name/uf/ufoai/package.nix
index 1a1400de2d94..1df42c07b945 100644
--- a/pkgs/by-name/uf/ufoai/package.nix
+++ b/pkgs/by-name/uf/ufoai/package.nix
@@ -1,8 +1,11 @@
 {
   lib,
   stdenv,
+  copyDesktopItems,
   fetchFromGitHub,
   fetchurl,
+  installShellFiles,
+  makeDesktopItem,
   pkg-config,
   libtheora,
   xvidcore,
@@ -59,7 +62,11 @@ stdenv.mkDerivation (finalAttrs: {
     "--disable-memory"
   ];
 
-  nativeBuildInputs = [ pkg-config ];
+  nativeBuildInputs = [
+    copyDesktopItems
+    installShellFiles
+    pkg-config
+  ];
 
   buildInputs = [
     libtheora
@@ -84,8 +91,38 @@ stdenv.mkDerivation (finalAttrs: {
   # the map editor needs GTK 2 and is not built, but its launcher is installed
   postInstall = ''
     rm $out/bin/uforadiant
+
+    install -Dm644 src/ports/linux/ufo.png $out/share/icons/hicolor/32x32/apps/ufoai.png
+    install -Dm644 src/ports/linux/ufoded.png $out/share/icons/hicolor/32x32/apps/ufoded.png
+    installManPage debian/ufo.6 debian/ufoded.6 debian/ufo2map.6
   '';
 
+  desktopItems = [
+    (makeDesktopItem {
+      name = "ufoai";
+      desktopName = "UFO: Alien Invasion";
+      comment = "Turn-based tactical combat against hostile alien forces";
+      exec = "ufo";
+      icon = "ufoai";
+      categories = [
+        "Game"
+        "StrategyGame"
+      ];
+    })
+    (makeDesktopItem {
+      name = "ufoded";
+      desktopName = "UFO: AI Dedicated Server";
+      comment = "Turn-based tactical combat against hostile alien forces (server)";
+      exec = "ufoded";
+      icon = "ufoded";
+      terminal = true;
+      categories = [
+        "Game"
+        "StrategyGame"
+      ];
+    })
+  ];
+
   meta = {
     homepage = "https://ufoai.org";
     description = "Squad-based tactical strategy game in the tradition of X-Com";
