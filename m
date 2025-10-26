From: "qbisi" <qbisicwate@gmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] slepc: use slepcPackages scope
Date: Sun, 26 Oct 2025 04:55:48 +0000
Message-ID: <455718.patch.5fcd91e377ff@nixpkgs.nixlore.dev>
In-Reply-To: <455718@nixpkgs.nixlore.dev>
References: <455718@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/455718/commits/5fcd91e377ffb9b1c929808bd56ef7d4b8317809
X-GitHub-Login: qbisi
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/by-name/sl/slepc/package.nix | 18 ++++++++++++------
 1 file changed, 12 insertions(+), 6 deletions(-)

diff --git a/pkgs/by-name/sl/slepc/package.nix b/pkgs/by-name/sl/slepc/package.nix
index 02a989552844..abb62b84377a 100644
--- a/pkgs/by-name/sl/slepc/package.nix
+++ b/pkgs/by-name/sl/slepc/package.nix
@@ -3,16 +3,22 @@
   stdenv,
   fetchFromGitLab,
   python3Packages,
-  arpack-mpi,
+  arpack,
   petsc,
-  mpi,
   mpiCheckPhaseHook,
   pythonSupport ? false,
   withExamples ? false,
   withArpack ? stdenv.hostPlatform.isLinux,
 }:
-assert petsc.mpiSupport;
-assert pythonSupport -> petsc.pythonSupport;
+let
+  slepcPackages = petsc.petscPackages.overrideScope (
+    final: prev: {
+      inherit pythonSupport;
+      mpiSupport = true;
+      arpack = final.callPackage arpack.override { useMpi = true; };
+    }
+  );
+in
 stdenv.mkDerivation (finalAttrs: {
   pname = "slepc";
   version = "3.24.0";
@@ -50,10 +56,10 @@ stdenv.mkDerivation (finalAttrs: {
     ];
 
   buildInputs = [
-    mpi
+    slepcPackages.mpi
   ]
   ++ lib.optionals withArpack [
-    arpack-mpi
+    slepcPackages.arpack
   ];
 
   propagatedBuildInputs = [
