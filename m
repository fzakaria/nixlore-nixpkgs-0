From: =?utf-8?q?Sandro_J=C3=A4ckel?= <sandro.jaeckel@gmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] intel-graphics-compiler: fix build with cmake 4
Date: Mon, 06 Oct 2025 13:11:37 +0000
Message-ID: <449133.patch.ac194b0e0dd1@nixpkgs.nixlore.dev>
In-Reply-To: <449133@nixpkgs.nixlore.dev>
References: <449133@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/449133/commits/ac194b0e0dd1ad78620bb77c31c6ca54b6ef8caf
X-GitHub-Login: SuperSandro2000
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 .../intel-graphics-compiler/bump-cmake.patch  | 77 +++++++++++++++++++
 .../in/intel-graphics-compiler/package.nix    |  8 ++
 2 files changed, 85 insertions(+)
 create mode 100644 pkgs/by-name/in/intel-graphics-compiler/bump-cmake.patch

diff --git a/pkgs/by-name/in/intel-graphics-compiler/bump-cmake.patch b/pkgs/by-name/in/intel-graphics-compiler/bump-cmake.patch
new file mode 100644
index 000000000000..518accce964e
--- /dev/null
+++ b/pkgs/by-name/in/intel-graphics-compiler/bump-cmake.patch
@@ -0,0 +1,77 @@
+From bc76a7087e4621269bdf9080581088a6c8f6b3a6 Mon Sep 17 00:00:00 2001
+From: Chris Mayo <aklhfex@gmail.com>
+Date: Tue, 20 May 2025 19:27:57 +0100
+Subject: [PATCH] Raise minimum CMake version to 3.5
+
+For compatibility with CMake 4.0, which also removes CMP0043 OLD - there
+are no uses of COMPILE_DEFINITIONS_<CONFIG>.
+
+Signed-off-by: Chris Mayo <aklhfex@gmail.com>
+---
+ IGC/MDAutogen/CMakeLists.txt                    | 2 +-
+ external/SPIRV-Tools/CMakeLists.txt             | 2 +-
+ visa/CMakeLists.txt                             | 7 +------
+ visa/iga/GEDLibrary/GED_external/CMakeLists.txt | 6 +-----
+ 4 files changed, 4 insertions(+), 13 deletions(-)
+
+diff --git a/IGC/MDAutogen/CMakeLists.txt b/IGC/MDAutogen/CMakeLists.txt
+index c9522feea29d..0a79b3c8e32b 100644
+--- a/igc/IGC/MDAutogen/CMakeLists.txt
++++ b/igc/IGC/MDAutogen/CMakeLists.txt
+@@ -6,7 +6,7 @@
+ #
+ #============================ end_copyright_notice =============================
+ 
+-cmake_minimum_required(VERSION 2.8.12)
++cmake_minimum_required(VERSION 3.5)
+ 
+ set(_autogenScript "${IGC_SOURCE_DIR}/common/autogen.py")
+ set(_autogenSource "${IGC_SOURCE_DIR}/common/MDFrameWork.h")
+diff --git a/external/SPIRV-Tools/CMakeLists.txt b/external/SPIRV-Tools/CMakeLists.txt
+index d2e3f63fb0d3..75f013409990 100644
+--- a/igc/external/SPIRV-Tools/CMakeLists.txt
++++ b/igc/external/SPIRV-Tools/CMakeLists.txt
+@@ -6,7 +6,7 @@
+ #
+ #============================ end_copyright_notice =============================
+ 
+-cmake_minimum_required(VERSION 2.8.12)
++cmake_minimum_required(VERSION 3.5)
+ 
+ message(STATUS "============================ SPIRV-Tools project ============================")
+ 
+diff --git a/visa/CMakeLists.txt b/visa/CMakeLists.txt
+index a96924e907c5..1e4b57516ce8 100644
+--- a/igc/visa/CMakeLists.txt
++++ b/igc/visa/CMakeLists.txt
+@@ -74,12 +74,7 @@ if (WIN32 OR UNIX)
+   add_subdirectory(iga/IGAExe)
+ endif (WIN32 OR UNIX)
+ 
+-if(WIN32)
+-  cmake_minimum_required(VERSION 3.1)
+-  cmake_policy(SET CMP0043 OLD)
+-else()
+-  cmake_minimum_required(VERSION 2.8.12)
+-endif(WIN32)
++cmake_minimum_required(VERSION 3.5)
+ 
+ # In the case where this is the IGC build we need to add a dummy custom target check_headers
+ add_custom_target(check_headers)
+diff --git a/visa/iga/GEDLibrary/GED_external/CMakeLists.txt b/visa/iga/GEDLibrary/GED_external/CMakeLists.txt
+index e40313fc1944..275fff1114a6 100644
+--- a/igc/visa/iga/GEDLibrary/GED_external/CMakeLists.txt
++++ b/igc/visa/iga/GEDLibrary/GED_external/CMakeLists.txt
+@@ -7,11 +7,7 @@
+ #============================ end_copyright_notice =============================
+ 
+ # GEDLibrary/GED
+-if(WIN32)
+-    cmake_minimum_required(VERSION 3.1)
+-else()
+-    cmake_minimum_required(VERSION 2.8.12)
+-endif(WIN32)
++cmake_minimum_required(VERSION 3.5)
+ 
+ project(GEDLibrary)
+ 
diff --git a/pkgs/by-name/in/intel-graphics-compiler/package.nix b/pkgs/by-name/in/intel-graphics-compiler/package.nix
index d30b7b783e7b..2c3e65dcf9fe 100644
--- a/pkgs/by-name/in/intel-graphics-compiler/package.nix
+++ b/pkgs/by-name/in/intel-graphics-compiler/package.nix
@@ -2,6 +2,7 @@
   lib,
   stdenv,
   fetchFromGitHub,
+  fetchpatch,
   cmake,
   ninja,
   git,
@@ -58,6 +59,13 @@ stdenv.mkDerivation rec {
     })
   ];
 
+  patches = [
+    # Raise minimum CMake version to 3.5
+    # https://github.com/intel/intel-graphics-compiler/commit/4f0123a7d67fb716b647f0ba5c1ab550abf2f97d
+    # https://github.com/intel/intel-graphics-compiler/pull/364
+    ./bump-cmake.patch
+  ];
+
   sourceRoot = ".";
 
   cmakeDir = "../igc";
