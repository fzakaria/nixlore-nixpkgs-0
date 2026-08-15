From: "TomaSajt" <62384384+TomaSajt@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] hypseus-singe: 2.12.0 -> 3.0.2
Date: Sat, 15 Aug 2026 23:55:23 +0000
Message-ID: <553156.patch.fa7956b57c9c@nixpkgs.nixlore.dev>
In-Reply-To: <553156@nixpkgs.nixlore.dev>
References: <553156@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/553156/commits/fa7956b57c9c6490c767c2666ca1042d7c955b42
X-GitHub-Login: TomaSajt
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/by-name/hy/hypseus-singe/package.nix     | 35 +++++++++----------
 .../hy/hypseus-singe/use-shared-mpeg2.patch   | 31 +++++++---------
 2 files changed, 28 insertions(+), 38 deletions(-)

diff --git a/pkgs/by-name/hy/hypseus-singe/package.nix b/pkgs/by-name/hy/hypseus-singe/package.nix
index 3a63bf43a55c..156bdeb3e08b 100644
--- a/pkgs/by-name/hy/hypseus-singe/package.nix
+++ b/pkgs/by-name/hy/hypseus-singe/package.nix
@@ -8,29 +8,31 @@
   pkg-config,
 
   bash,
-  SDL2,
-  SDL2_image,
-  SDL2_ttf,
-  SDL2_mixer,
   libmpeg2,
   libvorbis,
-  libzip,
   libx11,
+  libzip,
+  sdl3,
+  sdl3-image,
+  sdl3-mixer,
+  sdl3-ttf,
+  zlib,
 }:
 
 stdenv.mkDerivation (finalAttrs: {
   pname = "hypseus-singe";
-  version = "2.12.0";
+  version = "3.0.2";
 
   src = fetchFromGitHub {
     owner = "DirtBagXon";
     repo = "hypseus-singe";
     tag = "v${finalAttrs.version}";
-    hash = "sha256-H9ogg01Szp5ab8reFnL108QhnkqkHdBFZo6YziNMzms=";
+    hash = "sha256-FSG7W/7E64+TpXMSeVtv5OdfcAiz1khH2wP5OyZNQVk=";
   };
 
   patches = [ ./use-shared-mpeg2.patch ];
 
+  __structuredAttrs = true;
   strictDeps = true;
 
   nativeBuildInputs = [
@@ -41,24 +43,19 @@ stdenv.mkDerivation (finalAttrs: {
 
   buildInputs = [
     bash
-    SDL2
-    SDL2_image
-    SDL2_ttf
-    SDL2_mixer
     libmpeg2
     libvorbis
     libzip
+    sdl3
+    sdl3-image
+    sdl3-mixer
+    sdl3-ttf
+    zlib
   ]
   ++ lib.optionals stdenv.hostPlatform.isLinux [
     libx11
   ];
 
-  env.NIX_CFLAGS_COMPILE = toString [
-    "-I${lib.getDev SDL2_image}/include/SDL2"
-    "-I${lib.getDev SDL2_ttf}/include/SDL2"
-    "-I${lib.getDev SDL2_mixer}/include/SDL2"
-  ];
-
   preConfigure = ''
     cd src
   '';
@@ -72,8 +69,8 @@ stdenv.mkDerivation (finalAttrs: {
     install -Dm755 scripts/singe.sh $out/bin/singe
 
     substituteInPlace $out/bin/{hypseus,singe} \
-        --replace-fail "/bin/cat" "cat" \
-        --replace-fail hypseus.bin $out/bin/hypseus.bin
+      --replace-fail "/bin/cat" "cat" \
+      --replace-fail hypseus.bin $out/bin/hypseus.bin
 
     runHook postInstall
   '';
diff --git a/pkgs/by-name/hy/hypseus-singe/use-shared-mpeg2.patch b/pkgs/by-name/hy/hypseus-singe/use-shared-mpeg2.patch
index f1118d9e45b6..bf7c00fdd88a 100644
--- a/pkgs/by-name/hy/hypseus-singe/use-shared-mpeg2.patch
+++ b/pkgs/by-name/hy/hypseus-singe/use-shared-mpeg2.patch
@@ -1,24 +1,21 @@
 diff --git a/src/CMakeLists.txt b/src/CMakeLists.txt
-index 780b802..2f0b489 100644
+index 73c7859..27a8c15 100644
 --- a/src/CMakeLists.txt
 +++ b/src/CMakeLists.txt
-@@ -53,14 +53,13 @@ include(GetGitRevisionDescription)
+@@ -58,11 +58,10 @@ include(GetGitRevisionDescription)
  include(InstallRequiredSystemLibraries)
  include(FindPkgConfig)
  include(ExternalProject)
 -include(BuildLibMPEG2)
  
- use_cxx11( )
+ set (CMAKE_CXX_STANDARD 11)
  
- PKG_SEARCH_MODULE(SDL2 REQUIRED sdl2)
- PKG_SEARCH_MODULE(SDL2_TTF REQUIRED SDL2_ttf)
- PKG_SEARCH_MODULE(SDL2_MIXER REQUIRED SDL2_mixer)
 -build_libmpeg2( )
 +PKG_SEARCH_MODULE(MPEG2 REQUIRED libmpeg2)
  
  message(STATUS "Target: ${CMAKE_SYSTEM_NAME} ${CMAKE_TARGET_ARCHITECTURES}")
  
-@@ -114,7 +113,6 @@ add_subdirectory(timer)
+@@ -141,7 +140,6 @@ add_subdirectory(timer)
  add_subdirectory(video)
  add_subdirectory(vldp)
  
@@ -27,34 +24,30 @@ index 780b802..2f0b489 100644
  add_dependencies( game vldp )
  add_dependencies( sound vldp )
 diff --git a/src/vldp/vldp_internal.cpp b/src/vldp/vldp_internal.cpp
-index 16a74cb..2605011 100644
+index dd5bcd4..396afca 100644
 --- a/src/vldp/vldp_internal.cpp
 +++ b/src/vldp/vldp_internal.cpp
-@@ -40,9 +40,9 @@
- #include <plog/Log.h>
+@@ -40,7 +40,9 @@
  
  #include <inttypes.h>
--
+ 
 +extern "C" {
  #include <mpeg2.h>
--
 +}
+ 
  #ifdef VLDP_DEBUG
  #define FRAMELOG "frame_report.txt"
- #endif
 diff --git a/src/vldp/vldp_internal.h b/src/vldp/vldp_internal.h
-index 88450e9..1ea83ef 100644
+index 88450e9..e3f2bc6 100644
 --- a/src/vldp/vldp_internal.h
 +++ b/src/vldp/vldp_internal.h
-@@ -26,9 +26,9 @@
- #define VLDP_INTERNAL_H
+@@ -27,7 +27,9 @@
  
  #include "vldp.h" // for the VLDP_BOOL definition and SDL.h
--
+ 
 +extern "C" {
  #include <mpeg2.h>
--
 +}
+ 
  // this is which version of the .dat file format we are using
  #define DAT_VERSION 3
- 
