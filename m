From: "randomizedcoder" <dave.seddon.ca@gmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 29/65] rocmPackages_10.rdc: init at 10.1
Date: Tue, 27 Oct 2026 04:26:26 +0000
Message-ID: <579525.patch.d2c50910e5d6@nixpkgs.nixlore.dev>
In-Reply-To: <579525@nixpkgs.nixlore.dev>
References: <579525@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/579525/commits/d2c50910e5d695759bcb7c7d14384a7ebae39873
X-GitHub-Login: randomizedcoder
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Update the rocmPackages.rdc copy from the previous commit to ROCm 10.1
and add it to the rocmPackages_10 scope.

From "rocmPackages.rdc: drop CXXFLAGS patch fixed upstream in
therock-10.1":

ROCm/rocm-systems#2423 was closed without merging, but therock-10.1
fixes the same problem: projects/rdc/CMakeLists.txt now appends to
CMAKE_CXX_FLAGS instead of overwriting it. fix-cmake-cxxflags.patch no
longer applies. The libcap pkg-config patch (#2424) is still needed and
applies with offsets.

Assisted-by: Claude Code (claude-opus-5-5)
---
 pkgs/development/rocm-modules/10/default.nix  |   2 +
 .../rocm-modules/10/rdc/default.nix           |  10 +-
 .../10/rdc/fix-cmake-cxxflags.patch           | 217 ------------------
 3 files changed, 6 insertions(+), 223 deletions(-)
 delete mode 100644 pkgs/development/rocm-modules/10/rdc/fix-cmake-cxxflags.patch

diff --git a/pkgs/development/rocm-modules/10/default.nix b/pkgs/development/rocm-modules/10/default.nix
index d18d539f16a2..9f2264f660ab 100644
--- a/pkgs/development/rocm-modules/10/default.nix
+++ b/pkgs/development/rocm-modules/10/default.nix
@@ -65,6 +65,8 @@ let
 
       aqlprofile = self.callPackage ./aqlprofile { };
 
+      rdc = self.callPackage ./rdc { };
+
       rocm-docs-core = python3Packages.callPackage ../rocm-docs-core { };
 
       hip-common = self.callPackage ./hip-common { };
diff --git a/pkgs/development/rocm-modules/10/rdc/default.nix b/pkgs/development/rocm-modules/10/rdc/default.nix
index 6825df228c58..2328aad35bd8 100644
--- a/pkgs/development/rocm-modules/10/rdc/default.nix
+++ b/pkgs/development/rocm-modules/10/rdc/default.nix
@@ -49,7 +49,7 @@ let
 in
 stdenv.mkDerivation (finalAttrs: {
   pname = "rdc";
-  version = "7.2.4";
+  version = "10.1";
 
   outputs = [
     "out"
@@ -64,19 +64,17 @@ stdenv.mkDerivation (finalAttrs: {
   src = fetchFromGitHub {
     owner = "ROCm";
     repo = "rocm-systems";
-    tag = "rocm-${finalAttrs.version}";
+    tag = "therock-${finalAttrs.version}";
     sparseCheckout = [
       "projects/rdc"
       "shared"
     ];
-    hash = "sha256-SmySauRxFnEQJVTjGYf4TpmQclTwZG2RZrk3u6ko5Qo=";
+    hash = "sha256-tcov375DXHX1L/HhACevulzBOhq7Gp08j8SDEuVgPYU=";
   };
   sourceRoot = "${finalAttrs.src.name}/projects/rdc";
 
   patches = [
-    # https://github.com/ROCm/rocm-systems/pull/2423
-    ./fix-cmake-cxxflags.patch
-    # https://github.com/ROCm/rocm-systems/pull/2424
+    # Find libcap through pkg-config (https://github.com/ROCm/rocm-systems/pull/2424, closed)
     ./fix-libcap-pkgconfig.patch
   ];
 
diff --git a/pkgs/development/rocm-modules/10/rdc/fix-cmake-cxxflags.patch b/pkgs/development/rocm-modules/10/rdc/fix-cmake-cxxflags.patch
deleted file mode 100644
index bf7f3dbb0eef..000000000000
--- a/pkgs/development/rocm-modules/10/rdc/fix-cmake-cxxflags.patch
+++ /dev/null
@@ -1,217 +0,0 @@
-From 92f25181dbf722cb749e445851580df4ea779299 Mon Sep 17 00:00:00 2001
-From: Luna Nova <git@lunnova.dev>
-Date: Sun, 21 Dec 2025 08:01:08 -0800
-Subject: [PATCH 1/2] fix(rdc): set CMAKE_CXX_FLAGS after project() to avoid
- clobbering env
-
-CMAKE_CXX_FLAGS' initial value is set from $CXXFLAGS on project() call
-so the previous location ignored CXXFLAGS from env or CMake toolchain
-config.
-
-Ref: https://cmake.org/cmake/help/v4.2/variable/CMAKE_LANG_FLAGS_INIT.html
-Fixes: 874a7b438f ("CMAKE - Fix build types")
----
- CMakeLists.txt | 48 +++++++++++++++++++------------------
- 1 file changed, 25 insertions(+), 23 deletions(-)
-
-diff --git a/CMakeLists.txt b/CMakeLists.txt
-index 907c9fbff42..8b386c7be3d 100755
---- a/CMakeLists.txt
-+++ b/CMakeLists.txt
-@@ -55,29 +55,6 @@ set_property(
-     PROPERTY STRINGS "Debug" "Release" "RelWithDebInfo" "MinSizeRel"
- )
- 
--# Set compile flags
--set(CMAKE_CXX_FLAGS "${CMAKE_CXX_FLAGS} -Wall -Wextra -m64 -msse -msse2")
--set(CMAKE_CXX_FLAGS_DEBUG
--    "${CMAKE_CXX_FLAGS_DEBUG} -O0 -ggdb -DDEBUG"
--    CACHE STRING
--    "Flags for Debug builds"
--)
--set(CMAKE_CXX_FLAGS_RELEASE
--    "${CMAKE_CXX_FLAGS_RELEASE} -O2 -s -DNDEBUG"
--    CACHE STRING
--    "Flags for Release builds"
--)
--set(CMAKE_CXX_FLAGS_RELWITHDEBINFO
--    "${CMAKE_CXX_FLAGS_RELWITHDEBINFO} -O2 -g -DNDEBUG"
--    CACHE STRING
--    "Flags for RelWithDebInfo builds"
--)
--set(CMAKE_CXX_FLAGS_MINSIZEREL
--    "${CMAKE_CXX_FLAGS_MINSIZEREL} -Os -DNDEBUG"
--    CACHE STRING
--    "Flags for MinSizeRel builds"
--)
--
- set(CMAKE_MODULE_PATH
-     "${CMAKE_CURRENT_SOURCE_DIR}/cmake_modules/"
-     CACHE INTERNAL
-@@ -155,6 +132,31 @@ project(${RDC} VERSION "${VERSION_STRING}" HOMEPAGE_URL "https://github.com/Rade
- # this must go after project()
- include(GNUInstallDirs)
- 
-+# NB: CMAKE_<LANG>_FLAGS are initialized from environment (CXXFLAGS et al.)
-+# during project(). Setting them before project() discards env and toolchain
-+# defaults. Cf. CMAKE_<LANG>_FLAGS_INIT for toolchain overrides.
-+set(CMAKE_CXX_FLAGS "${CMAKE_CXX_FLAGS} -Wall -Wextra -m64 -msse -msse2")
-+set(CMAKE_CXX_FLAGS_DEBUG
-+    "${CMAKE_CXX_FLAGS_DEBUG} -O0 -ggdb -DDEBUG"
-+    CACHE STRING
-+    "Flags for Debug builds"
-+)
-+set(CMAKE_CXX_FLAGS_RELEASE
-+    "${CMAKE_CXX_FLAGS_RELEASE} -O2 -s -DNDEBUG"
-+    CACHE STRING
-+    "Flags for Release builds"
-+)
-+set(CMAKE_CXX_FLAGS_RELWITHDEBINFO
-+    "${CMAKE_CXX_FLAGS_RELWITHDEBINFO} -O2 -g -DNDEBUG"
-+    CACHE STRING
-+    "Flags for RelWithDebInfo builds"
-+)
-+set(CMAKE_CXX_FLAGS_MINSIZEREL
-+    "${CMAKE_CXX_FLAGS_MINSIZEREL} -Os -DNDEBUG"
-+    CACHE STRING
-+    "Flags for MinSizeRel builds"
-+)
-+
- set(COMMON_DIR "${CMAKE_CURRENT_SOURCE_DIR}/common")
- 
- set(GRPC_ROOT_DEFAULT "/usr")
-
-From 0c8710c3570963b29c709b1cd1f78b15fd73a950 Mon Sep 17 00:00:00 2001
-From: Luna Nova <git@lunnova.dev>
-Date: Sun, 21 Dec 2025 08:13:04 -0800
-Subject: [PATCH 2/2] fix(rdc): don't reimplement CMake default build type flag
- logic
-
-The previous approach was overly complicated and added nothing. CMake already defaults
-similar flags for each of the default supported build types.
-Additionally, the previous flags broke AArch64 as -m64 -msse are incompatible.
-It's not necessary to explicitly set this with modern toolchains.
-
-Fixes: 874a7b438f ("CMAKE - Fix build types")
-Fixes: bc7f01e992 ("Initial RDC commit")
----
- CMakeLists.txt               | 25 +---------------------
- example/CMakeLists.txt       | 26 ++---------------------
- tests/example/CMakeLists.txt | 24 +--------------------
- 3 files changed, 4 insertions(+), 71 deletions(-)
-
-diff --git a/CMakeLists.txt b/CMakeLists.txt
-index 8b386c7be3d..251fcddd653 100755
---- a/CMakeLists.txt
-+++ b/CMakeLists.txt
-@@ -132,30 +132,7 @@ project(${RDC} VERSION "${VERSION_STRING}" HOMEPAGE_URL "https://github.com/Rade
- # this must go after project()
- include(GNUInstallDirs)
- 
--# NB: CMAKE_<LANG>_FLAGS are initialized from environment (CXXFLAGS et al.)
--# during project(). Setting them before project() discards env and toolchain
--# defaults. Cf. CMAKE_<LANG>_FLAGS_INIT for toolchain overrides.
--set(CMAKE_CXX_FLAGS "${CMAKE_CXX_FLAGS} -Wall -Wextra -m64 -msse -msse2")
--set(CMAKE_CXX_FLAGS_DEBUG
--    "${CMAKE_CXX_FLAGS_DEBUG} -O0 -ggdb -DDEBUG"
--    CACHE STRING
--    "Flags for Debug builds"
--)
--set(CMAKE_CXX_FLAGS_RELEASE
--    "${CMAKE_CXX_FLAGS_RELEASE} -O2 -s -DNDEBUG"
--    CACHE STRING
--    "Flags for Release builds"
--)
--set(CMAKE_CXX_FLAGS_RELWITHDEBINFO
--    "${CMAKE_CXX_FLAGS_RELWITHDEBINFO} -O2 -g -DNDEBUG"
--    CACHE STRING
--    "Flags for RelWithDebInfo builds"
--)
--set(CMAKE_CXX_FLAGS_MINSIZEREL
--    "${CMAKE_CXX_FLAGS_MINSIZEREL} -Os -DNDEBUG"
--    CACHE STRING
--    "Flags for MinSizeRel builds"
--)
-+add_compile_options(-Wall -Wextra)
- 
- set(COMMON_DIR "${CMAKE_CURRENT_SOURCE_DIR}/common")
- 
-diff --git a/example/CMakeLists.txt b/example/CMakeLists.txt
-index 378a2005818..7c51307ec38 100755
---- a/example/CMakeLists.txt
-+++ b/example/CMakeLists.txt
-@@ -31,30 +31,6 @@ cmake_minimum_required(VERSION 3.15)
- option(CMAKE_VERBOSE_MAKEFILE "Enable verbose output" ON)
- option(CMAKE_EXPORT_COMPILE_COMMANDS "Export compile commands for linters and autocompleters" ON)
- 
--# Set compile flags
--set(CMAKE_CXX_FLAGS "${CMAKE_CXX_FLAGS} -Wall -Wextra -m64 -msse -msse2")
--set(CMAKE_CXX_FLAGS_DEBUG
--    "${CMAKE_CXX_FLAGS_DEBUG} -O0 -ggdb -DDEBUG"
--    CACHE STRING
--    "Flags for Debug builds"
--)
--# note: no '-s' here unlike other CMakeLists.txt
--set(CMAKE_CXX_FLAGS_RELEASE
--    "${CMAKE_CXX_FLAGS_RELEASE} -O2 -DNDEBUG"
--    CACHE STRING
--    "Flags for Release builds"
--)
--set(CMAKE_CXX_FLAGS_RELWITHDEBINFO
--    "${CMAKE_CXX_FLAGS_RELWITHDEBINFO} -O2 -g -DNDEBUG"
--    CACHE STRING
--    "Flags for RelWithDebInfo builds"
--)
--set(CMAKE_CXX_FLAGS_MINSIZEREL
--    "${CMAKE_CXX_FLAGS_MINSIZEREL} -Os -DNDEBUG"
--    CACHE STRING
--    "Flags for MinSizeRel builds"
--)
--
- set(CMAKE_CXX_STANDARD 17 CACHE STRING "The C++ standard to use")
- set(CMAKE_CXX_STANDARD_REQUIRED ON)
- set(CMAKE_CXX_EXTENSIONS OFF)
-@@ -66,6 +42,8 @@ endif()
- 
- project(RDC_example)
- 
-+add_compile_options(-Wall -Wextra)
-+
- # provides cmake_print_variables(VAR)
- include(CMakePrintHelpers)
- 
-diff --git a/tests/example/CMakeLists.txt b/tests/example/CMakeLists.txt
-index d5614f387bd..13c2f3857a1 100755
---- a/tests/example/CMakeLists.txt
-+++ b/tests/example/CMakeLists.txt
-@@ -22,29 +22,7 @@ message("&&&&&&&&&&&&&&&&&&&&&&&&&&&&&&&&&&&&&&&&&&&&&&&&&&&&&&&&&&&&&&&&&&&")
- message("                       Cmake Example Lib                           ")
- message("&&&&&&&&&&&&&&&&&&&&&&&&&&&&&&&&&&&&&&&&&&&&&&&&&&&&&&&&&&&&&&&&&&&")
- 
--# Set compile flags
--set(CMAKE_CXX_FLAGS "${CMAKE_CXX_FLAGS} -Wall -Wextra -m64 -msse -msse2")
--set(CMAKE_CXX_FLAGS_DEBUG
--    "${CMAKE_CXX_FLAGS_DEBUG} -O0 -ggdb -DDEBUG"
--    CACHE STRING
--    "Flags for Debug builds"
--)
--# note: no '-s' here unlike other CMakeLists.txt
--set(CMAKE_CXX_FLAGS_RELEASE
--    "${CMAKE_CXX_FLAGS_RELEASE} -O2 -DNDEBUG"
--    CACHE STRING
--    "Flags for Release builds"
--)
--set(CMAKE_CXX_FLAGS_RELWITHDEBINFO
--    "${CMAKE_CXX_FLAGS_RELWITHDEBINFO} -O2 -g -DNDEBUG"
--    CACHE STRING
--    "Flags for RelWithDebInfo builds"
--)
--set(CMAKE_CXX_FLAGS_MINSIZEREL
--    "${CMAKE_CXX_FLAGS_MINSIZEREL} -Os -DNDEBUG"
--    CACHE STRING
--    "Flags for MinSizeRel builds"
--)
-+add_compile_options(-Wall -Wextra)
- 
- # Required Defines first:
- 
