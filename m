From: "Connor Baker" <ConnorBaker01@gmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 59/99] cudaPackages.cuda_nvcc: correct nvcc.profile patching for 13.0+
Date: Thu, 28 Aug 2025 00:24:19 +0000
Message-ID: <437723.patch.af82ffccb217@nixpkgs.nixlore.dev>
In-Reply-To: <437723@nixpkgs.nixlore.dev>
References: <437723@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/437723/commits/af82ffccb217536e62d4bc64c91b76a262f1d359
X-GitHub-Login: ConnorBaker
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Signed-off-by: Connor Baker <ConnorBaker01@gmail.com>
---
 pkgs/development/cuda-modules/packages/cuda_nvcc.nix | 11 +++++++++++
 1 file changed, 11 insertions(+)

diff --git a/pkgs/development/cuda-modules/packages/cuda_nvcc.nix b/pkgs/development/cuda-modules/packages/cuda_nvcc.nix
index 41da5b0f8c6c..993c92c778de 100644
--- a/pkgs/development/cuda-modules/packages/cuda_nvcc.nix
+++ b/pkgs/development/cuda-modules/packages/cuda_nvcc.nix
@@ -4,6 +4,7 @@
   buildRedist,
   cudaAtLeast,
   cudaOlder,
+  cuda_cccl,
   lib,
   libnvvm,
 }:
@@ -111,6 +112,16 @@ buildRedist (finalAttrs: {
             '$(_TARGET_SIZE_)' \
             ""
       ''
+      # CUDA 13.0+ introduced
+      # SYSTEM_INCLUDES +=  "-isystem" "$(TOP)/$(_TARGET_DIR_)/include/cccl" $(_SPACE_)
+      # so we need to make sure to patch the reference to cccl.
+      + lib.optionalString (cudaAtLeast "13.0") ''
+        nixLog "patching nvcc.profile to include correct path to cccl"
+        substituteInPlace "''${!outputBin:?}/bin/nvcc.profile" \
+          --replace-fail \
+            '$(TOP)/$(_TARGET_DIR_)/include/cccl' \
+            "${lib.getOutput "include" cuda_cccl}/include"
+      ''
       # Unconditional patching to switch to the correct include paths.
       # NOTE: _TARGET_DIR_ appears to be used for the target architecture, which is relevant for cross-compilation.
       + ''
