From: "qbisi" <qbisicwate@gmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 2/2] hypre: enable complex support
Date: Mon, 09 Mar 2026 17:05:04 +0000
Message-ID: <498288.patch.59dcb41c13b5@nixpkgs.nixlore.dev>
In-Reply-To: <498288@nixpkgs.nixlore.dev>
References: <498288@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/498288/commits/59dcb41c13b5554dfbb6085fa48f250ebbfa5c27
X-GitHub-Login: qbisi
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/by-name/hy/hypre/package.nix | 7 +++++++
 pkgs/by-name/pe/petsc/package.nix | 4 ++++
 2 files changed, 11 insertions(+)

diff --git a/pkgs/by-name/hy/hypre/package.nix b/pkgs/by-name/hy/hypre/package.nix
index 24acd5d594f5..a196beb0c6fb 100644
--- a/pkgs/by-name/hy/hypre/package.nix
+++ b/pkgs/by-name/hy/hypre/package.nix
@@ -13,11 +13,17 @@
   mpiCheckPhaseHook,
   isILP64 ? false,
   mpiSupport ? true,
+  scalarType ? "real",
   precision ? "double",
   testers,
   hypre,
 }:
 
+assert lib.elem scalarType [
+  "real"
+  "complex"
+];
+
 assert lib.elem precision [
   "single"
   "double"
@@ -75,6 +81,7 @@ stdenv.mkDerivation (finalAttrs: {
     (lib.cmakeBool "HYPRE_ENABLE_HYPRE_LAPACK" false)
     (lib.cmakeBool "HYPRE_ENABLE_FORTRAN" true)
     (lib.cmakeBool "HYPRE_ENABLE_BIGINT" isILP64)
+    (lib.cmakeBool "HYPRE_ENABLE_COMPLEX" (scalarType == "complex"))
     (lib.cmakeBool "HYPRE_ENABLE_SINGLE" (precision == "single"))
     (lib.cmakeBool "HYPRE_ENABLE_LONG_DOUBLE" (precision == "long-double"))
     (lib.cmakeBool "HYPRE_ENABLE_OPENMP" true)
diff --git a/pkgs/by-name/pe/petsc/package.nix b/pkgs/by-name/pe/petsc/package.nix
index ea2825e06ddd..f07f4c593f2d 100644
--- a/pkgs/by-name/pe/petsc/package.nix
+++ b/pkgs/by-name/pe/petsc/package.nix
@@ -83,6 +83,7 @@ let
       fortranSupport
       pythonSupport
       precision
+      scalarType
       withPtScotch
       ;
     enableMpi = self.mpiSupport;
@@ -269,6 +270,9 @@ stdenv.mkDerivation (finalAttrs: {
       serial = petsc.override {
         mpiSupport = false;
       };
+      complex = petsc.override {
+        scalarType = "complex";
+      };
     }
     // lib.optionalAttrs stdenv.hostPlatform.isLinux {
       fullDeps = petsc.override {
