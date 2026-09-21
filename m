From: =?utf-8?q?=E5=A4=9C=E5=9D=82=E9=9B=85?= <23130178+ShadowRZ@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 26/44] wayst: use copyDesktopItems for desktop entry installation
Date: Mon, 21 Sep 2026 07:20:40 +0000
Message-ID: <565437.patch.cc91afee3db0@nixpkgs.nixlore.dev>
In-Reply-To: <565437@nixpkgs.nixlore.dev>
References: <565437@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/565437/commits/cc91afee3db06339dea6a7023e405f3f59b91dbc
X-GitHub-Login: ShadowRZ
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/by-name/wa/wayst/package.nix | 45 ++++++++++++++++---------------
 1 file changed, 24 insertions(+), 21 deletions(-)

diff --git a/pkgs/by-name/wa/wayst/package.nix b/pkgs/by-name/wa/wayst/package.nix
index 73d75c4b7e36..9c5eb61e7cb6 100644
--- a/pkgs/by-name/wa/wayst/package.nix
+++ b/pkgs/by-name/wa/wayst/package.nix
@@ -17,26 +17,9 @@
   libnotify,
   xdg-utils,
   makeDesktopItem,
+  copyDesktopItems,
 }:
 
-let
-  desktopItem = makeDesktopItem {
-    desktopName = "Wayst";
-    name = "wayst";
-    genericName = "Terminal";
-    exec = "wayst";
-    icon = "wayst";
-    categories = [
-      "System"
-      "TerminalEmulator"
-    ];
-    keywords = [
-      "wayst"
-      "terminal"
-    ];
-    comment = "A simple terminal emulator";
-  };
-in
 stdenv.mkDerivation {
   pname = "wayst";
   version = "0-unstable-2023-07-16";
@@ -50,7 +33,10 @@ stdenv.mkDerivation {
 
   makeFlags = [ "INSTALL_DIR=\${out}/bin" ];
 
-  nativeBuildInputs = [ pkg-config ];
+  nativeBuildInputs = [
+    pkg-config
+    copyDesktopItems
+  ];
 
   buildInputs = [
     fontconfig
@@ -65,6 +51,25 @@ stdenv.mkDerivation {
   ];
   enableParallelBuilding = true;
 
+  desktopItems = [
+    (makeDesktopItem {
+      desktopName = "Wayst";
+      name = "wayst";
+      genericName = "Terminal";
+      exec = "wayst";
+      icon = "wayst";
+      categories = [
+        "System"
+        "TerminalEmulator"
+      ];
+      keywords = [
+        "wayst"
+        "terminal"
+      ];
+      comment = "A simple terminal emulator";
+    })
+  ];
+
   postPatch = ''
     substituteInPlace src/settings.c \
       --replace xdg-open ${xdg-utils}/bin/xdg-open
@@ -77,8 +82,6 @@ stdenv.mkDerivation {
   '';
 
   postInstall = ''
-    mkdir -p $out/share/applications
-    ln -s ${desktopItem}/share/applications/* $out/share/applications
     install -D icons/wayst.svg $out/share/icons/hicolor/scalable/apps/wayst.svg
   '';
 
