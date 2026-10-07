From: "Phillip Seeber" <phillip.seeber@uni-jena.de>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/3] simple-dftd3: allow ILP64 math
Date: Wed, 07 Oct 2026 14:41:28 +0000
Message-ID: <571347.patch.720660563807@nixpkgs.nixlore.dev>
In-Reply-To: <571347@nixpkgs.nixlore.dev>
References: <571347@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/571347/commits/720660563807dfd81a3ac14621903c694918edbc
X-GitHub-Login: sheepforce
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 .../libraries/science/chemistry/simple-dftd3/default.nix      | 4 +++-
 1 file changed, 3 insertions(+), 1 deletion(-)

diff --git a/pkgs/development/libraries/science/chemistry/simple-dftd3/default.nix b/pkgs/development/libraries/science/chemistry/simple-dftd3/default.nix
index f319315eca2b..9ee66c772175 100644
--- a/pkgs/development/libraries/science/chemistry/simple-dftd3/default.nix
+++ b/pkgs/development/libraries/science/chemistry/simple-dftd3/default.nix
@@ -11,10 +11,11 @@
   mstore,
   toml-f,
   blas,
+  lapack,
   buildType ? "meson",
 }:
 
-assert !blas.isILP64;
+assert blas.isILP64 == lapack.isILP64;
 assert (
   builtins.elem buildType [
     "meson"
@@ -60,6 +61,7 @@ stdenv.mkDerivation rec {
     mstore
     toml-f
     blas
+    lapack
   ];
 
   outputs = [
