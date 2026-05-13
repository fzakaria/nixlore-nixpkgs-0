From: "Weijia Wang" <9713184+wegank@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] macaulay2: fix darwin build
Date: Wed, 13 May 2026 14:18:15 +0000
Message-ID: <519802.patch.3f09f048f14d@nixpkgs.nixlore.dev>
In-Reply-To: <519802@nixpkgs.nixlore.dev>
References: <519802@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/519802/commits/3f09f048f14d2141b5167970a0ce95991cf9f017
X-GitHub-Login: wegank
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Co-authored-by: coolcuber <rpgeorg@clemson.edu>
---
 pkgs/by-name/ma/macaulay2/package.nix | 29 ++++++++++++++++++++++++---
 1 file changed, 26 insertions(+), 3 deletions(-)

diff --git a/pkgs/by-name/ma/macaulay2/package.nix b/pkgs/by-name/ma/macaulay2/package.nix
index 861e814322ba..d2fc7de8fc46 100644
--- a/pkgs/by-name/ma/macaulay2/package.nix
+++ b/pkgs/by-name/ma/macaulay2/package.nix
@@ -23,6 +23,7 @@
   flint,
   frobby,
   gdbm,
+  getconf,
   gfortran,
   gfan,
   givaro,
@@ -53,10 +54,11 @@
   readline,
   singular,
   texinfo,
-  time,
+  runtimeShell,
   topcom,
   which,
   xz,
+  llvmPackages,
 
   downloadDocs ? true,
 }:
@@ -87,6 +89,7 @@ stdenv.mkDerivation (finalAttrs: {
     flint
     frobby
     gdbm
+    getconf
     givaro
     glpk
     gtest
@@ -111,6 +114,9 @@ stdenv.mkDerivation (finalAttrs: {
     readline
     singular
     xz
+  ]
+  ++ lib.optionals stdenv.cc.isClang [
+    llvmPackages.openmp
   ];
 
   nativeBuildInputs = [
@@ -119,6 +125,7 @@ stdenv.mkDerivation (finalAttrs: {
     emacs-nox
     flex
     gdbm
+    getconf
     gfortran
     makeWrapper
     pkg-config
@@ -147,6 +154,13 @@ stdenv.mkDerivation (finalAttrs: {
     sed -i 's/AC_SUBST(REL,.*uname -r.*)/AC_SUBST(REL,"")/' configure.ac
     substituteInPlace Macaulay2/packages/DeterminantalRepresentations.m2 \
       --replace-fail "eps = 1e-15" "eps = 1e-14"
+  ''
+  # ForeignFunctions.m2 uses `brew --prefix` to discover potential library paths,
+  # which fails when Homebrew is not installed.
+  # We patch it to return an empty path instead, which should be harmless
+  + ''
+    substituteInPlace Macaulay2/packages/ForeignFunctions.m2 \
+      --replace-fail 'get "!brew --prefix"' 'try get "!brew --prefix" else ""'
   '';
 
   preConfigure = ''
@@ -181,8 +195,17 @@ stdenv.mkDerivation (finalAttrs: {
     "MakeDocumentation=false"
   ];
 
+  env.LDFLAGS = lib.concatStringsSep " " (
+    lib.optionals stdenv.hostPlatform.isDarwin [
+      "-lblas"
+    ]
+  );
+
   postInstall = ''
-    wrapProgram "$out/bin/M2" \
+    substituteInPlace "$out/bin/M2" \
+      --replace-fail "/bin/sh" "${runtimeShell}"
+
+    wrapProgram "$out/bin/M2-binary" \
       --prefix PATH : ${
         lib.makeBinPath [
           _4ti2
@@ -198,7 +221,7 @@ stdenv.mkDerivation (finalAttrs: {
           topcom
         ]
       } \
-      --prefix LD_LIBRARY_PATH : ${
+      --prefix ${if stdenv.hostPlatform.isDarwin then "DYLD_LIBRARY_PATH" else "LD_LIBRARY_PATH"} : ${
         lib.makeLibraryPath [
           cddlib
           flint
