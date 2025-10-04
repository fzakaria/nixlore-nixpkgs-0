From: "qbisi" <qbisicwate@gmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 069/100] kagen: build with cgal
Date: Sat, 04 Oct 2025 14:59:02 +0000
Message-ID: <448555.patch.7ff10fc2bbd1@nixpkgs.nixlore.dev>
In-Reply-To: <448555@nixpkgs.nixlore.dev>
References: <448555@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/448555/commits/7ff10fc2bbd112d0863b809a3ed9813f106ebac6
X-GitHub-Login: dramforever
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/by-name/ka/kagen/package.nix | 26 ++++++++++++++++----------
 1 file changed, 16 insertions(+), 10 deletions(-)

diff --git a/pkgs/by-name/ka/kagen/package.nix b/pkgs/by-name/ka/kagen/package.nix
index 9f44dfb760a7..57842dfa679a 100644
--- a/pkgs/by-name/ka/kagen/package.nix
+++ b/pkgs/by-name/ka/kagen/package.nix
@@ -5,16 +5,14 @@
   cmake,
   pkg-config,
   mpi,
-  cgal_5,
-  boost,
-  gmp,
-  mpfr,
+  cgal,
   sparsehash,
   imagemagick,
   gtest,
   ctestCheckHook,
   mpiCheckPhaseHook,
   withExamples ? false,
+  testers,
 }:
 
 stdenv.mkDerivation (finalAttrs: {
@@ -36,14 +34,13 @@ stdenv.mkDerivation (finalAttrs: {
   ];
 
   buildInputs = [
+    imagemagick
+  ];
+
+  propagatedBuildInputs = [
     mpi
-    cgal_5
+    cgal
     sparsehash
-    imagemagick
-    # should be propagated by cgal
-    boost
-    gmp
-    mpfr
   ];
 
   cmakeFlags = [
@@ -73,6 +70,15 @@ stdenv.mkDerivation (finalAttrs: {
     "test_permutation.4cores"
   ];
 
+  passthru = {
+    tests = {
+      cmake-config = testers.hasCmakeConfigModules {
+        moduleNames = [ "KaGen" ];
+        package = finalAttrs.finalPackage;
+      };
+    };
+  };
+
   meta = {
     description = "Communication-free Massively Distributed Graph Generators";
     homepage = "https://github.com/KarlsruheGraphGeneration/KaGen";
