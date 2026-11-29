From: "Rafael Ieda" <git@ieda.me>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/3] openlierox: 0.58_rc5 -> 20260717.2
Date: Sun, 29 Nov 2026 15:55:16 +0000
Message-ID: <595094.patch.160644dcede6@nixpkgs.nixlore.dev>
In-Reply-To: <595094@nixpkgs.nixlore.dev>
References: <595094@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/595094/commits/160644dcede6667a6291027de366a4fac01e68f9
X-GitHub-Login: iedame
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Assisted-by: Claude Code (claude-opus-5-5)
---
 pkgs/by-name/op/openlierox/package.nix | 52 +++++++++++++++++---------
 1 file changed, 34 insertions(+), 18 deletions(-)

diff --git a/pkgs/by-name/op/openlierox/package.nix b/pkgs/by-name/op/openlierox/package.nix
index 741562c18018..45961ce9c444 100644
--- a/pkgs/by-name/op/openlierox/package.nix
+++ b/pkgs/by-name/op/openlierox/package.nix
@@ -4,42 +4,44 @@
   fetchFromGitHub,
   cmake,
   pkg-config,
+  boost,
   curl,
+  freealut,
   gd,
+  libvorbis,
   libx11,
   libxml2,
   libzip,
-  SDL,
-  SDL_image,
-  SDL_mixer,
+  openal,
+  SDL2,
+  SDL2_image,
+  yaml-cpp,
   zlib,
+  nix-update-script,
 }:
 
 stdenv.mkDerivation (finalAttrs: {
   pname = "openlierox";
-  version = "0.58_rc5";
+  version = "20260717.2";
 
   src = fetchFromGitHub {
     owner = "openlierox";
     repo = "openlierox";
-    rev = finalAttrs.version;
-    hash = "sha256-4ofjroEHlfrQitc7M+YTNWut0LGgntgQoOeBWU8nscY=";
+    tag = finalAttrs.version;
+    hash = "sha256-TMuw6JFChalVozKUzJ3ULCxf4ruTmArAQf1UH1HP8bw=";
   };
 
   postPatch = ''
-    sed 1i'#include <cstdint>' -i src/common/s*x.cpp
-    sed 1i'#include <libxml/parser.h>' -i include/XMLutils.h
+    # the version comes from git or a VERSION file
+    echo ${finalAttrs.version} > VERSION
+
     substituteInPlace src/common/StringUtils.cpp \
         --replace-fail "xmlErrorPtr" "const xmlError*"
 
     substituteInPlace CMakeLists.txt \
       --replace-fail "cmake_minimum_required(VERSION 2.4)" "cmake_minimum_required(VERSION 3.10)"
     substituteInPlace CMakeOlxCommon.cmake \
-      --replace-fail "cmake_minimum_required(VERSION 2.4)" "cmake_minimum_required(VERSION 3.10)" \
-      --replace-fail "cmake_policy(VERSION 2.4)" "cmake_policy(VERSION 3.10)" \
-      --replace-fail "cmake_policy(SET CMP0005 OLD)" "" \
-      --replace-fail "cmake_policy(SET CMP0003 OLD)" "" \
-      --replace-fail "cmake_policy(SET CMP0011 OLD)" ""
+      --replace-fail "cmake_minimum_required(VERSION 2.4)" "cmake_minimum_required(VERSION 3.10)"
   '';
 
   strictDeps = true;
@@ -47,22 +49,33 @@ stdenv.mkDerivation (finalAttrs: {
   nativeBuildInputs = [
     cmake
     pkg-config
-    SDL
+    SDL2
   ];
 
   buildInputs = [
+    boost
     curl
+    freealut
     gd
+    libvorbis
     libx11
     libxml2
     libzip
-    SDL
-    SDL_image
-    SDL_mixer
+    openal
+    SDL2
+    SDL2_image
+    yaml-cpp
     zlib
   ];
 
-  cmakeFlags = [ "-DSYSTEM_DATA_DIR=${placeholder "out"}/share" ];
+  cmakeFlags = [
+    "-DSYSTEM_DATA_DIR=${placeholder "out"}/share"
+    (lib.cmakeBool "DEBUG" false)
+    # extended stack traces need libbfd, libopcodes and libiberty
+    (lib.cmakeBool "HASBFD" false)
+    # downloads gamecontrollerdb.txt, the copy in the source is used instead
+    (lib.cmakeBool "OLX_DOWNLOAD_GAMECONTROLLERDB" false)
+  ];
 
   env.NIX_CFLAGS_COMPILE = "-I${lib.getDev libxml2}/include/libxml2";
 
@@ -77,6 +90,9 @@ stdenv.mkDerivation (finalAttrs: {
     runHook postInstall
   '';
 
+  # upstream also publishes many pre-releases
+  passthru.updateScript = nix-update-script { extraArgs = [ "--use-github-releases" ]; };
+
   meta = {
     description = "Real-time game with Worms-like shooting";
     homepage = "http://openlierox.net";
