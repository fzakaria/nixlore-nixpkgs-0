From: "Connor Baker" <ConnorBaker01@gmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 3/6] cudaPackages.cuda_tileiras: describe the package, add meta.mainProgram
Date: Thu, 08 Oct 2026 23:18:03 +0000
Message-ID: <571916.patch.0df7774af1be@nixpkgs.nixlore.dev>
In-Reply-To: <571916@nixpkgs.nixlore.dev>
References: <571916@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/571916/commits/0df7774af1bec17021f4063a51e67db29eb41f64
X-GitHub-Login: stefanboca
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Co-Authored-By: Claude Opus 5.5 <noreply@anthropic.com>
---
 .../cuda-modules/packages/cuda_tileiras.nix       | 15 +++++----------
 1 file changed, 5 insertions(+), 10 deletions(-)

diff --git a/pkgs/development/cuda-modules/packages/cuda_tileiras.nix b/pkgs/development/cuda-modules/packages/cuda_tileiras.nix
index 7e909debf7a6..47256915e765 100644
--- a/pkgs/development/cuda-modules/packages/cuda_tileiras.nix
+++ b/pkgs/development/cuda-modules/packages/cuda_tileiras.nix
@@ -29,18 +29,13 @@ buildRedist (finalAttrs: {
   '';
 
   meta = {
-    description = "CUDA TileIR Assembler";
+    description = "CUDA Tile IR optimizing assembler";
     longDescription = ''
-      NVIDIA® CUDA® Tile is a tile-based GPU programming model that targets
-      portability for NVIDIA Tensor Cores. CUDA Tile unlocks peak GPU
-      performance with a programming model that simplifies the creation of
-      optimized, tile-based kernels across NVIDIA platforms.
-
-      Tile IR offers a high-level yet explicit target for code generation that
-      abstracts away generation-specific hardware details while exposing the
-      massive parallelism of the GPU for next-generation compute frameworks in
-      a stable and versioned manner.
+      `tileiras` compiles CUDA Tile IR bytecode, as produced by frontends like cuTile Python, into a cubin for the GPU
+      architecture specified with `--gpu-name`. From CUDA 13.4, the package also provides `tileirdisasm`, which
+      disassembles CUDA Tile IR bytecode into a human-readable form.
     '';
     homepage = "https://developer.nvidia.com/cuda/tile";
+    mainProgram = "tileiras";
   };
 })
