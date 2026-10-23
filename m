From: "Connor Baker" <ConnorBaker01@gmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 2/2] python3Packages.transformer-engine: backport fixes for crashes at process exit
Date: Fri, 23 Oct 2026 17:07:25 +0000
Message-ID: <577950.patch.be39425c56eb@nixpkgs.nixlore.dev>
In-Reply-To: <577950@nixpkgs.nixlore.dev>
References: <577950@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/577950/commits/be39425c56ebf88604fcab00ec083da7e6466b12
X-GitHub-Login: ConnorBaker
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

TransformerEngine calls CUDA from two static destructors at exit, and
processes can segfault there:

- The static KernelManager, which owns the NVRTC-compiled kernels
  (LayerNorm, RMSNorm, softmax and others), unloads their modules through
  cuda_driver::call, whose symbol caches are function-local statics.
  Those are usually constructed after the KernelManager, so they're
  destroyed first.
- The fused-attention graph caches destroy cuDNN plans retained by CUDA
  graphs. That resolves CUDA symbols through cudnn-frontend's
  get_cuda_symbol(), whose map can already be destroyed (fixed in
  cudnn-frontend by the previous commit).

Apply https://github.com/NVIDIA/TransformerEngine/pull/3733, merged as
https://github.com/NVIDIA/TransformerEngine/commit/dd628d3a11b7b52908ea5b7bba7d38d739df6f55,
which never destroys cuda_driver::call's symbol caches, the KernelManager
or the graph caches. Only the library changes are taken; the other file
the commit changes is a test CMakeLists.txt. Drop the patch once a
release contains it.

Assisted-by: Claude Code (Claude Opus 5.5)
---
 .../transformer-engine/default.nix            | 36 ++++++++++++++-----
 1 file changed, 27 insertions(+), 9 deletions(-)

diff --git a/pkgs/development/python-modules/transformer-engine/default.nix b/pkgs/development/python-modules/transformer-engine/default.nix
index 8aa88ea1484c..b15fe4cbdc49 100644
--- a/pkgs/development/python-modules/transformer-engine/default.nix
+++ b/pkgs/development/python-modules/transformer-engine/default.nix
@@ -3,6 +3,7 @@
   config,
   buildPythonPackage,
   fetchFromGitHub,
+  fetchpatch,
   replaceVars,
   python,
   cudaPackages,
@@ -107,15 +108,32 @@ buildPythonPackage.override { stdenv = backendStdenv; } (finalAttrs: {
     hash = "sha256-YXo0LIq13HNVrYa19npDoLRrB2NY4IjZb3E+asblBnQ=";
   };
 
-  patches = optionals cudaSupport [
-    (replaceVars ./cuda-libs-paths.patch {
-      libcudnn_so = "${getLib cudaPackages.cudnn}/lib/libcudnn.so";
-      libnvrtc_so = "${getLib cudaPackages.cuda_nvrtc}/lib/libnvrtc.so";
-      libcurand_so = "${getLib cudaPackages.libcurand}/lib/libcurand.so";
-
-      cudart_include_dir = "${getInclude cudaPackages.cuda_cudart}/include";
-    })
-  ];
+  patches =
+    # Never destroy cuda_driver::call's symbol caches, the KernelManager (which unloads its NVRTC modules) or the
+    # fused-attention graph caches (which destroy cuDNN plans retained by CUDA graphs). Without these, processes that ran
+    # an NVRTC kernel or captured fused attention into a CUDA graph can segfault at exit.
+    # https://github.com/NVIDIA/TransformerEngine/pull/3733 (merged after 2.20.2); drop it once a release contains it.
+    [
+      (fetchpatch {
+        name = "never-destroy-exit-statics.patch";
+        url = "https://github.com/NVIDIA/TransformerEngine/commit/dd628d3a11b7b52908ea5b7bba7d38d739df6f55.patch";
+        includes = [
+          "transformer_engine/common/fused_attn/graph_cache.h"
+          "transformer_engine/common/util/cuda_driver.h"
+          "transformer_engine/common/util/rtc.cpp"
+        ];
+        hash = "sha256-96O66tXnfVMWw7L39if1ME4GTlTvSAroOyh+fRFIIC8=";
+      })
+    ]
+    ++ optionals cudaSupport [
+      (replaceVars ./cuda-libs-paths.patch {
+        libcudnn_so = "${getLib cudaPackages.cudnn}/lib/libcudnn.so";
+        libnvrtc_so = "${getLib cudaPackages.cuda_nvrtc}/lib/libnvrtc.so";
+        libcurand_so = "${getLib cudaPackages.libcurand}/lib/libcurand.so";
+
+        cudart_include_dir = "${getInclude cudaPackages.cuda_cudart}/include";
+      })
+    ];
 
   postPatch =
     # Patch build-system requirements:
