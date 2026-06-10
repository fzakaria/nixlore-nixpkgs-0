From: "Igor Melo" <igoracmelo@protonmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/4] libretro.melondsds: 1.2.0 -> 0-unstable-2026-03-03
Date: Wed, 10 Jun 2026 03:56:00 +0000
Message-ID: <530210.patch.27e1808a0f98@nixpkgs.nixlore.dev>
In-Reply-To: <530210@nixpkgs.nixlore.dev>
References: <530210@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/530210/commits/27e1808a0f98bd8a4e9ad6a4cf72848c4b29b0f3
X-GitHub-Login: igorcafe
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

- remove zlib replace which is not necessary anymore
- add patch so zlib won't try to modify itself on the store
---
 .../emulators/libretro/cores/melondsds.nix    | 28 +++++++++----------
 .../melondsds-zlib-no-zconf-rename.patch      | 23 +++++++++++++++
 2 files changed, 37 insertions(+), 14 deletions(-)
 create mode 100644 pkgs/applications/emulators/libretro/cores/patches/melondsds-zlib-no-zconf-rename.patch

diff --git a/pkgs/applications/emulators/libretro/cores/melondsds.nix b/pkgs/applications/emulators/libretro/cores/melondsds.nix
index ea5e45cbcfc7..0031171fe934 100644
--- a/pkgs/applications/emulators/libretro/cores/melondsds.nix
+++ b/pkgs/applications/emulators/libretro/cores/melondsds.nix
@@ -1,5 +1,6 @@
 {
   lib,
+  applyPatches,
   fetchFromGitHub,
   glm,
   libslirp,
@@ -28,8 +29,8 @@ let
   embed-binaries-src = fetchFromGitHub {
     owner = "andoalon";
     repo = "embed-binaries";
-    rev = "21f28cabbba02cd657578c70b7aedd0f141467ff";
-    hash = "sha256-iW3DBGdp/ykE3EoGcuirq5V5lKV0vemzIjDFrINzQPM=";
+    rev = "078b62beba97e8192c99bfb16d5e17220cfc7598";
+    hash = "sha256-EkK+ZCbrZ2Y9wJ864OIwRWDfHcmxzKMco0QAkLOQOwY=";
   };
   pntr-src = fetchFromGitHub {
     owner = "robloach";
@@ -44,22 +45,25 @@ let
     hash = "sha256-J5wAqF5yQ5KYArJJyKzaqscWsXq+KAPKXybYfVgasXs=";
   };
   # using nixpkgs zlib gives a linking error
-  zlib-src = fetchFromGitHub {
-    owner = "madler";
-    repo = "zlib";
-    rev = "570720b0c24f9686c33f35a1b3165c1f568b96be";
-    hash = "sha256-5g/Jo8M/jvkgV0NofSAV4JdwJSk5Lyv9iGRb2Kz/CC0=";
+  zlib-src = applyPatches {
+    src = fetchFromGitHub {
+      owner = "madler";
+      repo = "zlib";
+      rev = "925af44f3cde53c6b076611c297850091b5dc7bb";
+      hash = "sha256-TkPLWSN5QcPlL9D0kc/yhH0/puE9bFND24aj5NVDKYs=";
+    };
+    patches = [ ./patches/melondsds-zlib-no-zconf-rename.patch ];
   };
 in
 mkLibretroCore rec {
   core = "melondsds";
-  version = "1.2.0";
+  version = "0-unstable-2026-03-03";
 
   src = fetchFromGitHub {
     owner = "JesseTG";
     repo = "melonds-ds";
-    rev = "33c48260402865ef77667487528efd5ca7ce1233";
-    hash = "sha256-n5MZ6BWUWRi+jz34EbL+SeSkjFZeqQNXE3hS6JzS424=";
+    rev = "bac0256dc6a8736c5a228f57c562257e45fd49f3";
+    hash = "sha256-EeXYibPV9BPazC/i5UqXEd4BKlIZbNbPNgpsoo4ws7k=";
   };
 
   patches = [ ./patches/melondsds-noslirpcopy.patch ];
@@ -69,10 +73,6 @@ mkLibretroCore rec {
 
     substituteInPlace src/libretro/CMakeLists.txt \
       --replace-fail "include(embed-binaries)" "include(${embed-binaries-src}/cmake/embed-binaries.cmake)"
-
-    substituteInPlace cmake/FetchDependencies.cmake \
-      --replace-fail "set_target_properties(example" "set_target_properties(zlib_example" \
-      --replace-fail "set_target_properties(zlib_example64 minigzip64" "set_target_properties(zlib_example64"
   '';
 
   makefile = "";
diff --git a/pkgs/applications/emulators/libretro/cores/patches/melondsds-zlib-no-zconf-rename.patch b/pkgs/applications/emulators/libretro/cores/patches/melondsds-zlib-no-zconf-rename.patch
new file mode 100644
index 000000000000..9499ac9f921a
--- /dev/null
+++ b/pkgs/applications/emulators/libretro/cores/patches/melondsds-zlib-no-zconf-rename.patch
@@ -0,0 +1,23 @@
+diff --git a/CMakeLists.txt b/CMakeLists.txt
+index 13dd268..69779cf 100644
+--- a/CMakeLists.txt
++++ b/CMakeLists.txt
+@@ -62,18 +62,6 @@ if(MSVC)
+     include_directories(${CMAKE_CURRENT_SOURCE_DIR})
+ endif()
+ 
+-if(NOT CMAKE_CURRENT_SOURCE_DIR STREQUAL CMAKE_CURRENT_BINARY_DIR)
+-    # If we're doing an out of source build and the user has a zconf.h
+-    # in their source tree...
+-    if(EXISTS ${CMAKE_CURRENT_SOURCE_DIR}/zconf.h)
+-        message(STATUS "Renaming")
+-        message(STATUS "    ${CMAKE_CURRENT_SOURCE_DIR}/zconf.h")
+-        message(STATUS "to 'zconf.h.included' because this file is included with zlib")
+-        message(STATUS "but CMake generates it automatically in the build directory.")
+-        file(RENAME ${CMAKE_CURRENT_SOURCE_DIR}/zconf.h ${CMAKE_CURRENT_SOURCE_DIR}/zconf.h.included)
+-  endif()
+-endif()
+-
+ set(ZLIB_PC ${CMAKE_CURRENT_BINARY_DIR}/zlib.pc)
+ configure_file( ${CMAKE_CURRENT_SOURCE_DIR}/zlib.pc.cmakein
+ 		${ZLIB_PC} @ONLY)
