From: "randomizedcoder" <dave.seddon.ca@gmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 24/61] rocmPackages_10.rocprof-trace-decoder: init at 0.2.2
Date: Tue, 27 Oct 2026 04:26:18 +0000
Message-ID: <579524.patch.09e87ec2a048@nixpkgs.nixlore.dev>
In-Reply-To: <579524@nixpkgs.nixlore.dev>
References: <579524@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/579524/commits/09e87ec2a048017a544084130f47c441e1df09c4
X-GitHub-Login: randomizedcoder
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Update the rocmPackages.rocprof-trace-decoder copy from the previous
commit to ROCm 10.1 and add it to the rocmPackages_10 scope.

From "rocmPackages.rocprof-trace-decoder: 0.1.7 -> 0.2.2":

Track the rocm-systems monorepo at the therock-10.1 tag (the project
keeps its own 0.x version, so the tag cannot derive from
finalAttrs.version). Drop both local patches:
use-system-dependencies.patch is obsolete (upstream removed the json
FetchContent and prefers system gtest) and fix-test-dependency.patch (PR
#3800) is merged upstream. Disable the ATT integration tests, which need
pyelftools and bundled fixtures.

From "rocmPackages.rocprof-trace-decoder: take comgr and runtime from
the scope":

It took the top-level rocmPackages and used rocmPackages.rocm-comgr and
rocmPackages.rocm-runtime, so the per-arch scopes (rocmPackages.gfx906,
...) and any other instance of the scope built it against the default
set's libraries. Take them as scope arguments like every other package.
The default rocmPackages.rocprof-trace-decoder derivation is unchanged.

Assisted-by: Claude Code (claude-opus-5-5)
---
 pkgs/development/rocm-modules/10/default.nix  |  2 +
 .../10/rocprof-trace-decoder/default.nix      | 25 +++---
 .../fix-test-dependency.patch                 | 15 ----
 .../use-system-dependencies.patch             | 81 -------------------
 4 files changed, 14 insertions(+), 109 deletions(-)
 delete mode 100644 pkgs/development/rocm-modules/10/rocprof-trace-decoder/fix-test-dependency.patch
 delete mode 100644 pkgs/development/rocm-modules/10/rocprof-trace-decoder/use-system-dependencies.patch

diff --git a/pkgs/development/rocm-modules/10/default.nix b/pkgs/development/rocm-modules/10/default.nix
index 853eb103d452..a11712cb371a 100644
--- a/pkgs/development/rocm-modules/10/default.nix
+++ b/pkgs/development/rocm-modules/10/default.nix
@@ -86,6 +86,8 @@ let
 
       rocprof-compute-viewer = self.callPackage ../rocprof-compute-viewer { };
 
+      rocprof-trace-decoder = self.callPackage ./rocprof-trace-decoder { };
+
       roctracer = self.callPackage ./roctracer { };
 
       mscclpp = self.callPackage ../mscclpp { };
diff --git a/pkgs/development/rocm-modules/10/rocprof-trace-decoder/default.nix b/pkgs/development/rocm-modules/10/rocprof-trace-decoder/default.nix
index 3ab1bb644688..77eaa6dc1e31 100644
--- a/pkgs/development/rocm-modules/10/rocprof-trace-decoder/default.nix
+++ b/pkgs/development/rocm-modules/10/rocprof-trace-decoder/default.nix
@@ -2,7 +2,8 @@
   lib,
   stdenv,
   fetchFromGitHub,
-  rocmPackages,
+  rocm-comgr,
+  rocm-runtime,
   cmake,
   python3,
   nlohmann_json,
@@ -11,39 +12,37 @@
 
 stdenv.mkDerivation (finalAttrs: {
   pname = "rocprof-trace-decoder";
-  version = "0.1.7";
+  version = "0.2.2";
 
   src = fetchFromGitHub {
     owner = "ROCm";
     repo = "rocm-systems";
-    # No tags (yet?)
-    rev = "feeca99950c590e0b8228733405c4a1a10fa4773";
+    # rocprof-trace-decoder keeps its own 0.x version, so the rocm-systems
+    # monorepo tag cannot be derived from finalAttrs.version like sibling packages.
+    rev = "therock-10.1";
     sparseCheckout = [
       "projects/rocprof-trace-decoder"
       "shared"
     ];
-    hash = "sha256-aJhPiZf5380jj2IeCipgcTEQYogr5R19UnVwKRGnkxo=";
+    hash = "sha256-0cbkljtw/gZJwXPUpJuLXpQlXfR/MQgEGbLDsRdzpcw=";
   };
 
   sourceRoot = "${finalAttrs.src.name}/projects/rocprof-trace-decoder";
 
-  patches = [
-    ./use-system-dependencies.patch
-    # https://github.com/ROCm/rocm-systems/pull/3800
-    ./fix-test-dependency.patch
-  ];
-
   strictDeps = true;
 
   nativeBuildInputs = [ cmake ];
 
   buildInputs = [
-    rocmPackages.rocm-comgr
-    rocmPackages.rocm-runtime
+    rocm-comgr
+    rocm-runtime
   ];
 
   cmakeFlags = [
     (lib.cmakeBool "BUILD_TESTS" finalAttrs.finalPackage.doCheck)
+    # The ATT integration tests need the pyelftools python module
+    # and bundled trace-data fixtures; keep the unit tests, skip integration.
+    (lib.cmakeBool "BUILD_INTEGRATION_TESTS" false)
   ];
 
   nativeCheckInputs = [
diff --git a/pkgs/development/rocm-modules/10/rocprof-trace-decoder/fix-test-dependency.patch b/pkgs/development/rocm-modules/10/rocprof-trace-decoder/fix-test-dependency.patch
deleted file mode 100644
index 7278ec688094..000000000000
--- a/pkgs/development/rocm-modules/10/rocprof-trace-decoder/fix-test-dependency.patch
+++ /dev/null
@@ -1,15 +0,0 @@
-diff --git a/test/CMakeLists.txt b/test/CMakeLists.txt
-index a923cadce53..95a4d3a807f 100644
---- a/test/CMakeLists.txt
-+++ b/test/CMakeLists.txt
-@@ -186,7 +186,9 @@ if(BUILD_INTEGRATION_TESTS)
-                            WORKING_DIRECTORY
-                            ${TEST_BIN_DIR}
-                            FIXTURES_REQUIRED
--                           unpack_data)
-+                           unpack_data
-+                           DEPENDS
-+                           ${DATA}_execute)
-         endif()
-     endforeach(DATA)
- endif()
diff --git a/pkgs/development/rocm-modules/10/rocprof-trace-decoder/use-system-dependencies.patch b/pkgs/development/rocm-modules/10/rocprof-trace-decoder/use-system-dependencies.patch
deleted file mode 100644
index 1f821a111088..000000000000
--- a/pkgs/development/rocm-modules/10/rocprof-trace-decoder/use-system-dependencies.patch
+++ /dev/null
@@ -1,81 +0,0 @@
-diff --git a/test/CMakeLists.txt b/test/CMakeLists.txt
-index a923cad..53b0f49 100644
---- a/test/CMakeLists.txt
-+++ b/test/CMakeLists.txt
-@@ -34,13 +34,7 @@ if(DISABLE_COMGR)
- endif()
- 
- if(NOT APPLE AND BUILD_INTEGRATION_TESTS)
--    # Add nlohmann JSON as an external dependency
--    include(FetchContent)
--    FetchContent_Declare(
--        json
--        GIT_REPOSITORY https://github.com/nlohmann/json.git
--        GIT_TAG v3.11.3)
--    FetchContent_MakeAvailable(json)
-+    find_package(nlohmann_json REQUIRED)
- 
-     add_subdirectory(att-tool)
- endif()
-diff --git a/test/att-tool/CMakeLists.txt b/test/att-tool/CMakeLists.txt
-index 208af16..acd161f 100644
---- a/test/att-tool/CMakeLists.txt
-+++ b/test/att-tool/CMakeLists.txt
-@@ -1,7 +1,7 @@
- #
- # ATT decoder wrapper library for use by the rocprofv3 tool
- #
--find_library(COMGR REQUIRED NAMES amd_comgr HINTS /opt/rocm/lib)
-+find_library(COMGR REQUIRED NAMES amd_comgr)
- 
- set(ATT_TOOL_SOURCE_FILES
-     waitcnt/analysis.cpp
-@@ -19,8 +19,11 @@ set(ATT_TOOL_SOURCE_FILES
- 
- set(DECODER_SRC ${CMAKE_CURRENT_SOURCE_DIR}/../../source/)
- 
--set(INCLUDE_DIRS ${CMAKE_CURRENT_SOURCE_DIR}/../../include/ ${DECODER_SRC} ${CMAKE_CURRENT_SOURCE_DIR} ${json_SOURCE_DIR}/include /opt/rocm/include)
--set(LINK_LIBS ${COMGR} pthread)
-+set(INCLUDE_DIRS ${CMAKE_CURRENT_SOURCE_DIR}/../../include/ ${DECODER_SRC} ${CMAKE_CURRENT_SOURCE_DIR})
-+find_path(COMGR_INCLUDE_DIR REQUIRED NAMES amd_comgr.h PATH_SUFFIXES amd_comgr)
-+find_path(HSA_INCLUDE_DIR REQUIRED NAMES hsa/amd_hsa_elf.h)
-+set(LINK_LIBS ${COMGR} pthread nlohmann_json::nlohmann_json)
-+list(APPEND INCLUDE_DIRS ${COMGR_INCLUDE_DIR} ${HSA_INCLUDE_DIR})
- 
- # Sources re-globbed only for sanitizer builds
- file(GLOB ATT_DECODER_V3_FILES
-diff --git a/test/att-tool/sdk/disassembly.hpp b/test/att-tool/sdk/disassembly.hpp
-index c054143..ec3d6d2 100644
---- a/test/att-tool/sdk/disassembly.hpp
-+++ b/test/att-tool/sdk/disassembly.hpp
-@@ -22,7 +22,7 @@
- 
- #pragma once
- 
--#include <amd_comgr/amd_comgr.h>
-+#include <amd_comgr.h>
- #include <hsa/amd_hsa_elf.h>
- 
- #include <fcntl.h>
-diff --git a/test/unit/CMakeLists.txt b/test/unit/CMakeLists.txt
-index 8adafc0..9501efe 100644
---- a/test/unit/CMakeLists.txt
-+++ b/test/unit/CMakeLists.txt
-@@ -9,16 +9,7 @@ project(att-decoder-unit-tests LANGUAGES CXX)
- set(CMAKE_CXX_STANDARD 17)
- set(CMAKE_CXX_STANDARD_REQUIRED ON)
- 
--# Fetch GoogleTest
--include(FetchContent)
--FetchContent_Declare(
--    googletest
--    GIT_REPOSITORY https://github.com/google/googletest.git
--    GIT_TAG v1.14.0)
--set(INSTALL_GTEST
--    OFF
--    CACHE BOOL "" FORCE)
--FetchContent_MakeAvailable(googletest)
-+find_package(GTest REQUIRED)
- 
- enable_testing()
- 
