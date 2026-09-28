From: "Ian Kilgore" <iank@iank.org>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] liquid-dsp: 1.8.2 -> 1.8.3
Date: Mon, 28 Sep 2026 03:12:10 +0000
Message-ID: <567731.patch.3214c1f44f59@nixpkgs.nixlore.dev>
In-Reply-To: <567731@nixpkgs.nixlore.dev>
References: <567731@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/567731/commits/3214c1f44f59e82fbe1c2926d007e164760a8247
X-GitHub-Login: iank
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 .../li/liquid-dsp/fix-cmake-pc-paths.patch    | 35 +++++++++----------
 .../li/liquid-dsp/include-stdarg.patch        | 12 -------
 pkgs/by-name/li/liquid-dsp/package.nix        |  9 ++---
 3 files changed, 18 insertions(+), 38 deletions(-)
 delete mode 100644 pkgs/by-name/li/liquid-dsp/include-stdarg.patch

diff --git a/pkgs/by-name/li/liquid-dsp/fix-cmake-pc-paths.patch b/pkgs/by-name/li/liquid-dsp/fix-cmake-pc-paths.patch
index ed4d01061dc3..8538e90f0c5f 100644
--- a/pkgs/by-name/li/liquid-dsp/fix-cmake-pc-paths.patch
+++ b/pkgs/by-name/li/liquid-dsp/fix-cmake-pc-paths.patch
@@ -1,29 +1,26 @@
 diff --git a/CMakeLists.txt b/CMakeLists.txt
-index 07c123889..a6640515c 100644
+index 69b9bebb2..8afb785ee 100644
 --- a/CMakeLists.txt
 +++ b/CMakeLists.txt
-@@ -564,6 +564,9 @@ if (fftw3f_FOUND)
+@@ -1,5 +1,5 @@
+ # cmake build file for liquid-dsp
+-cmake_minimum_required(VERSION 3.10)
++cmake_minimum_required(VERSION 3.20)
+ 
+ # parse version number from include/liquid.h
+ include(cmake/version.cmake)
+@@ -753,12 +753,8 @@ if (fftw3f_FOUND)
      string(APPEND LIQUID_PC_LIBS_PRIVATE " -lfftw3f")
  endif()
  
+-# NOTE: cmake_path(APPEND ...) requires cmake >= 3.20; we can keep the version number
+-#       at 3.10 by running an equivalent set() command
+-#cmake_path(APPEND libdir_for_pc_file "\${prefix}" "${CMAKE_INSTALL_LIBDIR}")
+-#cmake_path(APPEND includedir_for_pc_file "\${prefix}" "${CMAKE_INSTALL_INCLUDEDIR}")
+-set(libdir_for_pc_file     "\${prefix}/${CMAKE_INSTALL_LIBDIR}")
+-set(includedir_for_pc_file "\${prefix}/${CMAKE_INSTALL_INCLUDEDIR}")
 +cmake_path(APPEND libdir_for_pc_file "\${prefix}" "${CMAKE_INSTALL_LIBDIR}")
 +cmake_path(APPEND includedir_for_pc_file "\${prefix}" "${CMAKE_INSTALL_INCLUDEDIR}")
-+
+ 
  configure_file(
      cmake/liquid-dsp.pc.in
-     ${CMAKE_CURRENT_BINARY_DIR}/liquid-dsp.pc
-diff --git a/cmake/liquid-dsp.pc.in b/cmake/liquid-dsp.pc.in
-index 93597a7e4..06de85dee 100644
---- a/cmake/liquid-dsp.pc.in
-+++ b/cmake/liquid-dsp.pc.in
-@@ -2,8 +2,8 @@
- 
- prefix=@CMAKE_INSTALL_PREFIX@
- exec_prefix=${prefix}
--libdir=${prefix}/@CMAKE_INSTALL_LIBDIR@
--includedir=${prefix}/@CMAKE_INSTALL_INCLUDEDIR@
-+libdir=@libdir_for_pc_file@
-+includedir=@includedir_for_pc_file@
- 
- Name: liquid-dsp
- Description: Software-defined radio digital signal processing library
diff --git a/pkgs/by-name/li/liquid-dsp/include-stdarg.patch b/pkgs/by-name/li/liquid-dsp/include-stdarg.patch
deleted file mode 100644
index 3eb68b99e636..000000000000
--- a/pkgs/by-name/li/liquid-dsp/include-stdarg.patch
+++ /dev/null
@@ -1,12 +0,0 @@
-diff --git a/include/liquid.h b/include/liquid.h
-index 290778b50..52d898d07 100644
---- a/include/liquid.h
-+++ b/include/liquid.h
-@@ -34,6 +34,7 @@ extern "C" {
- #include <stdlib.h>
- #include <stdio.h>
- #include <time.h>
-+#include <stdarg.h>
- 
- // compile-time short file path: use __FILE_NAME__ if available (Clang 9+, GCC 12+)
- #ifdef __FILE_NAME__
diff --git a/pkgs/by-name/li/liquid-dsp/package.nix b/pkgs/by-name/li/liquid-dsp/package.nix
index b46e55e5ff2c..4f266bf244d0 100644
--- a/pkgs/by-name/li/liquid-dsp/package.nix
+++ b/pkgs/by-name/li/liquid-dsp/package.nix
@@ -9,22 +9,17 @@
 
 stdenv.mkDerivation rec {
   pname = "liquid-dsp";
-  version = "1.8.2";
+  version = "1.8.3";
 
   src = fetchFromGitHub {
     owner = "jgaeddert";
     repo = "liquid-dsp";
     rev = "v${version}";
-    sha256 = "sha256-WI0GLU/m3PVm1VjOTyPuKcopauiqdSullDyux9WUyKc=";
+    sha256 = "sha256-QRCPdngQCpC+o8fCLVoixPsZ25yI1ZEo8ePreC2S0Yk=";
   };
 
   patches = [
-    # Fix CMake absolute include/lib paths issue, see also
-    # - https://github.com/NixOS/nixpkgs/issues/144170
-    # - https://github.com/jgaeddert/liquid-dsp/pull/450
     ./fix-cmake-pc-paths.patch
-    # liquid.h uses va_list; needs stdarg.h
-    ./include-stdarg.patch
   ];
 
   nativeBuildInputs = [
