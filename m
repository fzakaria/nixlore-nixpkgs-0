From: =?utf-8?q?=E5=A4=9C=E5=9D=82=E9=9B=85?= <23130178+ShadowRZ@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 15/44] robo3t: use copyDesktopItems for desktop entry installation
Date: Mon, 21 Sep 2026 07:20:29 +0000
Message-ID: <565437.patch.3c3cb605ce58@nixpkgs.nixlore.dev>
In-Reply-To: <565437@nixpkgs.nixlore.dev>
References: <565437@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/565437/commits/3c3cb605ce58d7eeb5ffa39aae4b69de85e99c9f
X-GitHub-Login: ShadowRZ
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/by-name/ro/robo3t/package.nix | 35 ++++++++++++++++--------------
 1 file changed, 19 insertions(+), 16 deletions(-)

diff --git a/pkgs/by-name/ro/robo3t/package.nix b/pkgs/by-name/ro/robo3t/package.nix
index f3e026f013fd..3b5678480d88 100644
--- a/pkgs/by-name/ro/robo3t/package.nix
+++ b/pkgs/by-name/ro/robo3t/package.nix
@@ -18,6 +18,7 @@
   freetype,
   xkeyboard_config,
   makeDesktopItem,
+  copyDesktopItems,
   makeWrapper,
 }:
 
@@ -36,20 +37,25 @@ stdenv.mkDerivation rec {
     sha256 = "sha256-2PkUxBq2ow0wl09k8B6LJJUQ+y4GpnmoAeumKN1u5xg=";
   };
 
-  desktopItem = makeDesktopItem {
-    name = "robo3t";
-    exec = "robo3t";
-    icon = icon;
-    comment = "Query GUI for mongodb";
-    desktopName = "Robo3T";
-    genericName = "MongoDB management tool";
-    categories = [
-      "Development"
-      "IDE"
-    ];
-  };
+  desktopItems = [
+    (makeDesktopItem {
+      name = "robo3t";
+      exec = "robo3t";
+      icon = icon;
+      comment = "Query GUI for mongodb";
+      desktopName = "Robo3T";
+      genericName = "MongoDB management tool";
+      categories = [
+        "Development"
+        "IDE"
+      ];
+    })
+  ];
 
-  nativeBuildInputs = [ makeWrapper ];
+  nativeBuildInputs = [
+    makeWrapper
+    copyDesktopItems
+  ];
 
   ldLibraryPath = lib.makeLibraryPath [
     stdenv.cc.cc
@@ -80,9 +86,6 @@ stdenv.mkDerivation rec {
     mkdir -p $BASEDIR/lib
     cp -r lib/* $BASEDIR/lib
 
-    mkdir -p $out/share/applications
-    cp $desktopItem/share/applications/* $out/share/applications
-
     mkdir -p $out/share/icons
     cp ${icon} $out/share/icons/robomongo.png
 
