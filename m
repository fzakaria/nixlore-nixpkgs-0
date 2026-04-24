From: =?utf-8?q?Sandro_J=C3=A4ckel?= <sandro.jaeckel@gmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] intel-graphics-compiler: 2.30.1 -> 2.34.4
Date: Fri, 24 Apr 2026 15:59:06 +0000
Message-ID: <513112.patch.8ee482b5f16c@nixpkgs.nixlore.dev>
In-Reply-To: <513112@nixpkgs.nixlore.dev>
References: <513112@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/513112/commits/8ee482b5f16cec1bff9cd61593a06c7a0ad61a8d
X-GitHub-Login: SuperSandro2000
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Changelog: https://github.com/intel/intel-graphics-compiler/releases/tag/v2.32.7
Changelog: https://github.com/intel/intel-graphics-compiler/releases/tag/v2.34.4
---
 .../intel-graphics-compiler/bump-cmake.patch   | 18 ------------------
 .../in/intel-graphics-compiler/package.nix     | 12 ++++++------
 2 files changed, 6 insertions(+), 24 deletions(-)

diff --git a/pkgs/by-name/in/intel-graphics-compiler/bump-cmake.patch b/pkgs/by-name/in/intel-graphics-compiler/bump-cmake.patch
index 1227b9c0a2f9..2a15e8acd780 100644
--- a/pkgs/by-name/in/intel-graphics-compiler/bump-cmake.patch
+++ b/pkgs/by-name/in/intel-graphics-compiler/bump-cmake.patch
@@ -26,24 +26,6 @@ index d2e3f63fb0d3..75f013409990 100644
  
  message(STATUS "============================ SPIRV-Tools project ============================")
  
-diff --git a/visa/CMakeLists.txt b/visa/CMakeLists.txt
-index a96924e907c5..1e4b57516ce8 100644
---- a/igc/visa/CMakeLists.txt
-+++ b/igc/visa/CMakeLists.txt
-@@ -74,12 +74,7 @@ if (WIN32 OR UNIX)
-   add_subdirectory(iga/IGAExe)
- endif (WIN32 OR UNIX)
- 
--if(WIN32)
--  cmake_minimum_required(VERSION 3.1)
--  cmake_policy(SET CMP0043 OLD)
--else()
--  cmake_minimum_required(VERSION 2.8.12)
--endif(WIN32)
-+cmake_minimum_required(VERSION 3.5)
- 
- # In the case where this is the IGC build we need to add a dummy custom target check_headers
- add_custom_target(check_headers)
 diff --git a/visa/iga/GEDLibrary/GED_external/CMakeLists.txt b/visa/iga/GEDLibrary/GED_external/CMakeLists.txt
 index e40313fc1944..275fff1114a6 100644
 --- a/igc/visa/iga/GEDLibrary/GED_external/CMakeLists.txt
diff --git a/pkgs/by-name/in/intel-graphics-compiler/package.nix b/pkgs/by-name/in/intel-graphics-compiler/package.nix
index b1d16110f5e3..3c0a5c6c5eaf 100644
--- a/pkgs/by-name/in/intel-graphics-compiler/package.nix
+++ b/pkgs/by-name/in/intel-graphics-compiler/package.nix
@@ -19,7 +19,7 @@ let
 in
 stdenv.mkDerivation rec {
   pname = "intel-graphics-compiler";
-  version = "2.30.1";
+  version = "2.34.4";
 
   # See the repository for expected versions:
   # <https://github.com/intel/intel-graphics-compiler/blob/v2.16.0/documentation/build_ubuntu.md#revision-table>
@@ -29,7 +29,7 @@ stdenv.mkDerivation rec {
       owner = "intel";
       repo = "intel-graphics-compiler";
       tag = "v${version}";
-      hash = "sha256-S579+kK+bj0cI0BA2ccBPLMWuqZ1yIHcWiYEDPy0gxw=";
+      hash = "sha256-w20nrn3wo9Dvv3BILYBzuJTTLXqcWaRAF7SiPtryhwk=";
     })
     (fetchFromGitHub {
       name = "llvm-project";
@@ -49,15 +49,15 @@ stdenv.mkDerivation rec {
       name = "opencl-clang";
       owner = "intel";
       repo = "opencl-clang";
-      tag = "v16.0.9";
-      hash = "sha256-N6C9OY0ZV36KXdlPXQ+UW8AKdzg+0xMip9uPnsKAcH0=";
+      tag = "v16.0.11";
+      hash = "sha256-ema1jTNMHs3pUituVb1NPllc6cA8eYJHtDOjuEzIDWM=";
     })
     (fetchFromGitHub {
       name = "llvm-spirv";
       owner = "KhronosGroup";
       repo = "SPIRV-LLVM-Translator";
-      tag = "v16.0.22";
-      hash = "sha256-3ymwHSNqCdMIgzPYIYUIHMjJHSxdcGK11DF8qPM6nMs=";
+      tag = "v16.0.24";
+      hash = "sha256-aTcwfQt2WdOA44jfHdD7x7oxt8emSDexgZnI7MPVqvU=";
     })
   ];
 
