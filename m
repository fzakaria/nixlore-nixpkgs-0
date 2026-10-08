From: "Connor Baker" <ConnorBaker01@gmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 5/6] python3Packages.cuda-tile: fix gpuCheck
Date: Thu, 08 Oct 2026 23:18:05 +0000
Message-ID: <571916.patch.513ce3392fbf@nixpkgs.nixlore.dev>
In-Reply-To: <571916@nixpkgs.nixlore.dev>
References: <571916@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/571916/commits/513ce3392fbfd3811f9e985e96e81738f438abcf
X-GitHub-Login: stefanboca
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Add upstream's test dependencies, give cuTile a writable HOME for its kernel
cache with writableTmpDirAsHomeHook, and run the benchmarks once as tests
without timing them.

Co-Authored-By: Claude Opus 5.5 <noreply@anthropic.com>
---
 .../python-modules/cuda-tile/default.nix         | 16 ++++++++++++++++
 1 file changed, 16 insertions(+)

diff --git a/pkgs/development/python-modules/cuda-tile/default.nix b/pkgs/development/python-modules/cuda-tile/default.nix
index 222c16d2a24e..b18749cd634a 100644
--- a/pkgs/development/python-modules/cuda-tile/default.nix
+++ b/pkgs/development/python-modules/cuda-tile/default.nix
@@ -18,8 +18,14 @@
   dlpack,
 
   # tests
+  cupy,
+  numba-cuda,
+  numpy,
+  pytest-benchmark,
+  pytest-env,
   pytestCheckHook,
   torch,
+  writableTmpDirAsHomeHook,
 
   # passthru
   cuda-tile,
@@ -107,10 +113,20 @@ buildPythonPackage.override { stdenv = cudaPackages.backendStdenv; } (finalAttrs
   pythonImportsCheck = [ "cuda.tile" ];
 
   nativeCheckInputs = [
+    cupy
+    numba-cuda
+    numpy
+    pytest-benchmark
+    pytest-env
     pytestCheckHook
     torch
+    # cuTile fails to compile kernels if it cannot create its cache directory in $HOME
+    writableTmpDirAsHomeHook
   ];
 
+  # Run the benchmarks once as tests, without timing them
+  pytestFlags = [ "--benchmark-disable" ];
+
   # Tests require access to a physical GPU
   doCheck = false;
 
