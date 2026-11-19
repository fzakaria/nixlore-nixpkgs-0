From: "Connor Baker" <ConnorBaker01@gmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 5/9] cudaPackages.dali: update nvImageCodec backport comment
Date: Thu, 19 Nov 2026 18:17:10 +0000
Message-ID: <590547.patch.8b551aeb2222@nixpkgs.nixlore.dev>
In-Reply-To: <590547@nixpkgs.nixlore.dev>
References: <590547@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/590547/commits/8b551aeb22224c5eba39f1f17a1f8f0505129426
X-GitHub-Login: ConnorBaker
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Assisted-by: OpenAI Codex (GPT-6)
---
 pkgs/development/cuda-modules/packages/dali/package.nix | 5 ++---
 1 file changed, 2 insertions(+), 3 deletions(-)

diff --git a/pkgs/development/cuda-modules/packages/dali/package.nix b/pkgs/development/cuda-modules/packages/dali/package.nix
index dbeebd74d003..76aa85117aa7 100644
--- a/pkgs/development/cuda-modules/packages/dali/package.nix
+++ b/pkgs/development/cuda-modules/packages/dali/package.nix
@@ -77,9 +77,8 @@ backendStdenv.mkDerivation (finalAttrs: {
     ./nvcomp-6.patch
     ./nvcomp-6-batch-staging-copies.patch
     # Support nvImageCodec 0.10: DALI 2.4.0 requires nvImageCodec older than 0.10 and uses MAKE_SEMANTIC_VERSION, which
-    # 0.10 renamed to NVIMGCODEC_MAKE_SEMANTIC_VERSION. The first commit of https://github.com/NVIDIA/DALI/pull/6608,
-    # 39ad05eb58dde6e493d3e811dea3d6bcd68e1039, which applies to 2.4.0 as it is. The PR is open, so it is vendored with
-    # `git format-patch`.
+    # 0.10 renamed to NVIMGCODEC_MAKE_SEMANTIC_VERSION. Backport the nvImageCodec integration from
+    # https://github.com/NVIDIA/DALI/pull/6608, merged after 2.4.0.
     ./nvimgcodec-0.10.patch
     # Find the headers of the CUDA libraries DALI generates dlopen stubs from (the driver, cuFile, cuFFT, NPP and NVML)
     # with find_path, instead of expecting them in CUDAToolkit_TARGET_DIR/include, which is cuda_nvcc's.
