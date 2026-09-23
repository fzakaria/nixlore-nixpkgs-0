From: "Anton Tetov Johansson" <anton@tetov.se>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] liblzf: provide cmake config, add bin output
Date: Wed, 23 Sep 2026 11:24:13 +0000
Message-ID: <566152.patch.8c2e42e91f27@nixpkgs.nixlore.dev>
In-Reply-To: <566152@nixpkgs.nixlore.dev>
References: <566152@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/566152/commits/8c2e42e91f270d16216a6b56c45d4e1842086dc7
X-GitHub-Login: tetov
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Adds CMakeLists.txt from Debian, and switches from autoconf to CMake-based build.

This is to provide a CMake config, expose the headers in the same way as Debian does (<liblzf/liblzf.h>) and with a symlink to not break any existing includes.

Debian CMakeLists.txt patched to provide lzf executables, which now go in the bin output.
---
 pkgs/by-name/li/liblzf/cmake.patch |  65 ++++++++++++++++++
 pkgs/by-name/li/liblzf/lib_test.c  |   2 +-
 pkgs/by-name/li/liblzf/package.nix | 102 ++++++++++++++++++-----------
 3 files changed, 129 insertions(+), 40 deletions(-)
 create mode 100644 pkgs/by-name/li/liblzf/cmake.patch

diff --git a/pkgs/by-name/li/liblzf/cmake.patch b/pkgs/by-name/li/liblzf/cmake.patch
new file mode 100644
index 000000000000..a2b27f0ab260
--- /dev/null
+++ b/pkgs/by-name/li/liblzf/cmake.patch
@@ -0,0 +1,65 @@
+diff --git a/CMakeLists.txt b/CMakeLists.txt
+index e1944f4564..f360948c1b 100644
+--- a/CMakeLists.txt
++++ b/CMakeLists.txt
+@@ -45,7 +45,7 @@
+ add_library(${PROJECT_NAME} lzf_c.c lzf_d.c lzf.h lzfP.h)
+ target_include_directories(${PROJECT_NAME} PUBLIC
+ 	$<BUILD_INTERFACE:${CMAKE_CURRENT_SOURCE_DIR}>
+-	$<INSTALL_INTERFACE:${CMAKE_INSTALL_INCLUDEDIR}/${PROJECT_NAME}>
++	$<INSTALL_INTERFACE:${CMAKE_INSTALL_INCLUDEDIR}>
+ )
+ set_target_properties(${PROJECT_NAME} PROPERTIES
+ 	VERSION ${API_VERSION}
+@@ -57,7 +57,7 @@
+ add_library(embed INTERFACE)
+ target_include_directories(embed INTERFACE
+ 	$<BUILD_INTERFACE:${CMAKE_CURRENT_SOURCE_DIR}>
+-	$<INSTALL_INTERFACE:${CMAKE_INSTALL_INCLUDEDIR}/${PROJECT_NAME}>
++	$<INSTALL_INTERFACE:${CMAKE_INSTALL_INCLUDEDIR}>
+ )
+ target_sources(embed INTERFACE
+ 	$<BUILD_INTERFACE:lzf_c.c> $<BUILD_INTERFACE:lzf_d.c>
+@@ -95,3 +95,21 @@
+ 	${CMAKE_CURRENT_BINARY_DIR}/${PROJECT_NAME}-config-version.cmake
+ 	DESTINATION ${CMAKE_INSTALL_LIBDIR}/cmake/${PROJECT_NAME}
+ )
++
++include(CheckIncludeFile)
++include(CheckFunctionExists)
++
++check_include_file(getopt.h HAVE_GETOPT_H)
++check_function_exists(getopt_long HAVE_GETOPT_LONG)
++
++configure_file(config.h.cmake.in config.h)
++
++add_executable(lzf-bin lzf.c)
++set_target_properties(lzf-bin PROPERTIES OUTPUT_NAME lzf)
++target_include_directories(lzf-bin PRIVATE "${CMAKE_CURRENT_BINARY_DIR}")
++target_link_libraries(lzf-bin PRIVATE liblzf)
++
++install(
++  TARGETS lzf-bin
++  RUNTIME DESTINATION ${CMAKE_INSTALL_BINDIR}
++)
+diff --git a/config.h.cmake.in b/config.h.cmake.in
+new file mode 100644
+index 0000000000..854a88f142
+--- /dev/null
++++ b/config.h.cmake.in
+@@ -0,0 +1,2 @@
++#cmakedefine HAVE_GETOPT_H 1
++#cmakedefine HAVE_GETOPT_LONG 1
+diff --git a/liblzf.pc.in b/liblzf.pc.in
+index 1da19e3eeb..619287c82f 100644
+--- a/liblzf.pc.in
++++ b/liblzf.pc.in
+@@ -1,6 +1,6 @@
+ prefix=@CMAKE_INSTALL_PREFIX@
+-includedir=${prefix}/@CMAKE_INSTALL_INCLUDEDIR@/@PROJECT_NAME@
+-libdir=${prefix}/@CMAKE_INSTALL_LIBDIR@
++includedir=${prefix}/@CMAKE_INSTALL_INCLUDEDIR@
++libdir=@CMAKE_INSTALL_FULL_LIBDIR@
+ 
+ Name: @PROJECT_NAME@
+ Description: A very small data compression library
diff --git a/pkgs/by-name/li/liblzf/lib_test.c b/pkgs/by-name/li/liblzf/lib_test.c
index 04655d35a1e4..7f5137146cb7 100644
--- a/pkgs/by-name/li/liblzf/lib_test.c
+++ b/pkgs/by-name/li/liblzf/lib_test.c
@@ -1,4 +1,4 @@
-#include "lzf.h"
+#include <liblzf/lzf.h>
 #include <stdio.h>
 #include <string.h>
 
diff --git a/pkgs/by-name/li/liblzf/package.nix b/pkgs/by-name/li/liblzf/package.nix
index b75d4013d2ef..46c75dbd7124 100644
--- a/pkgs/by-name/li/liblzf/package.nix
+++ b/pkgs/by-name/li/liblzf/package.nix
@@ -2,76 +2,98 @@
   lib,
   stdenv,
   fetchDebianPatch,
-  fetchpatch,
   fetchurl,
-  pkg-config,
   testers,
   validatePkgConfig,
-  autoconf,
-  automake,
-  libtool,
+
+  cmake,
+  pkg-config,
 }:
+let
+  debianRevision = toString 4;
+in
 stdenv.mkDerivation (finalAttrs: {
   pname = "liblzf";
   version = "3.6";
 
+  __structuredAttrs = true;
+  strictDeps = true;
+
   src = fetchurl {
     url = "https://dist.schmorp.de/liblzf/liblzf-${finalAttrs.version}.tar.gz";
     hash = "sha256-nF3gH3ucyuQMP2GdJqer7JmGwGw20mDBec7dBLiftGo=";
   };
 
+  outputs = [
+    "out"
+    "bin"
+    "dev"
+  ];
+
+  prePatch =
+    let
+      debianBaseUrl = "https://sources.debian.org/data/main/libl/liblzf/${finalAttrs.version}-${debianRevision}/debian";
+
+      debianCmakeLists = fetchurl {
+        url = "${debianBaseUrl}/extras/CMakeLists.txt";
+        hash = "sha256-QlgWq7xLhgvhBvtZ1e2ngMTpA/Dp6USdVgN+RfgO5x4=";
+      };
+
+      debianCmakeConfig = fetchurl {
+        url = "${debianBaseUrl}/extras/liblzf-config.cmake.in";
+        hash = "sha256-WvQ+QAFGxaPCz80ne3OA4L5cc/vUp5iMQe/2wGfoTMw=";
+      };
+
+      debianPkgConfig = fetchurl {
+        url = "${debianBaseUrl}/extras/liblzf.pc.in";
+        hash = "sha256-0KBA1duW420/DgaXQiyNlKBkQpVBH6LPucf11e4b8go=";
+      };
+    in
+    ''
+      cp --no-preserve=mode ${debianCmakeLists} CMakeLists.txt
+      cp --no-preserve=mode ${debianCmakeConfig} liblzf-config.cmake.in
+      cp --no-preserve=mode ${debianPkgConfig} liblzf.pc.in
+    '';
+
   patches = [
     (fetchDebianPatch {
       inherit (finalAttrs) pname version;
-      debianRevision = "4";
+      inherit debianRevision;
       patch = "0001-Make-sure-that-the-library-is-linked-with-C-symbols.patch";
       hash = "sha256-Rgfp/TysRcEJaogOo/Xno+G4HZzj9Loa69DL43Bp1Ok=";
     })
-    (
-      let
-        name = "liblzf-3.6-autoconf-20140314.patch";
-      in
-      fetchpatch {
-        inherit name;
-        url = "https://src.fedoraproject.org/rpms/liblzf/raw/53da654eead51a24ac81a28e1b1c531eb1afab28/f/${name}";
-        hash = "sha256-rkhI8w0HV3fGiDfHiXBzrnxqGDE/Yo5ntePrsscMiyg=";
-      }
-    )
+    ./cmake.patch
+  ];
+
+  cmakeFlags = [
+    (lib.cmakeBool "BUILD_SHARED_LIBS" true)
   ];
 
   nativeBuildInputs = [
-    autoconf
-    automake
-    libtool
+    cmake
     pkg-config
     validatePkgConfig
   ];
 
-  preConfigure = ''
-    sh ./bootstrap.sh
-  '';
-
   postInstall = ''
-    pushd $out/bin
-    ln -s lzf unlzf
-    popd
+    ln -s lzf $bin/bin/unlzf
+    ln -s liblzf/lzf.h $dev/include/lzf.h
   '';
 
-  outputs = [
-    "out"
-    "dev"
-  ];
-
   passthru.tests = {
+    cmakeConfigTest = testers.hasCmakeConfigModules {
+      package = finalAttrs.finalPackage;
+      moduleNames = [ "liblzf" ];
+    };
+
     pkgConfigTest = testers.hasPkgConfigModules {
       package = finalAttrs.finalPackage;
-      version = "${finalAttrs.version}.0";
       versionCheck = true;
     };
 
     exeTest = testers.runCommand {
       name = "${finalAttrs.pname}-exe-test";
-      buildInputs = [ finalAttrs.finalPackage ];
+      buildInputs = [ finalAttrs.finalPackage.bin ];
       script = ''
         lzf -h 2> /dev/null
 
@@ -89,8 +111,6 @@ stdenv.mkDerivation (finalAttrs: {
           exit 1
         fi
 
-        echo "Decompressed output matches test string (lzf & unlzf)"
-
         touch $out
       '';
     };
@@ -101,16 +121,20 @@ stdenv.mkDerivation (finalAttrs: {
       nativeBuildInputs = [ pkg-config ];
       buildInputs = [
         finalAttrs.finalPackage.dev
-        finalAttrs.finalPackage
       ];
-      # tests both the library and pkg-config file
       script = ''
-        $CC -g ${./lib_test.c} -o lib_test \
+        substitute ${./lib_test.c} lib_test.c \
+          --replace-fail '#include <liblzf/lzf.h>' '#include <lzf.h>'
+        $CC -g lib_test.c -o lib_test \
           $(pkg-config --cflags --libs liblzf)
 
         ./lib_test >/dev/null
 
-        echo "Built and tested file linked against liblzf using pkg-config"
+        $CC -g ${./lib_test.c} -o lib_test-namespaced \
+          $(pkg-config --cflags --libs liblzf)
+
+        ./lib_test-namespaced >/dev/null
+
         touch $out
       '';
     };
