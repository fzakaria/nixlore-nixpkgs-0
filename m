From: "Gaetan Lepage" <gaetan@glepage.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 12/12] python3Packages.vllm: minor cosmetic changes
Date: Tue, 08 Dec 2026 12:11:38 +0000
Message-ID: <599214.patch.59fe1598237c@nixpkgs.nixlore.dev>
In-Reply-To: <599214@nixpkgs.nixlore.dev>
References: <599214@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/599214/commits/59fe1598237c5d2643f9cd5a7ac95109cc449724
X-GitHub-Login: GaetanLepage
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/development/python-modules/vllm/default.nix | 4 ++--
 1 file changed, 2 insertions(+), 2 deletions(-)

diff --git a/pkgs/development/python-modules/vllm/default.nix b/pkgs/development/python-modules/vllm/default.nix
index 8c93ab6415b5..0d0290634bf9 100644
--- a/pkgs/development/python-modules/vllm/default.nix
+++ b/pkgs/development/python-modules/vllm/default.nix
@@ -737,8 +737,8 @@ buildPythonPackage.override { stdenv = torch.stdenv; } (finalAttrs: {
     (lib.cmakeFeature "FLASH_MLA_SRC_DIR" (lib.getDev flashmla).outPath)
     (lib.cmakeFeature "FMHA_SM100_SRC_DIR" (lib.getDev fmha-sm100).outPath)
     (lib.cmakeFeature "VLLM_FLASH_ATTN_SRC_DIR" (lib.getDev vllm-flash-attn').outPath)
-    (lib.cmakeFeature "TORCH_CUDA_ARCH_LIST" "${gpuTargetString}")
-    (lib.cmakeFeature "CUTLASS_NVCC_ARCHS_ENABLED" "${cudaPackages.flags.cmakeCudaArchitecturesString}")
+    (lib.cmakeFeature "TORCH_CUDA_ARCH_LIST" gpuTargetString)
+    (lib.cmakeFeature "CUTLASS_NVCC_ARCHS_ENABLED" cudaPackages.flags.cmakeCudaArchitecturesString)
     (lib.cmakeFeature "CUDA_TOOLKIT_ROOT_DIR" "${symlinkJoin {
       name = "cuda-merged-${cudaPackages.cudaMajorMinorVersion}";
       paths = builtins.concatMap getAllOutputs mergedCudaLibraries;
