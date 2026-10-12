From: =?utf-8?q?=E5=A4=9C=E5=9D=82=E9=9B=85?= <23130178+ShadowRZ@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 13/21] groove: use copyDesktopItems for desktop entry installation, use finalAttrs
Date: Mon, 12 Oct 2026 07:52:25 +0000
Message-ID: <573090.patch.736a5f26884f@nixpkgs.nixlore.dev>
In-Reply-To: <573090@nixpkgs.nixlore.dev>
References: <573090@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/573090/commits/736a5f26884f62d560bef3e4c1ca8ff6abc40332
X-GitHub-Login: ShadowRZ
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/by-name/gr/groove/package.nix | 42 +++++++++++++++++-------------
 1 file changed, 24 insertions(+), 18 deletions(-)

diff --git a/pkgs/by-name/gr/groove/package.nix b/pkgs/by-name/gr/groove/package.nix
index 8f3947650929..42da849e57b2 100644
--- a/pkgs/by-name/gr/groove/package.nix
+++ b/pkgs/by-name/gr/groove/package.nix
@@ -5,31 +5,21 @@
   unzip,
   makeWrapper,
   makeDesktopItem,
+  copyDesktopItems,
   icoutils,
   jre8,
 }:
 
 let
-  desktopItem = makeDesktopItem {
-    name = "groove-simulator";
-    exec = "groove-simulator";
-    icon = "groove";
-    desktopName = "GROOVE Simulator";
-    comment = "GRaphs for Object-Oriented VErification";
-    categories = [
-      "Science"
-      "ComputerScience"
-    ];
-  };
 
 in
-stdenv.mkDerivation rec {
+stdenv.mkDerivation (finalAttrs: {
   pname = "groove";
   version = "5.8.1";
 
   src = fetchurl {
-    url = "mirror://sourceforge/groove/groove/${version}/groove-${
-      builtins.replaceStrings [ "." ] [ "_" ] version
+    url = "mirror://sourceforge/groove/groove/${finalAttrs.version}/groove-${
+      builtins.replaceStrings [ "." ] [ "_" ] finalAttrs.version
     }-bin.zip";
     sha256 = "sha256-JwoUlO6F2+8NtCnLC+xm5q0Jm8RIyU1rnuKGmjgJhFU=";
   };
@@ -38,11 +28,28 @@ stdenv.mkDerivation rec {
     unzip
     makeWrapper
     icoutils
+    copyDesktopItems
+  ];
+
+  desktopItems = [
+    (makeDesktopItem {
+      name = "groove-simulator";
+      exec = "groove-simulator";
+      icon = "groove";
+      desktopName = "GROOVE Simulator";
+      comment = "GRaphs for Object-Oriented VErification";
+      categories = [
+        "Science"
+        "ComputerScience"
+      ];
+    })
   ];
 
   dontBuild = true;
 
   installPhase = ''
+    runHook preInstall
+
     mkdir -p $out/share/groove
     cp -r bin lib $out/share/groove/
 
@@ -55,12 +62,11 @@ stdenv.mkDerivation rec {
         --add-flags "-jar $out/share/groove/bin/$bin.jar"
     done
 
-    mkdir -p $out/share/applications
-    ln -s ${desktopItem}/share/applications/* $out/share/applications/
-
     mkdir -p $out/share/icons/hicolor/{16x16,32x32}/apps
     icotool -x -i 1 -o $out/share/icons/hicolor/32x32/apps/groove.png groove-green-g.ico
     icotool -x -i 2 -o $out/share/icons/hicolor/16x16/apps/groove.png groove-green-g.ico
+
+    runHook postInstall
   '';
 
   meta = {
@@ -71,4 +77,4 @@ stdenv.mkDerivation rec {
     platforms = lib.platforms.all;
     maintainers = [ ];
   };
-}
+})
