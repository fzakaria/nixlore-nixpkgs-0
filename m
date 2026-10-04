From: "Connor Baker" <ConnorBaker01@gmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 20/35] cudaPackages.cuquantum: add runtime dependencies and assert supported capabilities
Date: Sun, 04 Oct 2026 14:24:51 +0000
Message-ID: <570160.patch.d07da4f59635@nixpkgs.nixlore.dev>
In-Reply-To: <570160@nixpkgs.nixlore.dev>
References: <570160@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/570160/commits/d07da4f5963523b24b834dc563994eab4394c3a6
X-GitHub-Login: ConnorBaker
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

cuTensorNet dlopens libcusolverMp and libnccl since 26.09.0, which also
requires cuTENSOR 2.8.0 or newer.

Assisted-by: Claude Code (Claude Opus 5.5)
---
 .../cuda-modules/packages/cuquantum.nix       | 99 +++++++++++++------
 1 file changed, 69 insertions(+), 30 deletions(-)

diff --git a/pkgs/development/cuda-modules/packages/cuquantum.nix b/pkgs/development/cuda-modules/packages/cuquantum.nix
index b9fed9c551c0..960a7d59b6e0 100644
--- a/pkgs/development/cuda-modules/packages/cuquantum.nix
+++ b/pkgs/development/cuda-modules/packages/cuquantum.nix
@@ -1,42 +1,81 @@
 {
+  backendStdenv,
   buildRedist,
   cuda_cudart,
+  lib,
   libcublas,
   libcurand,
   libcusolver,
+  libcusolvermp,
   libcutensor,
+  nccl,
 }:
-buildRedist {
-  redistName = "cuquantum";
-  pname = "cuquantum";
+buildRedist (
+  finalAttrs:
+  let
+    inherit (backendStdenv) cudaCapabilities;
+    cuquantumAtLeast = lib.versionAtLeast finalAttrs.version;
+  in
+  {
+    redistName = "cuquantum";
+    pname = "cuquantum";
 
-  outputs = [
-    "out"
-    "dev"
-    "include"
-    "lib"
-    "static"
-  ];
+    outputs = [
+      "out"
+      "dev"
+      "include"
+      "lib"
+      "static"
+    ];
 
-  buildInputs = [
-    cuda_cudart
-    libcublas
-    libcurand
-    libcusolver
-    libcutensor
-  ];
+    buildInputs = [
+      cuda_cudart
+      libcublas
+      libcurand
+      libcusolver
+      libcutensor
+    ];
 
-  autoPatchelfIgnoreMissingDeps = [
-    "libnvidia-ml.so.1"
-  ];
+    # libcutensornet dlopens libcusolverMp and libnccl for its (experimental) distributed tensor decompositions; the
+    # libcutensorMp it also dlopens is found through libcutensor's entry in the runpath.
+    # https://docs.nvidia.com/cuda/cuquantum/latest/getting-started/index.html#dependencies
+    appendRunpaths =
+      lib.optionals (cuquantumAtLeast "26.09" && libcusolvermp.meta.available) [
+        "${lib.getLib libcusolvermp}/lib" # libcusolverMp.so.%s
+      ]
+      ++ lib.optionals (cuquantumAtLeast "26.09" && nccl.meta.available) [
+        "${lib.getLib nccl}/lib" # libnccl.so.%s
+      ];
 
-  meta = {
-    description = "Set of high-performance libraries and tools for accelerating quantum computing simulations at both the circuit and device level by orders of magnitude";
-    longDescription = ''
-      NVIDIA cuQuantum SDK is a set of high-performance libraries and tools for accelerating quantum computing
-      simulations at both the circuit and device level by orders of magnitude.
-    '';
-    homepage = "https://developer.nvidia.com/cuquantum-sdk";
-    changelog = "https://docs.nvidia.com/cuda/cuquantum/latest/cuquantum-sdk-release-notes.html";
-  };
-}
+    autoPatchelfIgnoreMissingDeps = [
+      "libnvidia-ml.so.1"
+    ];
+
+    # https://docs.nvidia.com/cuda/cuquantum/latest/getting-started/index.html#dependencies
+    platformAssertions = [
+      {
+        message = "cuQuantum supports CUDA compute capabilities 7.5 and newer (found ${builtins.toJSON cudaCapabilities})";
+        assertion = lib.all (lib.flip lib.versionAtLeast "7.5") cudaCapabilities;
+      }
+    ];
+
+    brokenAssertions = [
+      {
+        message =
+          "cuQuantum releases since 26.09.0 (found ${finalAttrs.version})"
+          + " require cuTENSOR 2.8.0 or newer (found ${libcutensor.version})";
+        assertion = cuquantumAtLeast "26.09" -> lib.versionAtLeast libcutensor.version "2.8";
+      }
+    ];
+
+    meta = {
+      description = "Set of high-performance libraries and tools for accelerating quantum computing simulations at both the circuit and device level by orders of magnitude";
+      longDescription = ''
+        NVIDIA cuQuantum SDK is a set of high-performance libraries and tools for accelerating quantum computing
+        simulations at both the circuit and device level by orders of magnitude.
+      '';
+      homepage = "https://developer.nvidia.com/cuquantum-sdk";
+      changelog = "https://docs.nvidia.com/cuda/cuquantum/latest/cuquantum-sdk-release-notes.html";
+    };
+  }
+)
