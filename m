From: "sheepforce" <phillip.seeber@googlemail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 02/12] multicharge: 0.5.0 -> 0.6.0
Date: Mon, 09 Nov 2026 15:33:54 +0000
Message-ID: <585531.patch.deac1c711019@nixpkgs.nixlore.dev>
In-Reply-To: <585531@nixpkgs.nixlore.dev>
References: <585531@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/585531/commits/deac1c711019c80eec701b0eee240cd733529d23
X-GitHub-Login: sheepforce
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Assisted-by: GLM-5.2 in Kilo-Code 7.8.8
---
 pkgs/by-name/mu/multicharge/package.nix     |  4 +-
 pkgs/by-name/mu/multicharge/pkgconfig.patch | 41 ++++++++++++++++++---
 2 files changed, 38 insertions(+), 7 deletions(-)

diff --git a/pkgs/by-name/mu/multicharge/package.nix b/pkgs/by-name/mu/multicharge/package.nix
index 8005d47dd9ea..188177e6a86e 100644
--- a/pkgs/by-name/mu/multicharge/package.nix
+++ b/pkgs/by-name/mu/multicharge/package.nix
@@ -25,7 +25,7 @@ assert (
 
 stdenv.mkDerivation (finalAttrs: {
   pname = "multicharge";
-  version = "0.5.0";
+  version = "0.6.0";
   __structuredAttrs = true;
   strictDeps = true;
 
@@ -33,7 +33,7 @@ stdenv.mkDerivation (finalAttrs: {
     owner = "grimme-lab";
     repo = "multicharge";
     tag = "v${finalAttrs.version}";
-    hash = "sha256-hswqC+fvC6tuxDpuUgowyqm72ubVikzpR4EzXtTM5cs=";
+    hash = "sha256-BNLaUZ4Ecw2ISPsfAOQkptSW5iyDzIg+c3dVTHSoEYQ=";
   };
 
   patches = [
diff --git a/pkgs/by-name/mu/multicharge/pkgconfig.patch b/pkgs/by-name/mu/multicharge/pkgconfig.patch
index 00c7e907733b..727eca297d48 100644
--- a/pkgs/by-name/mu/multicharge/pkgconfig.patch
+++ b/pkgs/by-name/mu/multicharge/pkgconfig.patch
@@ -1,13 +1,44 @@
-diff --git a/config/template.pc b/config/template.pc
-index 3d6efbb..e338a42 100644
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
+   MULTICHARGE_INCLUDEDIRS
+-  "@CMAKE_INSTALL_PREFIX@/@CMAKE_INSTALL_INCLUDEDIR@"
+-  "@CMAKE_INSTALL_PREFIX@/@CMAKE_INSTALL_INCLUDEDIR@/@module-dir@"
++  "@CMAKE_INSTALL_FULL_INCLUDEDIR@"
++  "@CMAKE_INSTALL_FULL_INCLUDEDIR@/@module-dir@"
+ )
+ find_library(
+   MULTICHARGE_LIBRARIES
+   "@PROJECT_NAME@"
+-  PATHS "@CMAKE_INSTALL_PREFIX@/@CMAKE_INSTALL_LIBDIR@"
++  PATHS "@CMAKE_INSTALL_FULL_LIBDIR@"
+   NO_DEFAULT_PATH
+ )
+
 --- a/config/template.pc
 +++ b/config/template.pc
-@@ -1,6 +1,6 @@
+@@ -1,5 +1,5 @@
  prefix=@CMAKE_INSTALL_PREFIX@
 -libdir=${prefix}/@CMAKE_INSTALL_LIBDIR@
 -includedir=${prefix}/@CMAKE_INSTALL_INCLUDEDIR@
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
+     'MULTICHARGE_WITH_OpenMP': get_option('openmp') ? 'ON' : 'OFF',
