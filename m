From: "Phillip Seeber" <phillip.seeber@uni-jena.de>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/2] nwchem: fix mpi mixing and remove mpich
Date: Tue, 28 Jul 2026 08:45:36 +0000
Message-ID: <546593.patch.44811ea40722@nixpkgs.nixlore.dev>
In-Reply-To: <546593@nixpkgs.nixlore.dev>
References: <546593@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/546593/commits/44811ea4072290310466e5d1ef39bc65b44f8a9b
X-GitHub-Login: sheepforce
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/by-name/nw/nwchem/package.nix | 3 +--
 1 file changed, 1 insertion(+), 2 deletions(-)

diff --git a/pkgs/by-name/nw/nwchem/package.nix b/pkgs/by-name/nw/nwchem/package.nix
index a11d651b3d7a..63fe32ec7c7a 100644
--- a/pkgs/by-name/nw/nwchem/package.nix
+++ b/pkgs/by-name/nw/nwchem/package.nix
@@ -20,7 +20,6 @@
   autoconf,
   libtool,
   makeWrapper,
-  mpich,
 }:
 
 assert blas-ilp64.isILP64 == lapack-ilp64.isILP64;
@@ -76,9 +75,9 @@ stdenv.mkDerivation (finalAttrs: {
     makeWrapper
     gfortran
     which
-    mpich
     python3
     openssh
+    mpi
   ];
   buildInputs = [
     tcsh
