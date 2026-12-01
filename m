From: =?utf-8?q?S=C3=A9bastien_Maret?= <sebastien.maret@univ-grenoble-alpes.fr>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] gildas: update to 20261201_a and remove patches
Date: Tue, 01 Dec 2026 10:58:43 +0000
Message-ID: <596058.patch.c388cdd92a07@nixpkgs.nixlore.dev>
In-Reply-To: <596058@nixpkgs.nixlore.dev>
References: <596058@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/596058/commits/c388cdd92a07727ec7071c9e6854eaa4ca2c11c9
X-GitHub-Login: smaret
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

 - Update from 20261101_a to 20261201_a.

 - Replace the clang.patch with a configure script option.

 - Replace the cpp-darwin.patch with a configure script option.

 - Generate wrappers using makeWrapper instead of wrapper.patch.
---
 pkgs/by-name/gi/gildas/clang.patch      | 77 -------------------------
 pkgs/by-name/gi/gildas/cpp-darwin.patch | 17 ------
 pkgs/by-name/gi/gildas/package.nix      | 44 +++++++-------
 pkgs/by-name/gi/gildas/wrapper.patch    | 20 -------
 4 files changed, 21 insertions(+), 137 deletions(-)
 delete mode 100644 pkgs/by-name/gi/gildas/clang.patch
 delete mode 100644 pkgs/by-name/gi/gildas/cpp-darwin.patch
 delete mode 100644 pkgs/by-name/gi/gildas/wrapper.patch

diff --git a/pkgs/by-name/gi/gildas/clang.patch b/pkgs/by-name/gi/gildas/clang.patch
deleted file mode 100644
index aee010835248..000000000000
--- a/pkgs/by-name/gi/gildas/clang.patch
+++ /dev/null
@@ -1,77 +0,0 @@
-diff --git a/admin/Makefile.def b/admin/Makefile.def
-index 932d18f102..309114e339 100644
---- a/admin/Makefile.def
-+++ b/admin/Makefile.def
-@@ -310,7 +310,7 @@ endif
- 
- # Apple CLANG flags (identical to GCC)
- ifeq ($(GAG_COMPILER_CKIND),clang)
--  GLOBAL_CFLAGS += -pipe -fPIC
-+  GLOBAL_CFLAGS += -fPIC
-   ifeq ($(RELEASE_MODE),no)
-     OPTION_CFLAGS += -Wall
-   endif
-@@ -360,7 +360,7 @@ endif
- 
- # GFORTRAN flags
- ifeq ($(GAG_COMPILER_FKIND),gfortran)
--  GLOBAL_FFLAGS += -J$(moddir) -pipe -fno-backslash -fno-range-check
-+  GLOBAL_FFLAGS += -J$(moddir) -fno-backslash -fno-range-check
-   ifeq ($(GAG_USE_SANITIZE),yes)
-     GLOBAL_FFLAGS += -fsanitize=address -fsanitize=null
-     # Can not be used with our memory(ip):
-diff --git a/admin/define-system.sh b/admin/define-system.sh
-index b6eda9fdfd..704050a9ac 100644
---- a/admin/define-system.sh
-+++ b/admin/define-system.sh
-@@ -272,34 +272,23 @@ EOF
-         	else
-         	    GAG_MACHINE=pc
-         	fi
--                if which gcc > /dev/null 2>&1; then
--                    DEFAULT_CCOMPILER=gcc
--                fi
--                if which g++ > /dev/null 2>&1; then
--                    DEFAULT_CXXCOMPILER=g++
--                elif which clang++ > /dev/null 2>&1; then
--                    DEFAULT_CXXCOMPILER=clang++
--                fi
--        	if which ifort > /dev/null 2>&1; then
--        	    DEFAULT_FCOMPILER=ifort
--        	elif which gfortran > /dev/null 2>&1; then
--        	    DEFAULT_FCOMPILER=gfortran
--        	fi
--            elif [ `uname -p` = "arm" ]; then
-+	    elif [ `uname -p` = "arm" ]; then
-                 GAG_MACHINE=arm64
--                if which gcc > /dev/null 2>&1; then
--                    DEFAULT_CCOMPILER=gcc
--                fi
--                if which clang++ > /dev/null 2>&1; then
--                    DEFAULT_CXXCOMPILER=clang++
--                elif which g++ > /dev/null 2>&1; then
--                    DEFAULT_CXXCOMPILER=g++
--                fi
--                if which ifort > /dev/null 2>&1; then
--                    DEFAULT_FCOMPILER=ifort
--                elif which gfortran > /dev/null 2>&1; then
--                    DEFAULT_FCOMPILER=gfortran
--                fi
-+	    fi
-+            if which clang > /dev/null 2>&1; then
-+                DEFAULT_CCOMPILER=clang
-+            elif which gcc > /dev/null 2>&1; then
-+                DEFAULT_CCOMPILER=gcc
-+	    fi
-+	    if which clang++ > /dev/null 2>&1; then
-+                DEFAULT_CXXCOMPILER=clang++
-+            elif which g++ > /dev/null 2>&1; then
-+                DEFAULT_CXXCOMPILER=g++
-+            fi
-+            if which ifort > /dev/null 2>&1; then
-+        	DEFAULT_FCOMPILER=ifort
-+            elif which gfortran > /dev/null 2>&1; then
-+        	DEFAULT_FCOMPILER=gfortran
-             fi ;;
-         CYGWIN*)
-             if [ `uname -m | grep -c "x86_64"` -ne 0 ]; then
diff --git a/pkgs/by-name/gi/gildas/cpp-darwin.patch b/pkgs/by-name/gi/gildas/cpp-darwin.patch
deleted file mode 100644
index 09085c29bf94..000000000000
--- a/pkgs/by-name/gi/gildas/cpp-darwin.patch
+++ /dev/null
@@ -1,17 +0,0 @@
-diff --git a/admin/Makefile.def b/admin/Makefile.def
-index 0395d9d4f0..932d18f102 100644
---- a/admin/Makefile.def
-+++ b/admin/Makefile.def
-@@ -228,7 +228,11 @@ GLOBAL_DIRTY = $(builddir) *~ TAGS ChangeLog* Makefile.bak
- # Fortran preprocessing
- 
- # Preprocessor command
--CPP = cpp
-+ifdef GAG_CPP
-+   CPP = $(GAG_CPP)
-+else
-+   CPP = cpp
-+endif
- 
- # Preprocessor generic flags
- GLOBAL_CPPFLAGS += -P -traditional -C
diff --git a/pkgs/by-name/gi/gildas/package.nix b/pkgs/by-name/gi/gildas/package.nix
index 8de2b22a277a..1431a39400c0 100644
--- a/pkgs/by-name/gi/gildas/package.nix
+++ b/pkgs/by-name/gi/gildas/package.nix
@@ -13,6 +13,7 @@
   groff,
   which,
   ncurses,
+  makeWrapper,
 }:
 
 let
@@ -25,19 +26,19 @@ let
   gtk3' = if stdenv.hostPlatform.isDarwin then gtk3-x11 else gtk3;
 in
 
-stdenv.mkDerivation rec {
-  srcVersion = "nov26a";
-  version = "20261101_a";
+stdenv.mkDerivation (finalAttrs: {
+  srcVersion = "dec26a";
+  version = "20261201_a";
   pname = "gildas";
 
   src = fetchurl {
     # For each new release, the upstream developers of Gildas move the
     # source code of the previous release to a different directory
     urls = [
-      "http://www.iram.fr/~gildas/dist/gildas-src-${srcVersion}.tar.xz"
-      "http://www.iram.fr/~gildas/dist/archive/gildas/gildas-src-${srcVersion}.tar.xz"
+      "http://www.iram.fr/~gildas/dist/gildas-src-${finalAttrs.srcVersion}.tar.xz"
+      "http://www.iram.fr/~gildas/dist/archive/gildas/gildas-src-${finalAttrs.srcVersion}.tar.xz"
     ];
-    hash = "sha256-at99AX3snUISyIhKtPMKi4hmuEpph755PYCRBk9XU6c=";
+    hash = "sha256-EyDUyD9kcGss/ze6Ks+La+xGD8iXXQ56gV7ga2NusXk=";
   };
 
   nativeBuildInputs = [
@@ -47,6 +48,7 @@ stdenv.mkDerivation rec {
     getopt
     gfortran
     which
+    makeWrapper
   ];
 
   buildInputs = [
@@ -56,26 +58,16 @@ stdenv.mkDerivation rec {
     ncurses
   ];
 
-  patches = [
-    ./wrapper.patch
-  ]
-  ++ lib.optionals stdenv.hostPlatform.isDarwin [
-    ./clang.patch
-    ./cpp-darwin.patch
-  ];
-
   env.NIX_CFLAGS_COMPILE = lib.optionalString stdenv.cc.isClang "-Wno-unused-command-line-argument";
 
   # Workaround for https://github.com/NixOS/nixpkgs/issues/304528
-  env.GAG_CPP = lib.optionalString stdenv.hostPlatform.isDarwin "${gfortran.outPath}/bin/cpp";
+  CPP = if stdenv.hostPlatform.isDarwin then "${gfortran.outPath}/bin/cpp" else "cpp";
 
   configurePhase = ''
     runHook preConfigure
 
-    substituteInPlace admin/wrapper.sh --replace '%%OUT%%' $out
-    substituteInPlace admin/wrapper.sh --replace '%%PYTHONHOME%%' ${python3Env}
     substituteInPlace utilities/main/gag-makedepend.pl --replace '/usr/bin/perl' ${perl}/bin/perl
-    source admin/gildas-env.sh -c gfortran -o openmp
+    source admin/gildas-env.sh -a "$CPP" -b "$CC" -c gfortran -d "$CXX" -o openmp
     echo "gag_doc:        $out/share/doc/" >> kernel/etc/gag.dico.lcl
 
     runHook postConfigure
@@ -85,11 +77,17 @@ stdenv.mkDerivation rec {
 
   postInstall = ''
     mkdir -p $out/bin
-    cp -a ../gildas-exe-${srcVersion}/* $out
+    cp -a ../gildas-exe-${finalAttrs.srcVersion}/* $out
     mv $out/$GAG_EXEC_SYSTEM $out/libexec
-    for i in ${userExec} ; do
-      cp admin/wrapper.sh $out/bin/$i
-      chmod 755 $out/bin/$i
+    for i in ${finalAttrs.userExec} ; do
+       makeWrapper $out/libexec/bin/$i $out/bin/$i \
+          --set GAG_ROOT_DIR $out \
+          --set GAG_PATH $out/etc \
+          --set GAG_EXEC_SYSTEM libexec \
+          --run 'export GAG_GAG="$HOME/.gag"' \
+          --set PYTHONHOME ${python3Env} \
+          --prefix PYTHONPATH : $out/libexec/python \
+          --set LD_LIBRARY_PATH $out/libexec/lib/
     done
   '';
 
@@ -116,4 +114,4 @@ stdenv.mkDerivation rec {
     platforms = lib.platforms.all;
   };
 
-}
+})
diff --git a/pkgs/by-name/gi/gildas/wrapper.patch b/pkgs/by-name/gi/gildas/wrapper.patch
deleted file mode 100644
index 3843937bf1bc..000000000000
--- a/pkgs/by-name/gi/gildas/wrapper.patch
+++ /dev/null
@@ -1,20 +0,0 @@
-diff --new-file -r -u gildas-src-feb17d.orig/admin/wrapper.sh gildas-src-feb17d/admin/wrapper.sh
---- gildas-src-feb17d.orig/admin/wrapper.sh	1970-01-01 01:00:00.000000000 +0100
-+++ gildas-src-feb17d/admin/wrapper.sh	2017-05-18 21:00:01.660778782 +0200
-@@ -0,0 +1,16 @@
-+#!/bin/sh -e
-+
-+export GAG_ROOT_DIR="%%OUT%%"
-+export GAG_PATH="${GAG_ROOT_DIR}/etc"
-+export GAG_EXEC_SYSTEM="libexec"
-+export GAG_GAG="${HOME}/.gag"
-+export PYTHONHOME="%%PYTHONHOME%%"
-+if [ -z "\$PYTHONPATH" ]; then
-+  PYTHONPATH="${GAG_ROOT_DIR}/${GAG_EXEC_SYSTEM}/python"
-+else
-+  PYTHONPATH="${GAG_ROOT_DIR}/${GAG_EXEC_SYSTEM}/python:${PYTHONPATH}"
-+fi
-+export PYTHONPATH
-+export LD_LIBRARY_PATH=${GAG_ROOT_DIR}/${GAG_EXEC_SYSTEM}/lib/
-+me=`basename $0`
-+exec ${GAG_ROOT_DIR}/${GAG_EXEC_SYSTEM}/bin/${me} ${*}
