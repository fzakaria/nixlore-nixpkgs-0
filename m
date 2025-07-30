From: "Luchang Jin" <ljin.luchang@gmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] openmpi: fix cuda-aware mpi support
Date: Wed, 30 Jul 2025 16:51:56 +0000
Message-ID: <429641.patch.c6a6c141fe77@nixpkgs.nixlore.dev>
In-Reply-To: <429641@nixpkgs.nixlore.dev>
References: <429641@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/429641/commits/c6a6c141fe77531e2bf884955c994656cb6d1c63
X-GitHub-Login: jinluchang
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Add cuda-libdir configuration flags.
Apply patch from upstream. The patch fixes the int/size_t issue in CUDA.
---
 pkgs/by-name/op/openmpi/package.nix | 9 +++++++++
 1 file changed, 9 insertions(+)

diff --git a/pkgs/by-name/op/openmpi/package.nix b/pkgs/by-name/op/openmpi/package.nix
index 3e39d13d8a51..791a78b05b17 100644
--- a/pkgs/by-name/op/openmpi/package.nix
+++ b/pkgs/by-name/op/openmpi/package.nix
@@ -57,6 +57,14 @@ stdenv.mkDerivation (finalAttrs: {
       url = "https://github.com/open-mpi/ompi/commit/4d4f7212decd0d0ca719688b15dc9b3ee7553a52.patch";
       hash = "sha256-Mb8qXtAUhAQ90v0SdL24BoTASsKRq2Gu8nYqoeSc9DI=";
     })
+    # This patch can be removed with the next openmpi update (>5.0.6)
+    # See https://github.com/open-mpi/ompi/issues/12924 and https://github.com/open-mpi/ompi/pull/12934
+    # Fix the size_t/int parameter compile error in coll/cuda
+    (fetchpatch {
+      name = "fix-size-t-int-parameter";
+      url = "https://github.com/open-mpi/ompi/commit/399f69d68735839d379913a5433ea81dbdbd98bf.patch";
+      hash = "sha256-TbB73a419v5JGkiyBAwe/t+6g+pzaR15yAZhdbJIXG4=";
+    })
   ];
 
   postPatch = ''
@@ -137,6 +145,7 @@ stdenv.mkDerivation (finalAttrs: {
     # https://github.com/openucx/ucx
     # https://www.open-mpi.org/faq/?category=buildcuda
     (lib.withFeatureAs cudaSupport "cuda" (lib.getDev cudaPackages.cuda_cudart))
+    (lib.withFeatureAs cudaSupport "cuda-libdir" "${cudaPackages.cuda_cudart.stubs}/lib")
     (lib.enableFeature cudaSupport "dlopen")
     (lib.withFeatureAs fabricSupport "psm2" (lib.getDev libpsm2))
     (lib.withFeatureAs fabricSupport "ofi" (lib.getDev libfabric))
