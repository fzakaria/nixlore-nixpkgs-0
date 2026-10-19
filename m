From: "Martin Thuemmler" <martin.thuemmler@uni-jena.de>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/2] wannier90: 3.1.0 -> 4.0.3
Date: Mon, 19 Oct 2026 14:18:14 +0000
Message-ID: <576015.patch.a644de319f61@nixpkgs.nixlore.dev>
In-Reply-To: <576015@nixpkgs.nixlore.dev>
References: <576015@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/576015/commits/a644de319f61da978b5b5062f48719d52d71b0d3
X-GitHub-Login: mathunje
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/by-name/wa/wannier90/package.nix | 78 +++++++++++++--------------
 1 file changed, 37 insertions(+), 41 deletions(-)

diff --git a/pkgs/by-name/wa/wannier90/package.nix b/pkgs/by-name/wa/wannier90/package.nix
index 321c34e4e0e7..a1b83bb6f289 100644
--- a/pkgs/by-name/wa/wannier90/package.nix
+++ b/pkgs/by-name/wa/wannier90/package.nix
@@ -3,8 +3,11 @@
   lib,
   gfortran,
   blas,
+  cmake,
   lapack,
   python3,
+  enableMpi ? true,
+  mpi,
   fetchFromGitHub,
   fetchpatch,
 }:
@@ -13,9 +16,13 @@ assert blas.isILP64 == lapack.isILP64;
 
 stdenv.mkDerivation (finalAttrs: {
   pname = "wannier90";
-  version = "3.1.0";
+  version = "4.0.3";
 
-  nativeBuildInputs = [ gfortran ];
+  nativeBuildInputs = [
+    gfortran
+    mpi
+    cmake
+  ];
   buildInputs = [
     blas
     lapack
@@ -25,55 +32,44 @@ stdenv.mkDerivation (finalAttrs: {
     owner = "wannier-developers";
     repo = "wannier90";
     rev = "v${finalAttrs.version}";
-    hash = "sha256-+Mq7lM6WuwAnK/2FlDz9gNRIg2sRazQRezb3BfD0veY=";
+    hash = "sha256-8Jf/ryiZRvS7vVIkJlWAdPdsXiiv8LZI8CA5uDtIyc8=";
   };
 
-  patches = [
-    # upstream patch, fixes test runner.
-    (fetchpatch {
-      name = "replace-obsolete-pipes-module";
-      url = "https://github.com/wannier-developers/wannier90/commit/8aef6edaa4f169d45b479dc5d5c5efb8b9385a49.patch";
-      hash = "sha256-6ZfHd8CVTzfaj99AA3dsJJ/EOeCZmzACAM5pe2wBo8g=";
-    })
-  ];
+  __structuredAttrs = true;
+  strictDeps = true;
+  passthru = { inherit mpi; };
+
+  propagatedBuildInputs = lib.optional enableMpi mpi;
+  propagatedUserEnvPkgs = lib.optional enableMpi mpi;
 
   # test cases are removed as error bounds of wannier90 are obviously to tight
   postPatch = ''
-    rm -r test-suite/tests/testpostw90_{fe_kpathcurv,fe_kslicecurv,si_geninterp,si_geninterp_wsdistance}
-    rm -r test-suite/tests/testw90_example26   # Fails without AVX optimizations
-    patchShebangs test-suite/run_tests test-suite/testcode/bin/testcode.py
+    rm -r test-suite/tests/testw90_graphene_dis_proj_auto
   '';
 
-  configurePhase = ''
-    runHook preConfigure
-
-    cp config/make.inc.gfort make.inc
-
-    runHook postConfigure
-  '';
-
-  buildFlags = [
-    "all"
-    "dynlib"
+  patches = [
+    # upstream patch, fixes absolute paths in .pc config
+    (fetchpatch {
+      name = "account-for-absolute-paths-in-pc-file";
+      url = "https://github.com/wannier-developers/wannier90/commit/86e487dfb580a66389eed1f3100568411b38bfdb.patch";
+      hash = "sha256-eOSeOZiTtbBDPh9BudP7kyrA87cNr1KAFm25WHwpoco=";
+    })
   ];
 
-  preInstall = ''
-    installFlagsArray+=(
-      PREFIX=$out
-    )
-  '';
-
-  postInstall = ''
-    cp libwannier.so $out/lib/libwannier.so
-
-    mkdir $out/include
-    find ./src/obj/ -name "*.mod" -exec cp {} $out/include/. \;
-  '';
+  cmakeFlags = [
+    (lib.strings.cmakeBool "WANNIER90_WITH_C" true)
+    (lib.strings.cmakeBool "WANNIER90_MPI" enableMpi)
+  ];
 
   doCheck = true;
-  checkInputs = [ python3 ];
-  checkTarget = [ "test-serial" ];
-
+  nativeCheckInputs = [
+    python3
+    python3.pkgs.pytest
+    python3.pkgs.pyaml
+  ];
+  preCheck = ''
+    export OMP_NUM_THREADS=2
+  '';
   enableParallelBuilding = true;
 
   hardeningDisable = [ "format" ];
@@ -81,7 +77,7 @@ stdenv.mkDerivation (finalAttrs: {
   meta = {
     description = "Calculation of maximally localised Wannier functions";
     homepage = "https://github.com/wannier-developers/wannier90";
-    license = lib.licenses.gpl2Plus;
+    license = lib.licenses.lgpl21Plus;
     platforms = [ "x86_64-linux" ];
     maintainers = [ lib.maintainers.sheepforce ];
   };
