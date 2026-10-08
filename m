From: "Connor Baker" <ConnorBaker01@gmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 2/6] cudaPackages.cuda_tileiras: wrap tileiras to find libNVVM and ptxas
Date: Thu, 08 Oct 2026 23:18:02 +0000
Message-ID: <571916.patch.6b5b04941f48@nixpkgs.nixlore.dev>
In-Reply-To: <571916@nixpkgs.nixlore.dev>
References: <571916@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/571916/commits/6b5b04941f48c777bb0c479f592630921e884e24
X-GitHub-Login: stefanboca
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

tileiras dlopens libNVVM and execs ptxas, looking for them under
CUDA_ROOT, CUDA_HOME, or CUDA_PATH, or else relative to its own binary
as in a CUDA Toolkit installation. None of these resolve in Nixpkgs, so
compiling any non-trivial Tile IR program failed with
"failed to compile Tile IR program" (exit code 5).

Default CUDA_ROOT to cuda_nvcc, which has both bin/ptxas and
nvvm/lib64/libnvvm.so.

Co-Authored-By: Claude Opus 5.5 <noreply@anthropic.com>
---
 .../cuda-modules/packages/cuda_tileiras.nix   | 27 ++++++++++++++++---
 1 file changed, 24 insertions(+), 3 deletions(-)

diff --git a/pkgs/development/cuda-modules/packages/cuda_tileiras.nix b/pkgs/development/cuda-modules/packages/cuda_tileiras.nix
index 190b26c246ad..7e909debf7a6 100644
--- a/pkgs/development/cuda-modules/packages/cuda_tileiras.nix
+++ b/pkgs/development/cuda-modules/packages/cuda_tileiras.nix
@@ -1,5 +1,10 @@
-{ buildRedist }:
-buildRedist {
+{
+  buildRedist,
+  cuda_nvcc,
+  lib,
+  makeBinaryWrapper,
+}:
+buildRedist (finalAttrs: {
   redistName = "cuda";
   pname = "cuda_tileiras";
 
@@ -7,6 +12,22 @@ buildRedist {
     "out"
   ];
 
+  nativeBuildInputs = [
+    makeBinaryWrapper
+  ];
+
+  # tileiras expects to live in a CUDA Toolkit: it dlopens `$ROOT/nvvm/lib64/libnvvm.so` and runs `$ROOT/bin/ptxas`
+  # (falling back to PATH), where `$ROOT` is the first of CUDA_ROOT, CUDA_HOME, and CUDA_PATH which is set, or else the
+  # parent of the directory containing tileiras. cuda_nvcc provides both in that layout. We use a wrapper instead of
+  # symlinking them into our output because CUDA_HOME would take precedence over the latter, and because they would
+  # collide with cuda_nvcc's in merged trees like cudatoolkit.
+  postInstall = lib.optionalString finalAttrs.finalPackage.meta.available ''
+    nixLog "wrapping tileiras to default CUDA_ROOT to ${lib.getBin cuda_nvcc}"
+    wrapProgramBinary \
+      "''${!outputBin:?}/bin/tileiras" \
+      --set-default CUDA_ROOT "${lib.getBin cuda_nvcc}"
+  '';
+
   meta = {
     description = "CUDA TileIR Assembler";
     longDescription = ''
@@ -22,4 +43,4 @@ buildRedist {
     '';
     homepage = "https://developer.nvidia.com/cuda/tile";
   };
-}
+})
