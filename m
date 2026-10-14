From: "Ilan Joselevich" <personal@ilanjoselevich.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 7/7] suitesparse: remove cuda_nvcc and compiler references
Date: Wed, 14 Oct 2026 12:35:07 +0000
Message-ID: <573995.patch.b42b5482448e@nixpkgs.nixlore.dev>
In-Reply-To: <573995@nixpkgs.nixlore.dev>
References: <573995@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/573995/commits/b42b5482448e46f2a666c3c03a4ad2369b0da7c6
X-GitHub-Login: Kranzes
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Drops cuda_nvcc and gfortran from the closure of the CUDA build (2.16GB -> 1.82GB).

Assisted-by: Claude:claude-opus-5-5
---
 pkgs/by-name/su/suitesparse/package.nix | 10 ++++++++++
 1 file changed, 10 insertions(+)

diff --git a/pkgs/by-name/su/suitesparse/package.nix b/pkgs/by-name/su/suitesparse/package.nix
index e1aa038cf786..f3319025cfda 100644
--- a/pkgs/by-name/su/suitesparse/package.nix
+++ b/pkgs/by-name/su/suitesparse/package.nix
@@ -8,6 +8,7 @@
   lapack,
   metis,
   fixDarwinDylibNames,
+  removeReferencesTo,
   gmp,
   mpfr,
   config,
@@ -49,6 +50,7 @@ effectiveStdenv.mkDerivation (finalAttrs: {
   ]
   ++ lib.optionals enableCuda [
     cudaPackages.cuda_nvcc
+    removeReferencesTo
   ];
 
   # Use compatible indexing for lapack and blas used
@@ -124,6 +126,14 @@ effectiveStdenv.mkDerivation (finalAttrs: {
       component=$(basename $(dirname "$dir"))
       find "$dir" -name '*.pdf' -exec cp {} "$docdir/" \;
     done
+  ''
+  # nvcc leaves its library and host compiler paths in the device code, see cudaPackages.nccl.
+  + lib.optionalString enableCuda ''
+    remove-references-to \
+      -t ${lib.getBin cudaPackages.cuda_nvcc} \
+      -t ${effectiveStdenv.cc.cc} \
+      -t ${gfortran.cc} \
+      "$out"/lib/*.{so.*,a}
   '';
 
   meta = {
