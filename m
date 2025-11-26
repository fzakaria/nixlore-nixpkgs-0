From: "qbisi" <qbisicwate@gmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 2/4] superlu_dist: 9.1.0 -> 9.2.0
Date: Wed, 26 Nov 2025 09:02:56 +0000
Message-ID: <465189.patch.0d564253f23c@nixpkgs.nixlore.dev>
In-Reply-To: <465189@nixpkgs.nixlore.dev>
References: <465189@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/465189/commits/0d564253f23ce2b9aeb6579787abfbbc4968b996
X-GitHub-Login: nixpkgs-ci
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

(cherry picked from commit cc52ebe9215b839ce79d4ad01d9f2219a8917b23)
---
 pkgs/by-name/su/superlu_dist/package.nix | 43 +++++++++++-------------
 1 file changed, 19 insertions(+), 24 deletions(-)

diff --git a/pkgs/by-name/su/superlu_dist/package.nix b/pkgs/by-name/su/superlu_dist/package.nix
index d85b9745cd46..fc83900c2f62 100644
--- a/pkgs/by-name/su/superlu_dist/package.nix
+++ b/pkgs/by-name/su/superlu_dist/package.nix
@@ -24,7 +24,7 @@ assert (!blas.isILP64) && (!lapack.isILP64);
 
 stdenv.mkDerivation (finalAttrs: {
   pname = "superlu_dist";
-  version = "9.1.0";
+  version = "9.2.0";
 
   __structuredAttrs = true;
 
@@ -34,15 +34,11 @@ stdenv.mkDerivation (finalAttrs: {
     tag = "v${finalAttrs.version}";
     # Remove non‐free files.
     postFetch = "rm $out/SRC/prec-independent/mc64ad_dist.c";
-    hash = "sha256-NMAEtTmTY189p8BlmsTugwMuxKZh+Bs1GyuwUHkLA1U=";
+    hash = "sha256-i/Gg+9oMNNRlviwXUSRkWNaLRZLPWZRtA1fGYqh2X0k=";
   };
 
   patches = [
     ./mc64ad_dist-stub.patch
-    (fetchurl {
-      url = "https://github.com/xiaoyeli/superlu_dist/commit/8ef3f7fda091529d7e7f16087864fee66c4834c9.patch";
-      hash = "sha256-kCSqojYKpk75m+FwhS0hXHSybm+GZzOYikePcf2U3Fw=";
-    })
   ];
 
   postPatch = ''
@@ -58,24 +54,21 @@ stdenv.mkDerivation (finalAttrs: {
     gfortran
   ];
 
-  buildInputs =
-    lib.optionals (enableOpenMP && stdenv.cc.isClang) [
-      # cmake can not find mpi if openmp is placed after mpi
-      llvmPackages.openmp
-    ]
-    ++ [
-      mpi
-      lapack
-    ]
-    ++ lib.optionals withParmetis [
-      metis
-      parmetis
-    ]
-    ++ lib.optionals stdenv.cc.isClang [
-      gfortran.cc.lib
-    ];
-
-  propagatedBuildInputs = [ blas ];
+  buildInputs = [
+    mpi
+    blas
+    lapack
+  ]
+  ++ lib.optionals withParmetis [
+    metis
+    parmetis
+  ]
+  ++ lib.optionals stdenv.cc.isClang [
+    gfortran.cc.lib
+  ]
+  ++ lib.optionals (enableOpenMP && stdenv.cc.isClang) [
+    llvmPackages.openmp
+  ];
 
   cmakeFlags = [
     (lib.cmakeBool "enable_examples" withExamples)
@@ -95,6 +88,8 @@ stdenv.mkDerivation (finalAttrs: {
 
   doCheck = true;
 
+  __darwinAllowLocalNetworking = true;
+
   nativeCheckInputs = [ mpiCheckPhaseHook ];
 
   meta = {
