From: "Ethan Carter Edwards" <ethan@ethancedwards.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] python3Packages.cuda-cccl.gpuCheck: fix build
Date: Sat, 28 Nov 2026 22:59:36 +0000
Message-ID: <594769.patch.7588f4288c90@nixpkgs.nixlore.dev>
In-Reply-To: <594769@nixpkgs.nixlore.dev>
References: <594769@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/594769/commits/7588f4288c909232c2c5a0b868d01ea3da5c6ec6
X-GitHub-Login: ethancedwards8
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Signed-off-by: Ethan Carter Edwards <ethan@ethancedwards.com>
---
 pkgs/development/python-modules/cuda-cccl/default.nix | 4 ++++
 1 file changed, 4 insertions(+)

diff --git a/pkgs/development/python-modules/cuda-cccl/default.nix b/pkgs/development/python-modules/cuda-cccl/default.nix
index c5c00d2169d8..451aa60e53ae 100644
--- a/pkgs/development/python-modules/cuda-cccl/default.nix
+++ b/pkgs/development/python-modules/cuda-cccl/default.nix
@@ -125,6 +125,10 @@ buildPythonPackage.override { stdenv = cudaPackages.backendStdenv; } (finalAttrs
     #   ModuleNotFoundError: No module named 'numba_cuda_mlir'
     "tests/compute/test_jit_backend.py"
     "tests/compute/test_void_ptr_wrapper_validation.py"
+
+    # Looks up the version of the unpackaged `numba-cuda-mlir` at import time
+    #   importlib.metadata.PackageNotFoundError: No package metadata was found for numba-cuda-mlir
+    "tests/compute/test_transform.py"
   ];
 
   # Tests require access to a GPU
