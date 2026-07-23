From: "Ian Kilgore" <iank@iank.org>
To: nixpkgs@nixlore.dev
Subject: [PATCH 012/100] liquid-dsp: move to by-name/
Date: Thu, 23 Jul 2026 18:09:46 +0000
Message-ID: <544946.patch.cff7efa75a1a@nixpkgs.nixlore.dev>
In-Reply-To: <544946@nixpkgs.nixlore.dev>
References: <544946@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/544946/commits/cff7efa75a1a2cc231881cdf8f8d259818730c49
X-GitHub-Login: panchoh
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 .../li/liquid-dsp/fix-cmake-pc-paths.patch    | 29 +++++++++++
 .../li/liquid-dsp/include-stdarg.patch        | 12 +++++
 pkgs/by-name/li/liquid-dsp/package.nix        | 50 +++++++++++++++++++
 .../libraries/liquid-dsp/default.nix          | 50 -------------------
 .../liquid-dsp/fix-cmake-pc-paths.patch       | 29 -----------
 .../libraries/liquid-dsp/include-stdarg.patch | 12 -----
 pkgs/top-level/all-packages.nix               |  4 --
 7 files changed, 91 insertions(+), 95 deletions(-)
 create mode 100644 pkgs/by-name/li/liquid-dsp/fix-cmake-pc-paths.patch
 create mode 100644 pkgs/by-name/li/liquid-dsp/include-stdarg.patch
 create mode 100644 pkgs/by-name/li/liquid-dsp/package.nix
 delete mode 100644 pkgs/development/libraries/liquid-dsp/default.nix
 delete mode 100644 pkgs/development/libraries/liquid-dsp/fix-cmake-pc-paths.patch
 delete mode 100644 pkgs/development/libraries/liquid-dsp/include-stdarg.patch

diff --git a/pkgs/by-name/li/liquid-dsp/fix-cmake-pc-paths.patch b/pkgs/by-name/li/liquid-dsp/fix-cmake-pc-paths.patch
new file mode 100644
index 000000000000..ed4d01061dc3
--- /dev/null
+++ b/pkgs/by-name/li/liquid-dsp/fix-cmake-pc-paths.patch
@@ -0,0 +1,29 @@
+diff --git a/CMakeLists.txt b/CMakeLists.txt
+index 07c123889..a6640515c 100644
+--- a/CMakeLists.txt
++++ b/CMakeLists.txt
+@@ -564,6 +564,9 @@ if (fftw3f_FOUND)
+     string(APPEND LIQUID_PC_LIBS_PRIVATE " -lfftw3f")
+ endif()
+ 
++cmake_path(APPEND libdir_for_pc_file "\${prefix}" "${CMAKE_INSTALL_LIBDIR}")
++cmake_path(APPEND includedir_for_pc_file "\${prefix}" "${CMAKE_INSTALL_INCLUDEDIR}")
++
+ configure_file(
+     cmake/liquid-dsp.pc.in
+     ${CMAKE_CURRENT_BINARY_DIR}/liquid-dsp.pc
+diff --git a/cmake/liquid-dsp.pc.in b/cmake/liquid-dsp.pc.in
+index 93597a7e4..06de85dee 100644
+--- a/cmake/liquid-dsp.pc.in
++++ b/cmake/liquid-dsp.pc.in
+@@ -2,8 +2,8 @@
+ 
+ prefix=@CMAKE_INSTALL_PREFIX@
+ exec_prefix=${prefix}
+-libdir=${prefix}/@CMAKE_INSTALL_LIBDIR@
+-includedir=${prefix}/@CMAKE_INSTALL_INCLUDEDIR@
++libdir=@libdir_for_pc_file@
++includedir=@includedir_for_pc_file@
+ 
+ Name: liquid-dsp
+ Description: Software-defined radio digital signal processing library
diff --git a/pkgs/by-name/li/liquid-dsp/include-stdarg.patch b/pkgs/by-name/li/liquid-dsp/include-stdarg.patch
new file mode 100644
index 000000000000..3eb68b99e636
--- /dev/null
+++ b/pkgs/by-name/li/liquid-dsp/include-stdarg.patch
@@ -0,0 +1,12 @@
+diff --git a/include/liquid.h b/include/liquid.h
+index 290778b50..52d898d07 100644
+--- a/include/liquid.h
++++ b/include/liquid.h
+@@ -34,6 +34,7 @@ extern "C" {
+ #include <stdlib.h>
+ #include <stdio.h>
+ #include <time.h>
++#include <stdarg.h>
+ 
+ // compile-time short file path: use __FILE_NAME__ if available (Clang 9+, GCC 12+)
+ #ifdef __FILE_NAME__
diff --git a/pkgs/by-name/li/liquid-dsp/package.nix b/pkgs/by-name/li/liquid-dsp/package.nix
new file mode 100644
index 000000000000..55e1192680bc
--- /dev/null
+++ b/pkgs/by-name/li/liquid-dsp/package.nix
@@ -0,0 +1,50 @@
+{
+  lib,
+  stdenv,
+  cmake,
+  fetchFromGitHub,
+  autoreconfHook,
+  darwin,
+  fixDarwinDylibNames,
+}:
+
+stdenv.mkDerivation rec {
+  pname = "liquid-dsp";
+  version = "1.8.0";
+
+  src = fetchFromGitHub {
+    owner = "jgaeddert";
+    repo = "liquid-dsp";
+    rev = "v${version}";
+    sha256 = "sha256-IvWtoXuuIvpJfY4cyRUsPHgax2/aytYShSdxEStiPYI=";
+  };
+
+  cmakeFlags = [
+    # Prevent native cpu arch from leaking into binaries.
+    (lib.cmakeBool "ENABLE_SIMD" false)
+    (lib.cmakeBool "FIND_SIMD" false)
+  ];
+
+  nativeBuildInputs = [
+    cmake
+  ]
+  ++ lib.optionals stdenv.hostPlatform.isDarwin [
+    darwin.autoSignDarwinBinariesHook
+    fixDarwinDylibNames
+  ];
+
+  patches = [
+    ./fix-cmake-pc-paths.patch
+    ./include-stdarg.patch
+  ];
+
+  doCheck = true;
+
+  meta = {
+    homepage = "https://liquidsdr.org/";
+    description = "Digital signal processing library for software-defined radios";
+    license = lib.licenses.mit;
+    platforms = lib.platforms.unix;
+    maintainers = with lib.maintainers; [ iank ];
+  };
+}
diff --git a/pkgs/development/libraries/liquid-dsp/default.nix b/pkgs/development/libraries/liquid-dsp/default.nix
deleted file mode 100644
index 6b4ce1c17233..000000000000
--- a/pkgs/development/libraries/liquid-dsp/default.nix
+++ /dev/null
@@ -1,50 +0,0 @@
-{
-  lib,
-  stdenv,
-  cmake,
-  fetchFromGitHub,
-  autoreconfHook,
-  autoSignDarwinBinariesHook,
-  fixDarwinDylibNames,
-}:
-
-stdenv.mkDerivation rec {
-  pname = "liquid-dsp";
-  version = "1.8.0";
-
-  src = fetchFromGitHub {
-    owner = "jgaeddert";
-    repo = "liquid-dsp";
-    rev = "v${version}";
-    sha256 = "sha256-IvWtoXuuIvpJfY4cyRUsPHgax2/aytYShSdxEStiPYI=";
-  };
-
-  cmakeFlags = [
-    # Prevent native cpu arch from leaking into binaries.
-    (lib.cmakeBool "ENABLE_SIMD" false)
-    (lib.cmakeBool "FIND_SIMD" false)
-  ];
-
-  nativeBuildInputs = [
-    cmake
-  ]
-  ++ lib.optionals stdenv.hostPlatform.isDarwin [
-    autoSignDarwinBinariesHook
-    fixDarwinDylibNames
-  ];
-
-  patches = [
-    ./fix-cmake-pc-paths.patch
-    ./include-stdarg.patch
-  ];
-
-  doCheck = true;
-
-  meta = {
-    homepage = "https://liquidsdr.org/";
-    description = "Digital signal processing library for software-defined radios";
-    license = lib.licenses.mit;
-    platforms = lib.platforms.unix;
-    maintainers = with lib.maintainers; [ iank ];
-  };
-}
diff --git a/pkgs/development/libraries/liquid-dsp/fix-cmake-pc-paths.patch b/pkgs/development/libraries/liquid-dsp/fix-cmake-pc-paths.patch
deleted file mode 100644
index ed4d01061dc3..000000000000
--- a/pkgs/development/libraries/liquid-dsp/fix-cmake-pc-paths.patch
+++ /dev/null
@@ -1,29 +0,0 @@
-diff --git a/CMakeLists.txt b/CMakeLists.txt
-index 07c123889..a6640515c 100644
---- a/CMakeLists.txt
-+++ b/CMakeLists.txt
-@@ -564,6 +564,9 @@ if (fftw3f_FOUND)
-     string(APPEND LIQUID_PC_LIBS_PRIVATE " -lfftw3f")
- endif()
- 
-+cmake_path(APPEND libdir_for_pc_file "\${prefix}" "${CMAKE_INSTALL_LIBDIR}")
-+cmake_path(APPEND includedir_for_pc_file "\${prefix}" "${CMAKE_INSTALL_INCLUDEDIR}")
-+
- configure_file(
-     cmake/liquid-dsp.pc.in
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
diff --git a/pkgs/development/libraries/liquid-dsp/include-stdarg.patch b/pkgs/development/libraries/liquid-dsp/include-stdarg.patch
deleted file mode 100644
index 3eb68b99e636..000000000000
--- a/pkgs/development/libraries/liquid-dsp/include-stdarg.patch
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
diff --git a/pkgs/top-level/all-packages.nix b/pkgs/top-level/all-packages.nix
index a04ca2e8c1b4..2946c515f9b7 100644
--- a/pkgs/top-level/all-packages.nix
+++ b/pkgs/top-level/all-packages.nix
@@ -6215,10 +6215,6 @@ with pkgs;
 
   libwpe-fdo = callPackage ../development/libraries/libwpe/fdo.nix { };
 
-  liquid-dsp = callPackage ../development/libraries/liquid-dsp {
-    inherit (darwin) autoSignDarwinBinariesHook;
-  };
-
   luabind = callPackage ../development/libraries/luabind { lua = lua5_1; };
 
   luabind_luajit = luabind.override { lua = luajit; };
