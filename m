From: "Connor Baker" <ConnorBaker01@gmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] cudaPackages.cudnn_jit: init at 9.27.0.42
Date: Wed, 14 Oct 2026 19:09:36 +0000
Message-ID: <574104.patch.cc4f759c42bf@nixpkgs.nixlore.dev>
In-Reply-To: <574104@nixpkgs.nixlore.dev>
References: <574104@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/574104/commits/cc4f759c42bff5765ce902f9d646f657f06e2c2f
X-GitHub-Login: ConnorBaker
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

cuDNN JIT is a smaller configuration of cuDNN providing only the runtime
fusion engines. It substitutes for cudnn: the libraries share sonames
and headers.

https://docs.nvidia.com/deeplearning/cudnn/latest/developer/graph-api.html#cudnn-jit

Co-Authored-By: Claude Opus 5.5 <noreply@anthropic.com>
---
 .../cuda-modules/packages/cudnn_jit.nix       | 80 +++++++++++++++++++
 1 file changed, 80 insertions(+)
 create mode 100644 pkgs/development/cuda-modules/packages/cudnn_jit.nix

diff --git a/pkgs/development/cuda-modules/packages/cudnn_jit.nix b/pkgs/development/cuda-modules/packages/cudnn_jit.nix
new file mode 100644
index 000000000000..eaf582a7d25d
--- /dev/null
+++ b/pkgs/development/cuda-modules/packages/cudnn_jit.nix
@@ -0,0 +1,80 @@
+{
+  backendStdenv,
+  buildRedist,
+  cuda_nvrtc,
+  cudnn-frontend,
+  lib,
+  runCommand,
+  zlib,
+}:
+buildRedist (finalAttrs: {
+  redistName = "cudnn";
+  pname = "cudnn_jit";
+
+  # cuDNN JIT ships only dynamic libraries.
+  outputs = [
+    "out"
+    "dev"
+    "include"
+    "lib"
+  ];
+
+  buildInputs = [ zlib ];
+
+  # From 9.27.0, libcudnn_engines_runtime_compiled links directly against the driver library, which is provided at
+  # runtime.
+  autoPatchelfIgnoreMissingDeps = lib.optionals (lib.versionAtLeast finalAttrs.version "9.27") [
+    "libcuda.so.1"
+  ];
+
+  # libcudnn_graph dlopens NVRTC to compile the runtime fusion engines.
+  appendRunpaths = [
+    "${lib.getLib cuda_nvrtc}/lib" # libnvrtc.so.%d
+  ];
+
+  platformAssertions = [
+    {
+      message =
+        "cuDNN JIT (found ${finalAttrs.version})"
+        + " supports CUDA compute capabilities 8.0 and newer (found ${builtins.toJSON backendStdenv.cudaCapabilities})";
+      assertion = lib.all (lib.flip lib.versionAtLeast "8.0") backendStdenv.cudaCapabilities;
+    }
+  ];
+
+  # Runs the cuDNN frontend samples JIT supports, excluding those relying on precompiled engines.
+  passthru.gpuCheck =
+    runCommand "${finalAttrs.finalPackage.name}-gpu-check"
+      {
+        __structuredAttrs = true;
+        strictDeps = true;
+        nativeBuildInputs = [
+          (cudnn-frontend.override {
+            cudnn = finalAttrs.finalPackage;
+            withTests = false;
+          }).samples
+        ];
+        requiredSystemFeatures = [ "cuda" ];
+        meta = {
+          inherit (finalAttrs.finalPackage.meta) badPlatforms platforms teams;
+        };
+      }
+      ''
+        samples \
+          --rng-seed=0 \
+          '[sdpa],[layernorm],[rmsnorm],[pointwise],[reduction],[matmul]' \
+          '~Complex FP32 Matmul' \
+          '~Matmul custom plan'
+        touch "$out"
+      '';
+
+  meta = {
+    description = "cuDNN configuration providing only the runtime fusion engines, as a smaller substitute for cudnn";
+    longDescription = ''
+      cuDNN JIT supports only the runtime fusion engines through the graph API. It substitutes for cudnn: the libraries
+      share sonames and headers, and cuDNN selects the JIT configuration when only the JIT libraries are present.
+    '';
+    homepage = "https://docs.nvidia.com/deeplearning/cudnn/latest/developer/graph-api.html#cudnn-jit";
+    changelog = "https://docs.nvidia.com/deeplearning/cudnn/backend/latest/release-notes.html";
+    license = lib.licenses.nvidiaCudnn;
+  };
+})
