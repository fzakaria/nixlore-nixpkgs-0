From: "sheepforce" <phillip.seeber@googlemail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 03/12] dftd4: 4.2.0 -> 4.3.1
Date: Mon, 09 Nov 2026 15:33:55 +0000
Message-ID: <585531.patch.4385fb2748c8@nixpkgs.nixlore.dev>
In-Reply-To: <585531@nixpkgs.nixlore.dev>
References: <585531@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/585531/commits/4385fb2748c82285ed4a69e1f52e9917ef320283
X-GitHub-Login: sheepforce
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Assisted-by: GLM-5.2 in Kilo-Code 7.8.8
---
 pkgs/by-name/df/dftd4/build-paths.patch | 80 ++++++++++---------------
 pkgs/by-name/df/dftd4/package.nix       | 13 +---
 2 files changed, 32 insertions(+), 61 deletions(-)

diff --git a/pkgs/by-name/df/dftd4/build-paths.patch b/pkgs/by-name/df/dftd4/build-paths.patch
index 4f29ecbd1ec5..b7b83dbb4fed 100644
--- a/pkgs/by-name/df/dftd4/build-paths.patch
+++ b/pkgs/by-name/df/dftd4/build-paths.patch
@@ -1,65 +1,45 @@
-diff --git a/CMakeLists.txt b/CMakeLists.txt
-index 3db5442..64fa14a 100644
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
-index 8b5141d..76654d1 100644
---- a/config/template.cmake
-+++ b/config/template.cmake
-@@ -5,8 +5,7 @@ set("@PROJECT_NAME@_WITH_API_V2" @WITH_API_V2@)
- set("@PROJECT_NAME@_WITH_OpenMP" @WITH_OpenMP@)
+Fix pkg-config, meson and cmake paths for include and lib dirs.
+
+When CMAKE_INSTALL_INCLUDEDIR is an absolute path (as in nixpkgs multi-output
+builds), the templates concatenate it with CMAKE_INSTALL_PREFIX, producing
+double absolute paths. Use the full path variables instead.
+
+--- a/config/template-targets.cmake
++++ b/config/template-targets.cmake
+@@ -3,11 +3,11 @@
  set(
-   "@PROJECT_NAME@_INCLUDE_DIRS"
+   DFTD4_INCLUDEDIRS
 -  "@CMAKE_INSTALL_PREFIX@/@CMAKE_INSTALL_INCLUDEDIR@"
 -  "@CMAKE_INSTALL_PREFIX@/@CMAKE_INSTALL_INCLUDEDIR@/@module-dir@"
 +  "@CMAKE_INSTALL_FULL_INCLUDEDIR@"
++  "@CMAKE_INSTALL_FULL_INCLUDEDIR@/@module-dir@"
+ )
+ find_library(
+   DFTD4_LIBRARIES
+   "@PROJECT_NAME@"
+-  PATHS "@CMAKE_INSTALL_PREFIX@/@CMAKE_INSTALL_LIBDIR@"
++  PATHS "@CMAKE_INSTALL_FULL_LIBDIR@"
+   NO_DEFAULT_PATH
  )
- list(APPEND CMAKE_MODULE_PATH "${CMAKE_CURRENT_LIST_DIR}")
- 
-diff --git a/config/template.pc b/config/template.pc
-index 3d6efbb..55b899f 100644
+
 --- a/config/template.pc
 +++ b/config/template.pc
-@@ -1,9 +1,9 @@
+@@ -1,5 +1,5 @@
  prefix=@CMAKE_INSTALL_PREFIX@
 -libdir=${prefix}/@CMAKE_INSTALL_LIBDIR@
 -includedir=${prefix}/@CMAKE_INSTALL_INCLUDEDIR@
 +libdir=@CMAKE_INSTALL_FULL_LIBDIR@
 +includedir=@CMAKE_INSTALL_FULL_INCLUDEDIR@
- 
+ fmoddir=@pkgconfig_fmoddir@
+
  Name: @PROJECT_NAME@
- Description: @PROJECT_DESCRIPTION@
- Version: @PROJECT_VERSION@
- Libs: -L${libdir} -l@PROJECT_NAME@
--Cflags: -I${includedir} -I${includedir}/@module-dir@
-+Cflags: -I${includedir} -I${includedir}/
-diff --git a/meson.build b/meson.build
-index 7de7d61..81b8a7d 100644
+
 --- a/meson.build
 +++ b/meson.build
-@@ -83,7 +83,7 @@ if install
-     )
-   endif
- 
--  module_id = meson.project_name() / fc_id + '-' + fc.version()
-+  module_id = meson.project_name()
-   meson.add_install_script(
-     find_program(files('config'/'install-mod.py')),
-     get_option('includedir') / module_id,
+@@ -86,4 +86,6 @@
+     'CMAKE_INSTALL_PREFIX': get_option('prefix'),
+     'CMAKE_INSTALL_INCLUDEDIR': get_option('includedir'),
+     'CMAKE_INSTALL_LIBDIR': get_option('libdir'),
++    'CMAKE_INSTALL_FULL_INCLUDEDIR': get_option('includedir').startswith('/') ? get_option('includedir') : get_option('prefix') / get_option('includedir'),
++    'CMAKE_INSTALL_FULL_LIBDIR': get_option('libdir').startswith('/') ? get_option('libdir') : get_option('prefix') / get_option('libdir'),
+     'DFTD4_WITH_API': get_option('api') ? 'ON' : 'OFF',
diff --git a/pkgs/by-name/df/dftd4/package.nix b/pkgs/by-name/df/dftd4/package.nix
index 2d4b847f16c3..58a4b1aff941 100644
--- a/pkgs/by-name/df/dftd4/package.nix
+++ b/pkgs/by-name/df/dftd4/package.nix
@@ -2,7 +2,6 @@
   stdenv,
   lib,
   fetchFromGitHub,
-  fetchpatch,
   gfortran,
   buildType ? "meson",
   cmake,
@@ -27,7 +26,7 @@ assert (
 
 stdenv.mkDerivation (finalAttrs: {
   pname = "dftd4";
-  version = "4.2.0";
+  version = "4.3.1";
   __structuredAttrs = true;
   strictDeps = true;
 
@@ -35,20 +34,12 @@ stdenv.mkDerivation (finalAttrs: {
     owner = "dftd4";
     repo = "dftd4";
     tag = "v${finalAttrs.version}";
-    hash = "sha256-uKjNOIza3/I0oREp88oFESoNqEdumo1AztIjcrVb1O8=";
+    hash = "sha256-hItJfHB3ZDFlqixrhT9Ut54I0xC3BoWeor5mVzZhLK8=";
   };
 
   patches = [
     # Fix pkg-config, meson and cmake paths for include and lib dirs
     ./build-paths.patch
-
-    # This was not declared as part of the public API, which led to linking
-    # failures with gfortran 16.
-    (fetchpatch {
-      name = "add-get_numerical_hessian_api-to-public-api.patch";
-      url = "https://github.com/dftd4/dftd4/commit/f84dc4033d9ce036e74e709b9cf42c72249f4f52.patch";
-      hash = "sha256-mdKWIKz8A92lI0sMl5rXwhzKd2UDej0yPYiKllH1Asc=";
-    })
   ];
 
   nativeBuildInputs = [
