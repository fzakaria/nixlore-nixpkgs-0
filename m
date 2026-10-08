From: "qubitnano" <146656568+qubitnano@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/2] shipwright: 9.2.3 -> 9.3.0
Date: Thu, 08 Oct 2026 00:46:33 +0000
Message-ID: <571564.patch.0dcd77433e25@nixpkgs.nixlore.dev>
In-Reply-To: <571564@nixpkgs.nixlore.dev>
References: <571564@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/571564/commits/0dcd77433e25ad5051c560f09cab4436a8904969
X-GitHub-Login: qubitnano
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

https://github.com/HarbourMasters/Shipwright/releases/tag/9.3.0
---
 pkgs/by-name/sh/shipwright/package.nix | 61 ++++++++++++--------------
 1 file changed, 29 insertions(+), 32 deletions(-)

diff --git a/pkgs/by-name/sh/shipwright/package.nix b/pkgs/by-name/sh/shipwright/package.nix
index 4fd7198d0c11..0048265f6322 100644
--- a/pkgs/by-name/sh/shipwright/package.nix
+++ b/pkgs/by-name/sh/shipwright/package.nix
@@ -5,17 +5,14 @@
   ninja,
   lib,
   fetchFromGitHub,
-  fetchurl,
   copyDesktopItems,
   makeDesktopItem,
   python3,
   glew,
-  boost,
   SDL2,
   SDL2_net,
   pkg-config,
   libpulseaudio,
-  libpng,
   imagemagick,
   zenity,
   makeWrapper,
@@ -37,7 +34,7 @@
   bzip2,
   libx11,
   sdl_gamecontrollerdb,
-  fetchpatch,
+  zlib,
 }:
 
 let
@@ -70,11 +67,18 @@ let
     hash = "sha256-AmHAa3/cQdh7KAMFOtz5TQpcM6FqO9SppmDpKPTjTt8=";
   };
 
+  monocypher = fetchFromGitHub {
+    owner = "LoupVaillant";
+    repo = "Monocypher";
+    rev = "0d85f98c9d9b0227e42cf795cb527dff372b40a4";
+    hash = "sha256-RrM8Ep/CM7U5Q4+4FAHfBknb6b0upohoiqy4f7eMye0=";
+  };
+
   prism = fetchFromGitHub {
     owner = "KiritoDv";
     repo = "prism-processor";
-    rev = "bbcbc7e3f890a5806b579361e7aa0336acd547e7";
-    hash = "sha256-jRPwO1Vub0cH12YMlME6kd8zGzKmcfIrIJZYpQJeOks=";
+    rev = "1de054450e7b3c5f777d2e3dfcb228ad120c329d";
+    hash = "sha256-5MlscqbKlUm4nYW+Obf5KlnUdtHK/xlDUc4wxr52ySM=";
   };
 
   stb_impl = writeTextFile {
@@ -110,15 +114,23 @@ let
     tag = "macOS13_iOS16";
     hash = "sha256-CSYIpmq478bla2xoPL/cGYKIWAeiORxyFFZr0+ixd7I";
   };
+
+  yaml-cpp = fetchFromGitHub {
+    owner = "jbeder";
+    repo = "yaml-cpp";
+    tag = "yaml-cpp-0.9.0";
+    hash = "sha256-+FOsPQY44h1g9tEw3O281LkiYKXdW2jnFKw+oTRkhGw=";
+  };
+
 in
 stdenv.mkDerivation (finalAttrs: {
   pname = "shipwright";
-  version = "9.2.3";
+  version = "9.3.0";
   src = fetchFromGitHub {
     owner = "harbourmasters";
     repo = "shipwright";
     tag = finalAttrs.version;
-    hash = "sha256-jTKhvyFaP59+T85CI7IteMABggOt6WVvQJ1vbSz1ops=";
+    hash = "sha256-QkPD1O79LS+xEsoIIn3eGzL8bRbZ5ISdLvrm+8Za9q8=";
     fetchSubmodules = true;
     deepClone = true;
     postFetch = ''
@@ -133,16 +145,6 @@ stdenv.mkDerivation (finalAttrs: {
   patches = [
     ./darwin-fixes.patch
     ./disable-downloading-stb_image.patch
-
-    # Fix building with gcc16
-    # Remove after 9.2.3
-    (fetchpatch {
-      name = "libultraship-fix-gcc16.patch";
-      url = "https://github.com/Kenix3/libultraship/commit/42ecb8ed48e4b15c21fe2e0d7e34cb5c02efa23d.patch";
-      stripLen = 1;
-      extraPrefix = "libultraship/";
-      hash = "sha256-LuaYeBdYf+pzRxUhZfFup4/r6oYzWi0YpAZzW1SR8Wk=";
-    })
   ];
 
   nativeBuildInputs = [
@@ -164,11 +166,9 @@ stdenv.mkDerivation (finalAttrs: {
   ];
 
   buildInputs = [
-    boost
     glew
     SDL2
     SDL2_net
-    libpng
     libzip
     nlohmann_json
     tinyxml-2
@@ -179,6 +179,7 @@ stdenv.mkDerivation (finalAttrs: {
     libvorbis
     bzip2
     libx11
+    zlib
   ]
   ++ lib.optionals stdenv.hostPlatform.isLinux [
     libpulseaudio
@@ -186,15 +187,17 @@ stdenv.mkDerivation (finalAttrs: {
   ];
 
   cmakeFlags = [
-    (lib.cmakeBool "BUILD_REMOTE_CONTROL" true)
     (lib.cmakeBool "NON_PORTABLE" true)
     (lib.cmakeFeature "CMAKE_INSTALL_PREFIX" "${placeholder "out"}/lib")
     (lib.cmakeFeature "FETCHCONTENT_SOURCE_DIR_DR_LIBS" "${dr_libs}")
     (lib.cmakeFeature "FETCHCONTENT_SOURCE_DIR_IMGUI" "${imgui'}")
     (lib.cmakeFeature "FETCHCONTENT_SOURCE_DIR_LIBGFXD" "${libgfxd}")
+    (lib.cmakeFeature "FETCHCONTENT_SOURCE_DIR_MONOCYPHER" "${monocypher}")
     (lib.cmakeFeature "FETCHCONTENT_SOURCE_DIR_PRISM" "${prism}")
     (lib.cmakeFeature "FETCHCONTENT_SOURCE_DIR_STORMLIB" "${stormlib'}")
     (lib.cmakeFeature "FETCHCONTENT_SOURCE_DIR_THREADPOOL" "${thread_pool}")
+    (lib.cmakeFeature "FETCHCONTENT_SOURCE_DIR_TINYXML2" "${tinyxml-2.src}")
+    (lib.cmakeFeature "FETCHCONTENT_SOURCE_DIR_YAML-CPP" "${yaml-cpp}")
     (lib.cmakeFeature "OPUS_INCLUDE_DIR" "${lib.getDev libopus}/include/opus")
     (lib.cmakeFeature "OPUSFILE_INCLUDE_DIR" "${lib.getDev opusfile}/include/opus")
   ]
@@ -225,20 +228,14 @@ stdenv.mkDerivation (finalAttrs: {
     --replace-fail "@CMAKE_PROJECT_GIT_BRANCH@" "$(cat GIT_BRANCH)" \
     --replace-fail "@CMAKE_PROJECT_GIT_COMMIT_HASH@" "$(cat GIT_COMMIT_HASH)" \
     --replace-fail "@CMAKE_PROJECT_GIT_COMMIT_TAG@" "$(cat GIT_COMMIT_TAG)"
+
+    # Use system zlib
+    substituteInPlace torch/CMakeLists.txt \
+      --replace-fail "if(EMSCRIPTEN OR ANDROID)" "if(TRUE)"
   '';
 
   postBuild = ''
-    port_ver=$(grep CMAKE_PROJECT_VERSION: "$PWD/CMakeCache.txt" | cut -d= -f2)
     cp ${sdl_gamecontrollerdb}/share/gamecontrollerdb.txt gamecontrollerdb.txt
-    mv ../libultraship/src/fast/shaders ../soh/assets/custom
-    pushd ../OTRExporter
-    python3 ./extract_assets.py -z ../build/ZAPD/ZAPD.out --norom --xml-root ../soh/assets/xml --custom-assets-path ../soh/assets/custom --custom-otr-file soh.o2r --port-ver $port_ver
-    popd
-  '';
-
-  preInstall = ''
-    # Cmake likes it here for its install paths
-    cp ../OTRExporter/soh.o2r soh/soh.o2r
   '';
 
   postInstall =
@@ -296,7 +293,7 @@ stdenv.mkDerivation (finalAttrs: {
     platforms = lib.platforms.linux ++ lib.platforms.darwin;
     maintainers = with lib.maintainers; [ matteopacini ];
     license = with lib.licenses; [
-      # OTRExporter, OTRGui, ZAPDTR, libultraship
+      # libultraship, Torch
       mit
       # Ship of Harkinian itself
       unfree
