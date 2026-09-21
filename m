From: =?utf-8?q?=E5=A4=9C=E5=9D=82=E9=9B=85?= <23130178+ShadowRZ@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 44/44] transgui: use copyDesktopItems for desktop entry installation
Date: Mon, 21 Sep 2026 07:20:58 +0000
Message-ID: <565437.patch.c83d9a6e3703@nixpkgs.nixlore.dev>
In-Reply-To: <565437@nixpkgs.nixlore.dev>
References: <565437@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/565437/commits/c83d9a6e37036e0da6d038934f94f18a7c140350
X-GitHub-Login: ShadowRZ
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/by-name/tr/transgui/package.nix | 46 +++++++++++++++-------------
 1 file changed, 24 insertions(+), 22 deletions(-)

diff --git a/pkgs/by-name/tr/transgui/package.nix b/pkgs/by-name/tr/transgui/package.nix
index 57613cf4d7f5..cb6b8f985e06 100644
--- a/pkgs/by-name/tr/transgui/package.nix
+++ b/pkgs/by-name/tr/transgui/package.nix
@@ -4,6 +4,7 @@
   fetchFromGitHub,
   pkg-config,
   makeDesktopItem,
+  copyDesktopItems,
   unzip,
   fpc,
   lazarus,
@@ -32,6 +33,7 @@ stdenv.mkDerivation rec {
   nativeBuildInputs = [
     pkg-config
     unzip
+    copyDesktopItems
   ];
   buildInputs = [
     fpc
@@ -73,30 +75,30 @@ stdenv.mkDerivation rec {
 
   env.LCL_PLATFORM = "gtk2";
 
-  desktopItem = makeDesktopItem {
-    name = pname;
-    exec = "${pname} %U";
-    icon = pname;
-    type = "Application";
-    comment = meta.description;
-    desktopName = "Transmission Remote GUI";
-    genericName = "BitTorrent Client";
-    categories = [
-      "Network"
-      "FileTransfer"
-      "P2P"
-      "GTK"
-    ];
-    startupNotify = true;
-    mimeTypes = [
-      "application/x-bittorrent"
-      "x-scheme-handler/magnet"
-    ];
-  };
+  desktopItems = [
+    (makeDesktopItem {
+      name = pname;
+      exec = "${pname} %U";
+      icon = pname;
+      type = "Application";
+      comment = meta.description;
+      desktopName = "Transmission Remote GUI";
+      genericName = "BitTorrent Client";
+      categories = [
+        "Network"
+        "FileTransfer"
+        "P2P"
+        "GTK"
+      ];
+      startupNotify = true;
+      mimeTypes = [
+        "application/x-bittorrent"
+        "x-scheme-handler/magnet"
+      ];
+    })
+  ];
 
   postInstall = ''
-    mkdir -p "$out/share/applications"
-    cp $desktopItem/share/applications/* $out/share/applications
     mkdir -p "$out/share/icons/hicolor/48x48/apps"
     cp transgui.png "$out/share/icons/hicolor/48x48/apps"
     mkdir -p "$out/share/transgui"
