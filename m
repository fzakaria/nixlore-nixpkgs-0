From: "Jonas Rembser" <jonas.rembser@cern.ch>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] root: 6.38.02 -> 6.40.00
Date: Thu, 23 Apr 2026 19:37:47 +0000
Message-ID: <512884.patch.6b5306ce4bdd@nixpkgs.nixlore.dev>
In-Reply-To: <512884@nixpkgs.nixlore.dev>
References: <512884@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/512884/commits/6b5306ce4bdd42f397290e1b1d3ec7d97570c125
X-GitHub-Login: guitargeek
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Also, don't set the `PYTHONPATH` for some command line utilities,
because they have been rewritten in C++.
---
 pkgs/by-name/ro/root/clang-root.nix |  4 ++--
 pkgs/by-name/ro/root/package.nix    | 16 +++++++++-------
 2 files changed, 11 insertions(+), 9 deletions(-)

diff --git a/pkgs/by-name/ro/root/clang-root.nix b/pkgs/by-name/ro/root/clang-root.nix
index 7e3ba20c8788..c140a0332966 100644
--- a/pkgs/by-name/ro/root/clang-root.nix
+++ b/pkgs/by-name/ro/root/clang-root.nix
@@ -12,12 +12,12 @@
 
 stdenv.mkDerivation rec {
   pname = "clang-root";
-  version = "20-20250925-01";
+  version = "20-20260408-01";
 
   src = fetchgit {
     url = "https://github.com/root-project/llvm-project";
     tag = "ROOT-llvm${version}";
-    hash = "sha256-qEoQVv/Aw9gqKSNa8ZJGqPzwXvH1yXiSOkvrUWeXI+g=";
+    hash = "sha256-EXBUI1+DWkqTH4KdVoqxPjG8WyL0P5AEemLvBJqaVrQ=";
   };
 
   nativeBuildInputs = [
diff --git a/pkgs/by-name/ro/root/package.nix b/pkgs/by-name/ro/root/package.nix
index 944b8bed060a..f2fae91697c3 100644
--- a/pkgs/by-name/ro/root/package.nix
+++ b/pkgs/by-name/ro/root/package.nix
@@ -1,7 +1,9 @@
 {
   stdenv,
   lib,
+  blas,
   callPackage,
+  curl,
   fetchFromGitHub,
   fetchurl,
   makeWrapper,
@@ -14,7 +16,6 @@
   fftw,
   ftgl,
   gl2ps,
-  glew,
   gnugrep,
   gnused,
   gsl,
@@ -54,7 +55,7 @@
 
 stdenv.mkDerivation (finalAttrs: {
   pname = "root";
-  version = "6.38.02";
+  version = "6.40.00";
 
   passthru = {
     tests = import ./tests { inherit callPackage; };
@@ -62,7 +63,7 @@ stdenv.mkDerivation (finalAttrs: {
 
   src = fetchurl {
     url = "https://root.cern.ch/download/root_v${finalAttrs.version}.source.tar.gz";
-    hash = "sha256-d9NNK8oOpyCs/UN5i8tdCaKFhAE7TQopEII8hn1L+kI=";
+    hash = "sha256-Z2+P3okmzgWQK+f0TOfUkqSiBgAi/KsOPRxE9twPveg=";
   };
 
   clad_src = fetchFromGitHub {
@@ -70,8 +71,8 @@ stdenv.mkDerivation (finalAttrs: {
     repo = "clad";
     # Make sure that this is the same tag as in the ROOT build files!
     # https://github.com/root-project/root/blob/master/interpreter/cling/tools/plugins/clad/CMakeLists.txt#L76
-    tag = "v2.0";
-    hash = "sha256-Oj7gGSvnGuYdggonPWjrwPn/06cD+ig3eefRh7xaiPs=";
+    tag = "v2.3";
+    hash = "sha256-gEJlQ2Vg9EUX1tslI4HaUnusvdSomsYHiE8mZMygEOw=";
   };
 
   # ROOT requires a patched version of clang
@@ -88,12 +89,13 @@ stdenv.mkDerivation (finalAttrs: {
   ];
   buildInputs = [
     finalAttrs.clang
+    blas
+    curl
     davix
     fftw
     ftgl
     giflib
     gl2ps
-    glew
     gsl
     libjpeg
     libpng
@@ -167,7 +169,7 @@ stdenv.mkDerivation (finalAttrs: {
   ];
 
   postInstall = ''
-    for prog in rootbrowse rootcp rooteventselector rootls rootmkdir rootmv rootprint rootrm rootslimtree; do
+    for prog in rooteventselector rootmv rootprint rootslimtree; do
       wrapProgram "$out/bin/$prog" \
         --set PYTHONPATH "$out/lib"
     done
