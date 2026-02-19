From: "Simon Sobisch" <simonsobisch@web.de>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] gnucobol: package cleanup
Date: Thu, 19 Feb 2026 12:02:28 +0000
Message-ID: <492075.patch.9733d8bf252e@nixpkgs.nixlore.dev>
In-Reply-To: <492075@nixpkgs.nixlore.dev>
References: <492075@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/492075/commits/9733d8bf252e61f088d3570ef192488da8e99e4e
X-GitHub-Login: GitMensch
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

* fix license
* no rebuilt of distributed build env, less tools needed
* no ignored missing function declations for clang (we fix this via patch)
* gcc15 with gnu17 instead of gnu11
* parallel NIST tests
---
 pkgs/by-name/gn/gnucobol/package.nix | 62 ++++++++++++++--------------
 1 file changed, 30 insertions(+), 32 deletions(-)

diff --git a/pkgs/by-name/gn/gnucobol/package.nix b/pkgs/by-name/gn/gnucobol/package.nix
index a4d5cf34a611..1f010ba5de2b 100644
--- a/pkgs/by-name/gn/gnucobol/package.nix
+++ b/pkgs/by-name/gn/gnucobol/package.nix
@@ -2,9 +2,11 @@
   lib,
   stdenv,
   fetchurl,
-  autoconf,
-  automake,
-  libtool,
+  # build files (VCS checkout only)
+  # autoconf,
+  # automake,
+  # libtool,
+  # configure helper
   pkg-config,
   # libs
   cjson,
@@ -12,10 +14,10 @@
   gmp,
   libxml2,
   ncurses,
-  # docs
-  help2man,
-  texinfo,
-  texliveBasic,
+  # docs (VCS checkout only)
+  # help2man,
+  # texinfo,
+  # texliveBasic,
   # test
   perl,
 }:
@@ -35,15 +37,20 @@ stdenv.mkDerivation (finalAttrs: {
     hash = "sha256-O7SK9GztR3n6z0H9wu5g5My4bqqZ0BCzZoUxXfOcLuI=";
   };
 
+  # most are VCS checkout only
+  # nativeBuildInputs = [
+  #   pkg-config
+  #   autoconf
+  #   automake
+  #   help2man
+  #   libtool
+  #   perl
+  #   texinfo
+  #   texliveBasic
+  # ];
   nativeBuildInputs = [
     pkg-config
-    autoconf
-    automake
-    help2man
-    libtool
     perl
-    texinfo
-    texliveBasic
   ];
 
   buildInputs = [
@@ -81,9 +88,7 @@ stdenv.mkDerivation (finalAttrs: {
   '';
 
   preConfigure = ''
-    autoconf
-    aclocal
-    automake
+    # ./autogen.sh  only needed when building from VCS checkout
   ''
   + lib.optionalString stdenv.hostPlatform.isDarwin ''
     # when building with nix on darwin, configure will use GNU strip,
@@ -97,17 +102,10 @@ stdenv.mkDerivation (finalAttrs: {
   # See: https://gcc.gnu.org/gcc-15/porting_to.html
   env.CFLAGS =
     let
-      # Clang needs -Wno-error=implicit-function-declaration for xmlCleanupParser
-      clangFlags = "-Wno-error=implicit-function-declaration";
       # GCC 15+ needs additional flags for incompatible pointer type errors
-      gcc15Flags = "-Wno-error=incompatible-pointer-types -std=gnu11";
+      gcc15Flags = "-Wno-error=incompatible-pointer-types -std=gnu17";
     in
-    if stdenv.cc.isGNU && lib.versionAtLeast stdenv.cc.version "15.0.0" then
-      gcc15Flags
-    else if stdenv.cc.isClang then
-      clangFlags
-    else
-      "";
+    if stdenv.cc.isGNU && lib.versionAtLeast stdenv.cc.version "15.0.0" then gcc15Flags else "";
 
   enableParallelBuilding = true;
 
@@ -124,17 +122,17 @@ stdenv.mkDerivation (finalAttrs: {
   installCheckPhase = ''
     runHook preInstallCheck
 
-    # Run tests
+    # Run tests (parallel via autoconf testscript)
     TESTSUITEFLAGS="--jobs=$NIX_BUILD_CORES" make check
 
-    # Run NIST tests
+    # Run NIST tests (parallel via make)
     cp -v ${nistTestSuite} ./tests/cobol85/newcob.val.tar.gz
-    TESTSUITEFLAGS="--jobs=$NIX_BUILD_CORES" make test
+    make test --jobs=$NIX_BUILD_CORES
 
     # Sanity check
     message="Hello, COBOL!"
-    # XXX: Don't for a second think you can just get rid of these spaces, they
-    # are load bearing.
+    # Note: since GC 3.2 there is an auto-check for the source format,
+    # for older versions we need an explicit --free to get rid of the spaces.
     tee hello.cbl <<EOF
            IDENTIFICATION DIVISION.
            PROGRAM-ID. HELLO.
@@ -154,8 +152,8 @@ stdenv.mkDerivation (finalAttrs: {
     description = "Free/libre COBOL compiler";
     homepage = "https://gnu.org/software/gnucobol/";
     license = with lib.licenses; [
-      gpl3Only
-      lgpl3Only
+      gpl3Plus
+      lgpl3Plus
     ];
     mainProgram = "cobc";
     maintainers = with lib.maintainers; [
