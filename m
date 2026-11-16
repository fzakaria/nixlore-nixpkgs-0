From: "Keenan Weaver" <keenanweaver@protonmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/2] opensupaplex: 7.1.2 -> 7.2.2
Date: Mon, 16 Nov 2026 18:02:02 +0000
Message-ID: <589112.patch.dae6dc4fda1e@nixpkgs.nixlore.dev>
In-Reply-To: <589112@nixpkgs.nixlore.dev>
References: <589112@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/589112/commits/dae6dc4fda1e77c11389f13226bfa16749d61d23
X-GitHub-Login: keenanweaver
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

https://github.com/sergiou87/open-supaplex/blob/v7.2.2/changelog/v7.2.2.txt
---
 pkgs/by-name/op/opensupaplex/darwin.patch     |  6 +--
 pkgs/by-name/op/opensupaplex/package.nix      | 39 ++++---------------
 .../op/opensupaplex/reproducible-build.patch  |  4 +-
 3 files changed, 13 insertions(+), 36 deletions(-)

diff --git a/pkgs/by-name/op/opensupaplex/darwin.patch b/pkgs/by-name/op/opensupaplex/darwin.patch
index 7db9432f7302..4d7d4b4e2639 100644
--- a/pkgs/by-name/op/opensupaplex/darwin.patch
+++ b/pkgs/by-name/op/opensupaplex/darwin.patch
@@ -1,11 +1,11 @@
 diff --git a/src/sdl_common/audio.c b/src/sdl_common/audio.c
-index 797c678..ebb9eda 100644
+index 3921185..eb8cd4e 100644
 --- a/src/sdl_common/audio.c
 +++ b/src/sdl_common/audio.c
-@@ -25,11 +25,7 @@
+@@ -21,11 +21,7 @@
  
  #if HAVE_SDL2
- #include <SDL2/SDL.h>
+ #include <SDL.h>
 -#if TARGET_OS_MAC
 -#include <SDL2_mixer/SDL_mixer.h>
 -#else
diff --git a/pkgs/by-name/op/opensupaplex/package.nix b/pkgs/by-name/op/opensupaplex/package.nix
index 37c6e7c59053..6cfea941a70d 100644
--- a/pkgs/by-name/op/opensupaplex/package.nix
+++ b/pkgs/by-name/op/opensupaplex/package.nix
@@ -2,9 +2,6 @@
   lib,
   stdenv,
   fetchFromGitHub,
-  fetchurl,
-  makeDesktopItem,
-  copyDesktopItems,
   testers,
   opensupaplex,
   SDL2,
@@ -12,22 +9,15 @@
   desktopToDarwinBundle,
 }:
 
-let
-  # Doesn't seem to be included in tagged releases, but does exist on master.
-  icon = fetchurl {
-    url = "https://raw.githubusercontent.com/sergiou87/open-supaplex/b102548699cf16910b59559f689ecfad88d2a7d2/open-supaplex.svg";
-    sha256 = "sha256-nKeSBUGjSulbEP7xxc6smsfCRjyc/xsLykH0o3Rq5wo=";
-  };
-in
 stdenv.mkDerivation (finalAttrs: {
   pname = "opensupaplex";
-  version = "7.1.2";
+  version = "7.2.2";
 
   src = fetchFromGitHub {
     owner = "sergiou87";
     repo = "open-supaplex";
     tag = "v${finalAttrs.version}";
-    hash = "sha256-hP8dJlLXE5J/oxPhRkrrBl1Y5e9MYbJKi8OApFM3+GU=";
+    hash = "sha256-4q4li0TT/tZkrreRFIVCth9Db6eCKORe2HMK2ETO/CY=";
   };
 
   patches = [
@@ -37,7 +27,6 @@ stdenv.mkDerivation (finalAttrs: {
 
   nativeBuildInputs = [
     SDL2 # For "sdl2-config"
-    copyDesktopItems
   ]
   ++ lib.optionals stdenv.hostPlatform.isDarwin [
     desktopToDarwinBundle
@@ -64,11 +53,12 @@ stdenv.mkDerivation (finalAttrs: {
   installPhase = ''
     runHook preInstall
 
-    mkdir -p $out/{bin,lib,share/icons/hicolor/scalable/apps}
-
-    install -D ./linux/opensupaplex $out/bin/opensupaplex
-    cp -R ./resources $out/lib/opensupaplex
-    cp ${icon} $out/share/icons/hicolor/scalable/apps/open-supaplex.svg
+    install -Dm755 linux/opensupaplex -t $out/bin
+    mkdir -p $out/lib
+    cp -R resources $out/lib/opensupaplex
+    install -Dm644 linux/assets/io.github.sergiou87.open-supaplex.desktop -t $out/share/applications
+    install -Dm644 linux/assets/io.github.sergiou87.open-supaplex.metainfo.xml -t $out/share/metainfo
+    install -Dm644 linux/assets/io.github.sergiou87.open-supaplex.svg -t $out/share/icons/hicolor/scalable/apps
 
     runHook postInstall
   '';
@@ -79,19 +69,6 @@ stdenv.mkDerivation (finalAttrs: {
     version = "v${finalAttrs.version}";
   };
 
-  desktopItems = [
-    (makeDesktopItem {
-      name = "opensupaplex";
-      exec = finalAttrs.meta.mainProgram;
-      icon = "open-supaplex";
-      desktopName = "OpenSupaplex";
-      comment = finalAttrs.meta.description;
-      categories = [
-        "Game"
-      ];
-    })
-  ];
-
   # Strip only the main binary, not the data files which would corrupt them.
   stripExclude = [ "lib/opensupaplex/*" ];
 
diff --git a/pkgs/by-name/op/opensupaplex/reproducible-build.patch b/pkgs/by-name/op/opensupaplex/reproducible-build.patch
index 3c2a14917064..19d98bd3681c 100644
--- a/pkgs/by-name/op/opensupaplex/reproducible-build.patch
+++ b/pkgs/by-name/op/opensupaplex/reproducible-build.patch
@@ -1,8 +1,8 @@
 diff --git a/linux/Makefile b/linux/Makefile
-index 6041a89..588341c 100644
+index 225c3cb..91314ea 100644
 --- a/linux/Makefile
 +++ b/linux/Makefile
-@@ -5,6 +5,12 @@ LDFLAGS += -lSDL2_mixer -lvorbis -logg `sdl2-config --libs` -lm
+@@ -5,6 +5,12 @@ LDFLAGS += -lSDL2_mixer `sdl2-config --libs` -lm
  
  CFLAGS += `sdl2-config --cflags` -DHAVE_SDL2
  
