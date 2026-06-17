From: =?utf-8?q?Sandro_J=C3=A4ckel?= <sandro.jaeckel@gmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/2] intel-graphics-compiler: 2.34.4 -> 2.36.3
Date: Wed, 17 Jun 2026 22:12:55 +0000
Message-ID: <532799.patch.c5619642a143@nixpkgs.nixlore.dev>
In-Reply-To: <532799@nixpkgs.nixlore.dev>
References: <532799@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/532799/commits/c5619642a1435cbf0a2c3ac1292c32802870981b
X-GitHub-Login: SuperSandro2000
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Changelog: https://github.com/intel/intel-graphics-compiler/releases/tag/v2.35.5
Changelog: https://github.com/intel/intel-graphics-compiler/releases/tag/v2.36.3
---
 .../intel-graphics-compiler/bump-cmake.patch  | 45 -------------------
 .../in/intel-graphics-compiler/package.nix    | 36 +++++++++------
 2 files changed, 22 insertions(+), 59 deletions(-)
 delete mode 100644 pkgs/by-name/in/intel-graphics-compiler/bump-cmake.patch

diff --git a/pkgs/by-name/in/intel-graphics-compiler/bump-cmake.patch b/pkgs/by-name/in/intel-graphics-compiler/bump-cmake.patch
deleted file mode 100644
index 2a15e8acd780..000000000000
--- a/pkgs/by-name/in/intel-graphics-compiler/bump-cmake.patch
+++ /dev/null
@@ -1,45 +0,0 @@
-From bc76a7087e4621269bdf9080581088a6c8f6b3a6 Mon Sep 17 00:00:00 2001
-From: Chris Mayo <aklhfex@gmail.com>
-Date: Tue, 20 May 2025 19:27:57 +0100
-Subject: [PATCH] Raise minimum CMake version to 3.5
-
-For compatibility with CMake 4.0, which also removes CMP0043 OLD - there
-are no uses of COMPILE_DEFINITIONS_<CONFIG>.
-
-Signed-off-by: Chris Mayo <aklhfex@gmail.com>
----
- external/SPIRV-Tools/CMakeLists.txt             | 2 +-
- visa/CMakeLists.txt                             | 7 +------
- visa/iga/GEDLibrary/GED_external/CMakeLists.txt | 6 +-----
- 4 files changed, 4 insertions(+), 13 deletions(-)
-
-diff --git a/external/SPIRV-Tools/CMakeLists.txt b/external/SPIRV-Tools/CMakeLists.txt
-index d2e3f63fb0d3..75f013409990 100644
---- a/igc/external/SPIRV-Tools/CMakeLists.txt
-+++ b/igc/external/SPIRV-Tools/CMakeLists.txt
-@@ -6,7 +6,7 @@
- #
- #============================ end_copyright_notice =============================
- 
--cmake_minimum_required(VERSION 2.8.12)
-+cmake_minimum_required(VERSION 3.5)
- 
- message(STATUS "============================ SPIRV-Tools project ============================")
- 
-diff --git a/visa/iga/GEDLibrary/GED_external/CMakeLists.txt b/visa/iga/GEDLibrary/GED_external/CMakeLists.txt
-index e40313fc1944..275fff1114a6 100644
---- a/igc/visa/iga/GEDLibrary/GED_external/CMakeLists.txt
-+++ b/igc/visa/iga/GEDLibrary/GED_external/CMakeLists.txt
-@@ -7,11 +7,7 @@
- #============================ end_copyright_notice =============================
- 
- # GEDLibrary/GED
--if(WIN32)
--    cmake_minimum_required(VERSION 3.1)
--else()
--    cmake_minimum_required(VERSION 2.8.12)
--endif(WIN32)
-+cmake_minimum_required(VERSION 3.5)
- 
- project(GEDLibrary)
- 
diff --git a/pkgs/by-name/in/intel-graphics-compiler/package.nix b/pkgs/by-name/in/intel-graphics-compiler/package.nix
index 3c0a5c6c5eaf..99398395bf78 100644
--- a/pkgs/by-name/in/intel-graphics-compiler/package.nix
+++ b/pkgs/by-name/in/intel-graphics-compiler/package.nix
@@ -11,15 +11,28 @@
   intel-compute-runtime,
   python3,
   spirv-tools,
-  spirv-headers,
 }:
 
 let
-  llvmVersion = "16.0.6";
+  llvmVersion = "17.0.6";
+
+  spirv-headers = stdenv.mkDerivation {
+    pname = "spirv-headers";
+    version = "1.4.341.0-unstable-2026-04-29";
+
+    src = fetchFromGitHub {
+      owner = "KhronosGroup";
+      repo = "SPIRV-Headers";
+      rev = "b8a32968473ce852a809b9de5f04f02a5a9dfa78";
+      hash = "sha256-k5lAF7TxJ+8cXDnx7lQxG/3IjSTzYcqBl5PYY2gv9E8=";
+    };
+
+    nativeBuildInputs = [ cmake ];
+  };
 in
 stdenv.mkDerivation rec {
   pname = "intel-graphics-compiler";
-  version = "2.34.4";
+  version = "2.36.3";
 
   # See the repository for expected versions:
   # <https://github.com/intel/intel-graphics-compiler/blob/v2.16.0/documentation/build_ubuntu.md#revision-table>
@@ -29,14 +42,14 @@ stdenv.mkDerivation rec {
       owner = "intel";
       repo = "intel-graphics-compiler";
       tag = "v${version}";
-      hash = "sha256-w20nrn3wo9Dvv3BILYBzuJTTLXqcWaRAF7SiPtryhwk=";
+      hash = "sha256-0GzZQECcngF9b5lZyeIKXeM6w64WzCYFtHOobQKN80o=";
     })
     (fetchFromGitHub {
       name = "llvm-project";
       owner = "llvm";
       repo = "llvm-project";
       tag = "llvmorg-${llvmVersion}";
-      hash = "sha256-fspqSReX+VD+Nl/Cfq+tDcdPtnQPV1IRopNDfd5VtUs=";
+      hash = "sha256-8MEDLLhocshmxoEBRSKlJ/GzJ8nfuzQ8qn0X/vLA+ag=";
     })
     (fetchFromGitHub {
       name = "vc-intrinsics";
@@ -49,24 +62,19 @@ stdenv.mkDerivation rec {
       name = "opencl-clang";
       owner = "intel";
       repo = "opencl-clang";
-      tag = "v16.0.11";
-      hash = "sha256-ema1jTNMHs3pUituVb1NPllc6cA8eYJHtDOjuEzIDWM=";
+      tag = "v17.0.7";
+      hash = "sha256-7kQlH1Y4pnNvj/CS2qAVbYUl9FQWBuMew7i8CpORfKE=";
     })
     (fetchFromGitHub {
       name = "llvm-spirv";
       owner = "KhronosGroup";
       repo = "SPIRV-LLVM-Translator";
-      tag = "v16.0.24";
-      hash = "sha256-aTcwfQt2WdOA44jfHdD7x7oxt8emSDexgZnI7MPVqvU=";
+      tag = "v17.0.24";
+      hash = "sha256-s/dNWmT3KXdXK0CSVjqEfsY9r8ONAGMZ5KUy9FeqF0E=";
     })
   ];
 
   patches = [
-    # Raise minimum CMake version to 3.5
-    # https://github.com/intel/intel-graphics-compiler/commit/4f0123a7d67fb716b647f0ba5c1ab550abf2f97d
-    # https://github.com/intel/intel-graphics-compiler/pull/364
-    ./bump-cmake.patch
-
     # Fix for GCC 15 by adding a previously-implicit `#include <cstdint>` and
     # replacing `<ciso646>` with `<version>` in the the llvm directory. Based
     # on https://github.com/intel/intel-graphics-compiler/pull/383.
