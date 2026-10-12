From: "Gaetan Lepage" <gaetan@glepage.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] python3Packages.cuda-cccl: fix build
Date: Mon, 12 Oct 2026 15:52:58 +0000
Message-ID: <573256.patch.c7bb279df0e3@nixpkgs.nixlore.dev>
In-Reply-To: <573256@nixpkgs.nixlore.dev>
References: <573256@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/573256/commits/c7bb279df0e35cbced642d8c95b7cd20b5ca4fa4
X-GitHub-Login: GaetanLepage
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 .../python-modules/cuda-cccl/default.nix      | 21 +++++++++++++++++--
 1 file changed, 19 insertions(+), 2 deletions(-)

diff --git a/pkgs/development/python-modules/cuda-cccl/default.nix b/pkgs/development/python-modules/cuda-cccl/default.nix
index fc6d067b7a45..b7432b844347 100644
--- a/pkgs/development/python-modules/cuda-cccl/default.nix
+++ b/pkgs/development/python-modules/cuda-cccl/default.nix
@@ -3,6 +3,7 @@
   config,
   buildPythonPackage,
   fetchFromGitHub,
+  fetchpatch,
   cudaPackages,
   replaceVars,
 
@@ -42,6 +43,10 @@ buildPythonPackage.override { stdenv = cudaPackages.backendStdenv; } (finalAttrs
   };
 
   sourceRoot = "${finalAttrs.src.name}/python/cuda_cccl";
+  # Some patches touch files outside of sourceRoot
+  postUnpack = ''
+    chmod -R u+w -- "$sourceRoot/../.."
+  '';
 
   patches = [
     (replaceVars ./patch-nvidia-libs-paths.patch {
@@ -52,9 +57,21 @@ buildPythonPackage.override { stdenv = cudaPackages.backendStdenv; } (finalAttrs
 
     # Disable all tests requiring unpackaged `numba-cuda-mlir` through `cuda.compute`
     ./skip-missing-jit-backend.patch
+
+    # Fix build with CUDA >= 13.4
+    # https://github.com/NVIDIA/cccl/pull/11823
+    (fetchpatch {
+      name = "c-parallel-allow-cuda-13_4.patch";
+      url = "https://github.com/NVIDIA/cccl/commit/1504f9d7a6a8b15679c36df2f1ee11a413fdedc8.patch";
+      hash = "sha256-OPwoxwshkw+h4pD60/eCxUi8O1WM2WhNSchxkGdagU4=";
+    })
+  ];
+  # Apply patches from the repository root (parent of sourceRoot)
+  patchFlags = [
+    "-p1"
+    "-d"
+    "../.."
   ];
-  # Apply patch relative to python/cuda_cccl
-  patchFlags = [ "-p3" ];
 
   postPatch = ''
     substituteInPlace cuda/cccl/headers/include_paths.py \
