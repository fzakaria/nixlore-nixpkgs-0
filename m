From: "Xiangyan Sun" <wishstudio@gmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] foxotron: 2024-09-23 -> 2024-09-23-unstable-2026-03-20
Date: Mon, 06 Apr 2026 10:36:24 +0000
Message-ID: <507234.patch.a97b34cda009@nixpkgs.nixlore.dev>
In-Reply-To: <507234@nixpkgs.nixlore.dev>
References: <507234@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/507234/commits/a97b34cda00930d1e15e90a61a49d6b36784608d
X-GitHub-Login: wishstudio
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/by-name/fo/foxotron/package.nix | 50 +++++++++++++---------------
 1 file changed, 24 insertions(+), 26 deletions(-)

diff --git a/pkgs/by-name/fo/foxotron/package.nix b/pkgs/by-name/fo/foxotron/package.nix
index 3a9af09b7f09..249ebbc03893 100644
--- a/pkgs/by-name/fo/foxotron/package.nix
+++ b/pkgs/by-name/fo/foxotron/package.nix
@@ -3,7 +3,7 @@
   lib,
   fetchFromGitHub,
   fetchpatch,
-  nix-update-script,
+  unstableGitUpdater,
   cmake,
   pkg-config,
   makeWrapper,
@@ -17,48 +17,44 @@
   libGLU,
   alsa-lib,
   fontconfig,
+  wayland,
+  wayland-scanner,
+  libdecor,
+  libxkbcommon,
 }:
 stdenv.mkDerivation (finalAttrs: {
   pname = "foxotron";
-  version = "2024-09-23";
+  version = "2024-09-23-unstable-2026-03-20";
 
   src = fetchFromGitHub {
     owner = "Gargaj";
     repo = "Foxotron";
-    tag = finalAttrs.version;
+    rev = "6edbf2e52e59a4206420bc667225a4e18778be76";
     fetchSubmodules = true;
-    hash = "sha256-OnZWoiQ5ASKQV73/W6nl17B2ANwqCy/PlybHbNwrOyQ=";
+    hash = "sha256-bqqtBXufeAncOQktpKFLkmc15p2Z8yrrGFLH62aXfj0=";
   };
 
-  patches = [
-    (fetchpatch {
-      name = "0001-assimp-Include-cstdint-for-std-uint32_t.patch";
-      url = "https://github.com/assimp/assimp/commit/108e3192a201635e49e99a91ff2044e1851a2953.patch";
-      stripLen = 1;
-      extraPrefix = "externals/assimp/";
-      hash = "sha256-rk0EFmgeZVwvx3NJOOob5Jwj9/J+eOtuAzfwp88o+J4=";
-    })
-  ];
-
   postPatch = ''
     substituteInPlace CMakeLists.txt \
-      --replace-fail "set(CMAKE_OSX_ARCHITECTURES x86_64)" "" \
-      --replace-fail "cmake_minimum_required(VERSION 3.0)" "cmake_minimum_required(VERSION 3.10)"
-
-    substituteInPlace externals/glm/CMakeLists.txt \
-      --replace-fail "cmake_minimum_required(VERSION 3.2 FATAL_ERROR)" "cmake_minimum_required(VERSION 3.10)" \
-      --replace-fail "cmake_policy(VERSION 3.2)" "cmake_policy(VERSION 3.10)"
-
-    # Outdated vendored assimp, many warnings with newer compilers, too old for CMake option to control this
-    # Note that this -Werror caused issues on darwin, so make sure to re-check builds there before removing this
-    substituteInPlace externals/assimp/code/CMakeLists.txt \
-      --replace-fail 'TARGET_COMPILE_OPTIONS(assimp PRIVATE -Werror)' ""
+      --replace-fail "set(CMAKE_OSX_ARCHITECTURES x86_64)" ""
+  ''
+  # From glfw package
+  + lib.optionalString stdenv.hostPlatform.isLinux ''
+    substituteInPlace externals/glfw/src/wl_init.c \
+      --replace-fail '"libdecor-0.so.0"' '"${lib.getLib libdecor}/lib/libdecor-0.so.0"' \
+      --replace-fail '"libwayland-client.so.0"' '"${lib.getLib wayland}/lib/libwayland-client.so.0"' \
+      --replace-fail '"libwayland-cursor.so.0"' '"${lib.getLib wayland}/lib/libwayland-cursor.so.0"' \
+      --replace-fail '"libwayland-egl.so.1"' '"${lib.getLib wayland}/lib/libwayland-egl.so.1"' \
+      --replace-fail '"libxkbcommon.so.0"' '"${lib.getLib libxkbcommon}/lib/libxkbcommon.so.0"'
   '';
 
   nativeBuildInputs = [
     cmake
     pkg-config
     makeWrapper
+  ]
+  ++ lib.optionals stdenv.hostPlatform.isLinux [
+    wayland-scanner
   ];
 
   buildInputs = [
@@ -74,6 +70,8 @@ stdenv.mkDerivation (finalAttrs: {
     alsa-lib
     fontconfig
     libGLU
+    libxkbcommon
+    wayland
   ];
 
   env.NIX_CFLAGS_COMPILE = toString [
@@ -98,7 +96,7 @@ stdenv.mkDerivation (finalAttrs: {
   '';
 
   passthru = {
-    updateScript = nix-update-script { };
+    updateScript = unstableGitUpdater { };
   };
 
   meta = {
