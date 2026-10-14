From: "Connor Baker" <ConnorBaker01@gmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] cudaPackages.cuda_nvcc: link nvvm/lib64 to lib before CUDA 13
Date: Wed, 14 Oct 2026 19:47:41 +0000
Message-ID: <574119.patch.ed41ca093a76@nixpkgs.nixlore.dev>
In-Reply-To: <574119@nixpkgs.nixlore.dev>
References: <574119@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/574119/commits/ed41ca093a7649fc7bee370e51f53f89d17b1864
X-GitHub-Login: ConnorBaker
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

nvlink loads ../nvvm/lib64/libnvvm.so for device link-time
optimization, but before CUDA 13 we renamed nvvm/lib64 to lib, so
linking with -dlto failed with "nvlink fatal : elfLink linker library
load error". From CUDA 13, NVVM comes from libnvvm, which provides the
link already.

Assisted-by: Claude Code (Claude Opus 5.5)
---
 pkgs/development/cuda-modules/packages/cuda_nvcc.nix | 2 ++
 1 file changed, 2 insertions(+)

diff --git a/pkgs/development/cuda-modules/packages/cuda_nvcc.nix b/pkgs/development/cuda-modules/packages/cuda_nvcc.nix
index a29f76a9500d..8791f2b11717 100644
--- a/pkgs/development/cuda-modules/packages/cuda_nvcc.nix
+++ b/pkgs/development/cuda-modules/packages/cuda_nvcc.nix
@@ -96,6 +96,8 @@ buildRedist (finalAttrs: {
         nixLog "moving $PWD/nvvm to ''${!outputBin:?} and renaming lib64 to lib"
         moveToOutput "nvvm" "''${!outputBin:?}"
         mv --verbose --no-clobber "${newNvvmDir}/lib64" "${newNvvmDir}/lib"
+        # nvlink loads ../nvvm/lib64/libnvvm.so for device link-time optimization (-dlto).
+        ln -sv lib "${newNvvmDir}/lib64"
       ''
       # NVVM is unpacked and made top-level; we cannot make a symlink to it because build systems (like CMake)
       # may take the target and do relative path operations to it.
