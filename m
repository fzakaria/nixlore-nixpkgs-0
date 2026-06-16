From: "Phillip Seeber" <phillip.seeber@googlemail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 3/8] dftd4: 3.7.0 -> 4.2.0
Date: Tue, 16 Jun 2026 19:26:18 +0000
Message-ID: <532430.patch.74b30eb3a137@nixpkgs.nixlore.dev>
In-Reply-To: <532430@nixpkgs.nixlore.dev>
References: <532430@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/532430/commits/74b30eb3a137ebae135fd3b162125ec6a7785022
X-GitHub-Login: sheepforce
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/by-name/df/dftd4/build-paths.patch       | 65 +++++++++++++++++++
 pkgs/by-name/df/dftd4/cmake.patch             | 13 ----
 .../by-name/df/dftd4/fortran-module-dir.patch | 56 ----------------
 pkgs/by-name/df/dftd4/package.nix             | 13 ++--
 4 files changed, 70 insertions(+), 77 deletions(-)
 create mode 100644 pkgs/by-name/df/dftd4/build-paths.patch
 delete mode 100644 pkgs/by-name/df/dftd4/cmake.patch
 delete mode 100644 pkgs/by-name/df/dftd4/fortran-module-dir.patch

diff --git a/pkgs/by-name/df/dftd4/build-paths.patch b/pkgs/by-name/df/dftd4/build-paths.patch
new file mode 100644
index 000000000000..4f29ecbd1ec5
--- /dev/null
+++ b/pkgs/by-name/df/dftd4/build-paths.patch
@@ -0,0 +1,65 @@
+diff --git a/CMakeLists.txt b/CMakeLists.txt
+index 3db5442..64fa14a 100644
+--- a/CMakeLists.txt
++++ b/CMakeLists.txt
+@@ -89,7 +89,6 @@ target_include_directories(
+   $<BUILD_INTERFACE:${CMAKE_CURRENT_SOURCE_DIR}/include>
+   $<BUILD_INTERFACE:${CMAKE_CURRENT_BINARY_DIR}/include>
+   $<INSTALL_INTERFACE:${CMAKE_INSTALL_INCLUDEDIR}>
+-  $<INSTALL_INTERFACE:${CMAKE_INSTALL_INCLUDEDIR}/${module-dir}>
+ )
+ target_include_directories(
+   "${PROJECT_NAME}-lib"
+@@ -132,7 +131,7 @@ install(
+ install(
+   DIRECTORY
+   "${CMAKE_CURRENT_BINARY_DIR}/include/"
+-  DESTINATION "${CMAKE_INSTALL_INCLUDEDIR}/${module-dir}"
++  DESTINATION "${CMAKE_INSTALL_INCLUDEDIR}/"
+ )
+ if(WITH_API)
+   enable_language("C")
+diff --git a/config/template.cmake b/config/template.cmake
+index 8b5141d..76654d1 100644
+--- a/config/template.cmake
++++ b/config/template.cmake
+@@ -5,8 +5,7 @@ set("@PROJECT_NAME@_WITH_API_V2" @WITH_API_V2@)
+ set("@PROJECT_NAME@_WITH_OpenMP" @WITH_OpenMP@)
+ set(
+   "@PROJECT_NAME@_INCLUDE_DIRS"
+-  "@CMAKE_INSTALL_PREFIX@/@CMAKE_INSTALL_INCLUDEDIR@"
+-  "@CMAKE_INSTALL_PREFIX@/@CMAKE_INSTALL_INCLUDEDIR@/@module-dir@"
++  "@CMAKE_INSTALL_FULL_INCLUDEDIR@"
+ )
+ list(APPEND CMAKE_MODULE_PATH "${CMAKE_CURRENT_LIST_DIR}")
+ 
+diff --git a/config/template.pc b/config/template.pc
+index 3d6efbb..55b899f 100644
+--- a/config/template.pc
++++ b/config/template.pc
+@@ -1,9 +1,9 @@
+ prefix=@CMAKE_INSTALL_PREFIX@
+-libdir=${prefix}/@CMAKE_INSTALL_LIBDIR@
+-includedir=${prefix}/@CMAKE_INSTALL_INCLUDEDIR@
++libdir=@CMAKE_INSTALL_FULL_LIBDIR@
++includedir=@CMAKE_INSTALL_FULL_INCLUDEDIR@
+ 
+ Name: @PROJECT_NAME@
+ Description: @PROJECT_DESCRIPTION@
+ Version: @PROJECT_VERSION@
+ Libs: -L${libdir} -l@PROJECT_NAME@
+-Cflags: -I${includedir} -I${includedir}/@module-dir@
++Cflags: -I${includedir} -I${includedir}/
+diff --git a/meson.build b/meson.build
+index 7de7d61..81b8a7d 100644
+--- a/meson.build
++++ b/meson.build
+@@ -83,7 +83,7 @@ if install
+     )
+   endif
+ 
+-  module_id = meson.project_name() / fc_id + '-' + fc.version()
++  module_id = meson.project_name()
+   meson.add_install_script(
+     find_program(files('config'/'install-mod.py')),
+     get_option('includedir') / module_id,
diff --git a/pkgs/by-name/df/dftd4/cmake.patch b/pkgs/by-name/df/dftd4/cmake.patch
deleted file mode 100644
index 00c7e907733b..000000000000
--- a/pkgs/by-name/df/dftd4/cmake.patch
+++ /dev/null
@@ -1,13 +0,0 @@
-diff --git a/config/template.pc b/config/template.pc
-index 3d6efbb..e338a42 100644
---- a/config/template.pc
-+++ b/config/template.pc
-@@ -1,6 +1,6 @@
- prefix=@CMAKE_INSTALL_PREFIX@
--libdir=${prefix}/@CMAKE_INSTALL_LIBDIR@
--includedir=${prefix}/@CMAKE_INSTALL_INCLUDEDIR@
-+libdir=@CMAKE_INSTALL_FULL_LIBDIR@
-+includedir=@CMAKE_INSTALL_FULL_INCLUDEDIR@
- 
- Name: @PROJECT_NAME@
- Description: @PROJECT_DESCRIPTION@
diff --git a/pkgs/by-name/df/dftd4/fortran-module-dir.patch b/pkgs/by-name/df/dftd4/fortran-module-dir.patch
deleted file mode 100644
index 88d33a8d0499..000000000000
--- a/pkgs/by-name/df/dftd4/fortran-module-dir.patch
+++ /dev/null
@@ -1,56 +0,0 @@
-diff --git a/CMakeLists.txt b/CMakeLists.txt
-index f222aab..262b505 100644
---- a/CMakeLists.txt
-+++ b/CMakeLists.txt
-@@ -89,7 +89,6 @@ target_include_directories(
-   $<BUILD_INTERFACE:${CMAKE_CURRENT_SOURCE_DIR}/include>
-   $<BUILD_INTERFACE:${CMAKE_CURRENT_BINARY_DIR}/include>
-   $<INSTALL_INTERFACE:${CMAKE_INSTALL_INCLUDEDIR}>
--  $<INSTALL_INTERFACE:${CMAKE_INSTALL_INCLUDEDIR}/${module-dir}>
- )
- target_include_directories(
-   "${PROJECT_NAME}-lib"
-@@ -132,7 +131,7 @@ install(
- install(
-   DIRECTORY
-   "${CMAKE_CURRENT_BINARY_DIR}/include/"
--  DESTINATION "${CMAKE_INSTALL_INCLUDEDIR}/${module-dir}"
-+  DESTINATION "${CMAKE_INSTALL_INCLUDEDIR}/"
- )
- if(WITH_API)
-   enable_language("C")
-diff --git a/config/template.cmake b/config/template.cmake
-index 8b5141d..8f94d66 100644
---- a/config/template.cmake
-+++ b/config/template.cmake
-@@ -6,7 +6,6 @@ set("@PROJECT_NAME@_WITH_OpenMP" @WITH_OpenMP@)
- set(
-   "@PROJECT_NAME@_INCLUDE_DIRS"
-   "@CMAKE_INSTALL_PREFIX@/@CMAKE_INSTALL_INCLUDEDIR@"
--  "@CMAKE_INSTALL_PREFIX@/@CMAKE_INSTALL_INCLUDEDIR@/@module-dir@"
- )
- list(APPEND CMAKE_MODULE_PATH "${CMAKE_CURRENT_LIST_DIR}")
- 
-diff --git a/config/template.pc b/config/template.pc
-index 3d6efbb..fea69e4 100644
---- a/config/template.pc
-+++ b/config/template.pc
-@@ -6,4 +6,4 @@ Name: @PROJECT_NAME@
- Description: @PROJECT_DESCRIPTION@
- Version: @PROJECT_VERSION@
- Libs: -L${libdir} -l@PROJECT_NAME@
--Cflags: -I${includedir} -I${includedir}/@module-dir@
-+Cflags: -I${includedir} -I${includedir}/
-diff --git a/meson.build b/meson.build
-index c9e9c58..ac8f0bd 100644
---- a/meson.build
-+++ b/meson.build
-@@ -83,7 +83,7 @@ if install
-     )
-   endif
- 
--  module_id = meson.project_name() / fc_id + '-' + fc.version()
-+  module_id = meson.project_name()
-   meson.add_install_script(
-     find_program(files('config'/'install-mod.py')),
-     get_option('includedir') / module_id,
diff --git a/pkgs/by-name/df/dftd4/package.nix b/pkgs/by-name/df/dftd4/package.nix
index 47bdd3495224..e5a535443865 100644
--- a/pkgs/by-name/df/dftd4/package.nix
+++ b/pkgs/by-name/df/dftd4/package.nix
@@ -3,7 +3,7 @@
   lib,
   fetchFromGitHub,
   gfortran,
-  buildType ? "meson",
+  buildType ? "cmake",
   cmake,
   meson,
   ninja,
@@ -26,21 +26,18 @@ assert (
 
 stdenv.mkDerivation (finalAttrs: {
   pname = "dftd4";
-  version = "3.7.0";
+  version = "4.2.0";
 
   src = fetchFromGitHub {
     owner = "dftd4";
     repo = "dftd4";
     rev = "v${finalAttrs.version}";
-    hash = "sha256-dixPCLH5dWkE2/7ghGEXJmX2/g1DN30dB4jX2d7fmio=";
+    hash = "sha256-uKjNOIza3/I0oREp88oFESoNqEdumo1AztIjcrVb1O8=";
   };
 
   patches = [
-    # Make sure fortran headers are installed directly in /include
-    ./fortran-module-dir.patch
-
-    # Fix wrong generation of package config include paths
-    ./cmake.patch
+    # Fix pkg-config, meson and cmake paths for include and lib dirs
+    ./build-paths.patch
   ];
 
   nativeBuildInputs = [
