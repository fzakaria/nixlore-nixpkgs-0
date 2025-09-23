From: "qbisi" <qbisicwate@gmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 5/7] scalapack: add tests for pkg-config
Date: Tue, 23 Sep 2025 07:18:27 +0000
Message-ID: <445431.patch.f3b0aa434920@nixpkgs.nixlore.dev>
In-Reply-To: <445431@nixpkgs.nixlore.dev>
References: <445431@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/445431/commits/f3b0aa4349205563e987d58ac86d01a3dba84843
X-GitHub-Login: qbisi
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/by-name/sc/scalapack/package.nix | 9 ++++++++-
 1 file changed, 8 insertions(+), 1 deletion(-)

diff --git a/pkgs/by-name/sc/scalapack/package.nix b/pkgs/by-name/sc/scalapack/package.nix
index 433049fff143..8b1952822fb2 100644
--- a/pkgs/by-name/sc/scalapack/package.nix
+++ b/pkgs/by-name/sc/scalapack/package.nix
@@ -8,6 +8,7 @@
   mpi,
   blas,
   lapack,
+  testers,
 }:
 
 assert blas.isILP64 == lapack.isILP64;
@@ -23,7 +24,12 @@ stdenv.mkDerivation (finalAttrs: {
     hash = "sha256-KDMW/D7ubGaD2L7eTwULJ04fAYDPAKl8xKPZGZMkeik=";
   };
 
-  passthru = { inherit (blas) isILP64; };
+  passthru = {
+    inherit (blas) isILP64;
+    tests.pkg-config = testers.hasPkgConfigModules {
+      package = finalAttrs.finalPackage;
+    };
+  };
 
   __structuredAttrs = true;
 
@@ -93,6 +99,7 @@ stdenv.mkDerivation (finalAttrs: {
     description = "Library of high-performance linear algebra routines for parallel distributed memory machines";
     license = lib.licenses.bsd3;
     platforms = lib.platforms.unix;
+    pkgConfigModules = [ "scalapack" ];
     maintainers = with lib.maintainers; [
       costrouc
       markuskowa
