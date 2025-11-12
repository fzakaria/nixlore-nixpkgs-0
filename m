From: "Phillip Seeber" <phillip.seeber@uni-jena.de>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/2] nwchem: add scalapack support
Date: Wed, 12 Nov 2025 15:41:52 +0000
Message-ID: <460967.patch.f1119e6b6a2c@nixpkgs.nixlore.dev>
In-Reply-To: <460967@nixpkgs.nixlore.dev>
References: <460967@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/460967/commits/f1119e6b6a2cfac4f4709c43ff923728306abb02
X-GitHub-Login: sheepforce
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/applications/science/chemistry/nwchem/default.nix | 5 +++++
 1 file changed, 5 insertions(+)

diff --git a/pkgs/applications/science/chemistry/nwchem/default.nix b/pkgs/applications/science/chemistry/nwchem/default.nix
index 3c6e623561d8..b8693b05d66b 100644
--- a/pkgs/applications/science/chemistry/nwchem/default.nix
+++ b/pkgs/applications/science/chemistry/nwchem/default.nix
@@ -12,6 +12,7 @@
   mpi,
   blas,
   lapack,
+  scalapack,
   python3,
   tcsh,
   automake,
@@ -81,6 +82,7 @@ stdenv.mkDerivation rec {
     openssh
     blas
     lapack
+    scalapack
     python3
   ];
   propagatedBuildInputs = [ mpi ];
@@ -139,6 +141,9 @@ stdenv.mkDerivation rec {
     export BLASOPT="-L${blas}/lib -lblas"
     export LAPACK_LIB="-L${lapack}/lib -llapack"
     export BLAS_SIZE=${if blas.isILP64 then "8" else "4"}
+    export USE_SCALAPACK="y"
+    export SCALAPACK="-L${scalapack}/lib -lscalapack"
+    export SCALAPACK_SIZE="4"
 
     # extra TCE related options
     export MRCC_METHODS="y"
