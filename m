From: "sheepforce" <phillip.seeber@googlemail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 01/12] mctc-lib: 0.5.1 -> 0.7.0
Date: Mon, 09 Nov 2026 15:33:53 +0000
Message-ID: <585531.patch.09455a063bd0@nixpkgs.nixlore.dev>
In-Reply-To: <585531@nixpkgs.nixlore.dev>
References: <585531@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/585531/commits/09455a063bd0ba2837fd36a7ceb57ebcbf49e261
X-GitHub-Login: sheepforce
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Assisted-by: GLM-5.2 in Kilo-Code 7.8.8
---
 pkgs/by-name/mc/mctc-lib/cmake.patch | 59 +++++++++++++++++-----------
 pkgs/by-name/mc/mctc-lib/meson.patch | 37 -----------------
 pkgs/by-name/mc/mctc-lib/package.nix |  8 +---
 3 files changed, 39 insertions(+), 65 deletions(-)
 delete mode 100644 pkgs/by-name/mc/mctc-lib/meson.patch

diff --git a/pkgs/by-name/mc/mctc-lib/cmake.patch b/pkgs/by-name/mc/mctc-lib/cmake.patch
index e4bd894f2369..cc6aa4563773 100644
--- a/pkgs/by-name/mc/mctc-lib/cmake.patch
+++ b/pkgs/by-name/mc/mctc-lib/cmake.patch
@@ -1,29 +1,44 @@
-diff --git a/config/template.cmake b/config/template.cmake
-index 2b3abcbb..59fcd728 100644
---- a/config/template.cmake
-+++ b/config/template.cmake
-@@ -8,9 +8,7 @@ if(NOT TARGET "@PROJECT_NAME@::@PROJECT_NAME@")
- 
-   include(CMakeFindDependencyMacro)
- 
--  if(NOT TARGET "OpenMP::OpenMP_Fortran" AND "@PROJECT_NAME@_WITH_OpenMP")
--    find_dependency("OpenMP")
--  endif()
-+  find_dependency("OpenMP")
- 
-   if(NOT TARGET "toml-f::toml-f" AND "@PROJECT_NAME@_WITH_JSON")
-     find_dependency("toml-f")
-diff --git a/config/template.pc b/config/template.pc
-index 84c3498c..2da50191 100644
+Fix wrong generation of package config include paths.
+
+When CMAKE_INSTALL_INCLUDEDIR is an absolute path (as in nixpkgs multi-output
+builds), the templates concatenate it with CMAKE_INSTALL_PREFIX, producing
+double absolute paths. Use the full path variables instead.
+
+--- a/config/template-targets.cmake
++++ b/config/template-targets.cmake
+@@ -3,11 +3,11 @@
+ set(
+   MCTCLIB_INCLUDEDIRS
+-  "@CMAKE_INSTALL_PREFIX@/@CMAKE_INSTALL_INCLUDEDIR@"
+-  "@CMAKE_INSTALL_PREFIX@/@CMAKE_INSTALL_INCLUDEDIR@/@module-dir@"
++  "@CMAKE_INSTALL_FULL_INCLUDEDIR@"
++  "@CMAKE_INSTALL_FULL_INCLUDEDIR@/@module-dir@"
+ )
+ find_library(
+   MCTCLIB_LIBRARIES
+   "@PROJECT_NAME@"
+-  PATHS "@CMAKE_INSTALL_PREFIX@/@CMAKE_INSTALL_LIBDIR@"
++  PATHS "@CMAKE_INSTALL_FULL_LIBDIR@"
+   NO_DEFAULT_PATH
+ )
+
 --- a/config/template.pc
 +++ b/config/template.pc
-@@ -1,6 +1,6 @@
--prefix=@CMAKE_INSTALL_PREFIX@
+@@ -1,5 +1,5 @@
+ prefix=@CMAKE_INSTALL_PREFIX@
 -libdir=${prefix}/@CMAKE_INSTALL_LIBDIR@
 -includedir=${prefix}/@CMAKE_INSTALL_INCLUDEDIR@
-+prefix=@CMAKE_INSTALL_PREFIX@
 +libdir=@CMAKE_INSTALL_FULL_LIBDIR@
 +includedir=@CMAKE_INSTALL_FULL_INCLUDEDIR@
- 
+
  Name: @PROJECT_NAME@
- Description: @PROJECT_DESCRIPTION@
+
+--- a/meson.build
++++ b/meson.build
+@@ -94,4 +94,6 @@
+     'CMAKE_INSTALL_PREFIX': get_option('prefix'),
+     'CMAKE_INSTALL_INCLUDEDIR': get_option('includedir'),
+     'CMAKE_INSTALL_LIBDIR': get_option('libdir'),
++    'CMAKE_INSTALL_FULL_INCLUDEDIR': get_option('includedir').startswith('/') ? get_option('includedir') : get_option('prefix') / get_option('includedir'),
++    'CMAKE_INSTALL_FULL_LIBDIR': get_option('libdir').startswith('/') ? get_option('libdir') : get_option('prefix') / get_option('libdir'),
+     'MCTCLIB_WITH_OpenMP': get_option('openmp') ? 'ON' : 'OFF',
diff --git a/pkgs/by-name/mc/mctc-lib/meson.patch b/pkgs/by-name/mc/mctc-lib/meson.patch
deleted file mode 100644
index d6b38d9c2fe8..000000000000
--- a/pkgs/by-name/mc/mctc-lib/meson.patch
+++ /dev/null
@@ -1,37 +0,0 @@
-diff --git a/config/meson.build b/config/meson.build
-index f54857ee..aaafdb03 100644
---- a/config/meson.build
-+++ b/config/meson.build
-@@ -56,9 +56,12 @@ jonquil_dep = dependency(
-   'jonquil',
-   required: get_option('json'),
-   fallback: ['jonquil','jonquil_dep'],
--  default_options: [
--    'default_library=static',
--  ],
--  static: get_option('default_library') != 'dynamic',
- )
- lib_deps += jonquil_dep
-+
-+tomlf_dep = dependency(
-+  'toml-f',
-+  required: get_option('json'),
-+  fallback: ['toml-f','toml-f_dep'],
-+)
-+lib_deps += tomlf_dep
-diff --git a/meson.build b/meson.build
-index 16797c47..6e5290d9 100644
---- a/meson.build
-+++ b/meson.build
-@@ -25,11 +25,6 @@ project(
- )
- install = not (meson.is_subproject() and get_option('default_library') == 'static')
- 
--# Check for specific unsupported meson versions
--if meson.version().version_compare('==1.8.0')
--  error('Meson version 1.8.0 has a known issue — please use any other version ≥ 0.55.0')
--endif
--
- # General configuration information
- lib_deps = []
- subdir('config')
diff --git a/pkgs/by-name/mc/mctc-lib/package.nix b/pkgs/by-name/mc/mctc-lib/package.nix
index 0363ab2988cf..49a8a753192f 100644
--- a/pkgs/by-name/mc/mctc-lib/package.nix
+++ b/pkgs/by-name/mc/mctc-lib/package.nix
@@ -22,20 +22,16 @@ assert (
 
 stdenv.mkDerivation (finalAttrs: {
   pname = "mctc-lib";
-  version = "0.5.1";
+  version = "0.7.0";
 
   src = fetchFromGitHub {
     owner = "grimme-lab";
     repo = "mctc-lib";
     rev = "v${finalAttrs.version}";
-    hash = "sha256-rlwUNeuLzgSWZXDKCFS/H82+oH23tEzhhILqC/ZV6PI=";
+    hash = "sha256-LSqsg5P28ZKZhCvK9bJrzZF7kSivxmKoZEz0jR8VRLY=";
   };
 
   patches = [
-    # Allow dynamically linked jonquil as dependency. That then additionally
-    # requires linking in toml-f
-    ./meson.patch
-
     # Fix wrong generation of package config include paths
     ./cmake.patch
   ];
