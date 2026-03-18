From: "Gaetan Lepage" <gaetan@glepage.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/2] cudaPackages.cuda_cccl: patch to fix torch build on cuda>=13.0
Date: Wed, 18 Mar 2026 17:28:30 +0000
Message-ID: <501079.patch.9084f40a6360@nixpkgs.nixlore.dev>
In-Reply-To: <501079@nixpkgs.nixlore.dev>
References: <501079@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/501079/commits/9084f40a6360172faca084816403a8f713f2b88b
X-GitHub-Login: GaetanLepage
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Co-authored-by: Connor Baker <ConnorBaker01@gmail.com>
---
 pkgs/development/cuda-modules/packages/cuda_cccl.nix | 7 +++++++
 1 file changed, 7 insertions(+)

diff --git a/pkgs/development/cuda-modules/packages/cuda_cccl.nix b/pkgs/development/cuda-modules/packages/cuda_cccl.nix
index c4f39f875dd9..ee0839f6aa5b 100644
--- a/pkgs/development/cuda-modules/packages/cuda_cccl.nix
+++ b/pkgs/development/cuda-modules/packages/cuda_cccl.nix
@@ -23,6 +23,13 @@ buildRedist {
     rmdir -v "$PWD/include/cccl"
   '';
 
+  # NVIDIA, in their wisdom, expect CCCL to be a directory inside include.
+  # https://github.com/NVIDIA/cutlass/blob/087c84df83d254b5fb295a7a408f1a1d554085cf/CMakeLists.txt#L773
+  postInstall = lib.optionalString (cudaAtLeast "13.0") ''
+    nixLog "creating alias for ''${!outputInclude:?}/include/cccl"
+    ln -srv "''${!outputInclude:?}/include" "''${!outputInclude:?}/include/cccl"
+  '';
+
   meta = {
     description = "Building blocks that make it easier to write safe and efficient CUDA C++ code";
     longDescription = ''
