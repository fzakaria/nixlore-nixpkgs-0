From: "Phillip Seeber" <phillip.seeber@uni-jena.de>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] wannier90: relax numerical thresholds
Date: Tue, 20 Jan 2026 10:50:54 +0000
Message-ID: <481917.patch.0243dbe3bcce@nixpkgs.nixlore.dev>
In-Reply-To: <481917@nixpkgs.nixlore.dev>
References: <481917@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/481917/commits/0243dbe3bcceacd8c945b47c1b21c7db55ca2ef2
X-GitHub-Login: sheepforce
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/by-name/wa/wannier90/package.nix | 12 +++++++++---
 1 file changed, 9 insertions(+), 3 deletions(-)

diff --git a/pkgs/by-name/wa/wannier90/package.nix b/pkgs/by-name/wa/wannier90/package.nix
index 1c1b0136802b..f27f18c1bd7c 100644
--- a/pkgs/by-name/wa/wannier90/package.nix
+++ b/pkgs/by-name/wa/wannier90/package.nix
@@ -2,6 +2,7 @@
   stdenv,
   lib,
   gfortran,
+  perl,
   blas,
   lapack,
   python3,
@@ -15,7 +16,10 @@ stdenv.mkDerivation rec {
   pname = "wannier90";
   version = "3.1.0";
 
-  nativeBuildInputs = [ gfortran ];
+  nativeBuildInputs = [
+    gfortran
+    perl
+  ];
   buildInputs = [
     blas
     lapack
@@ -37,9 +41,11 @@ stdenv.mkDerivation rec {
     })
   ];
 
-  # test cases are removed as error bounds of wannier90 are obviously to tight
+  # Increase all numerical thresholds by a factor of 5. The tests are not
+  # numerically stable enough with differen BLAS and LAPACK implementations and
+  # dynamic CPU detection.
   postPatch = ''
-    rm -r test-suite/tests/testpostw90_{fe_kpathcurv,fe_kslicecurv,si_geninterp,si_geninterp_wsdistance}
+    perl -i.bak -pe 's/(\d+\.\d+e[+-]?\d+)/sprintf("%.10e", $1 * 5)/ge' test-suite/tests/userconfig
     rm -r test-suite/tests/testw90_example26   # Fails without AVX optimizations
     patchShebangs test-suite/run_tests test-suite/testcode/bin/testcode.py
   '';
