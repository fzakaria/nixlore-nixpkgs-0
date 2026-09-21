From: =?utf-8?q?=E5=A4=9C=E5=9D=82=E9=9B=85?= <23130178+ShadowRZ@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 09/44] zsnes: use copyDesktopItems for desktop entry installation
Date: Mon, 21 Sep 2026 07:20:23 +0000
Message-ID: <565437.patch.5a58bacc3e6c@nixpkgs.nixlore.dev>
In-Reply-To: <565437@nixpkgs.nixlore.dev>
References: <565437@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/565437/commits/5a58bacc3e6c5d50f9bfa1bc2dc1edeb5ae5c020
X-GitHub-Login: ShadowRZ
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/by-name/zs/zsnes/package.nix | 31 ++++++++++++++++---------------
 1 file changed, 16 insertions(+), 15 deletions(-)

diff --git a/pkgs/by-name/zs/zsnes/package.nix b/pkgs/by-name/zs/zsnes/package.nix
index 6e227599cc70..b47d7f40f466 100644
--- a/pkgs/by-name/zs/zsnes/package.nix
+++ b/pkgs/by-name/zs/zsnes/package.nix
@@ -4,18 +4,6 @@
   pkgsi686Linux,
 }:
 
-let
-  desktopItem = pkgsi686Linux.makeDesktopItem {
-    name = "zsnes";
-    exec = "zsnes";
-    icon = "zsnes";
-    comment = "A SNES emulator";
-    desktopName = "zsnes";
-    genericName = "zsnes";
-    categories = [ "Game" ];
-  };
-
-in
 pkgsi686Linux.stdenv.mkDerivation {
   pname = "zsnes";
   version = "1.51";
@@ -32,6 +20,10 @@ pkgsi686Linux.stdenv.mkDerivation {
     ./fortify3.patch
   ];
 
+  nativeBuildInputs = [
+    pkgsi686Linux.copyDesktopItems
+  ];
+
   buildInputs = [
     pkgsi686Linux.nasm
     pkgsi686Linux.SDL
@@ -65,6 +57,18 @@ pkgsi686Linux.stdenv.mkDerivation {
 
   enableParallelBuilding = true;
 
+  desktopItems = [
+    (pkgsi686Linux.makeDesktopItem {
+      name = "zsnes";
+      exec = "zsnes";
+      icon = "zsnes";
+      comment = "A SNES emulator";
+      desktopName = "zsnes";
+      genericName = "zsnes";
+      categories = [ "Game" ];
+    })
+  ];
+
   postInstall = ''
     function installIcon () {
         mkdir -p $out/share/icons/hicolor/$1/apps/
@@ -74,9 +78,6 @@ pkgsi686Linux.stdenv.mkDerivation {
     installIcon "32x32"
     installIcon "48x48"
     installIcon "64x64"
-
-    mkdir -p $out/share/applications
-    ln -s ${desktopItem}/share/applications/* $out/share/applications/
   '';
 
   meta = {
