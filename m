From: "blenderfreaky" <blenderfreaky@mailbox.org>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/3] python3Packages.causal-conv1d: add rocm support
Date: Sun, 21 Dec 2025 21:58:29 +0000
Message-ID: <473094.patch.598bd1208144@nixpkgs.nixlore.dev>
In-Reply-To: <473094@nixpkgs.nixlore.dev>
References: <473094@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/473094/commits/598bd1208144dd10618acc773f63a4927e581878
X-GitHub-Login: kilyanni
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 .../python-modules/causal-conv1d/default.nix  | 40 +++++++++++++++----
 1 file changed, 32 insertions(+), 8 deletions(-)

diff --git a/pkgs/development/python-modules/causal-conv1d/default.nix b/pkgs/development/python-modules/causal-conv1d/default.nix
index ec6a888cc9ea..1865164a0cf9 100644
--- a/pkgs/development/python-modules/causal-conv1d/default.nix
+++ b/pkgs/development/python-modules/causal-conv1d/default.nix
@@ -9,9 +9,14 @@
   rocmPackages,
   config,
   cudaSupport ? config.cudaSupport,
+  rocmSupport ? config.rocmSupport,
+  rocmGpuTargets ? rocmPackages.clr.localGpuTargets or rocmPackages.clr.gpuTargets,
   which,
 }:
 
+assert cudaSupport -> !rocmSupport;
+assert rocmSupport -> !cudaSupport;
+
 buildPythonPackage rec {
   pname = "causal-conv1d";
   version = "1.5.2";
@@ -30,9 +35,9 @@ buildPythonPackage rec {
     torch
   ];
 
-  nativeBuildInputs = [ which ];
+  nativeBuildInputs = [ which ] ++ lib.optionals rocmSupport [ rocmPackages.clr ];
 
-  buildInputs = (
+  buildInputs =
     lib.optionals cudaSupport (
       with cudaPackages;
       [
@@ -44,26 +49,45 @@ buildPythonPackage rec {
         libcublas
       ]
     )
-  );
+    ++ lib.optionals rocmSupport (
+      with rocmPackages;
+      [
+        rocm-core
+        rocm-device-libs
+        rocm-runtime
+        rocm-comgr
+        hipblas
+        rocblas
+        hipcub
+        rocprim
+      ]
+    );
 
   dependencies = [
     torch
   ];
 
-  # pytest tests not enabled due to nvidia GPU dependency
+  # pytest tests not enabled due to GPU dependency
   pythonImportsCheck = [ "causal_conv1d" ];
 
   env = {
     CAUSAL_CONV1D_FORCE_BUILD = "TRUE";
   }
-  // lib.optionalAttrs cudaSupport { CUDA_HOME = "${lib.getDev cudaPackages.cuda_nvcc}"; };
+  // lib.optionalAttrs cudaSupport { CUDA_HOME = "${lib.getDev cudaPackages.cuda_nvcc}"; }
+  // lib.optionalAttrs rocmSupport {
+    ROCM_PATH = "${rocmPackages.clr}";
+    HIP_ARCHITECTURES = builtins.concatStringsSep "," rocmGpuTargets;
+    CPLUS_INCLUDE_PATH = lib.makeSearchPath "include" [
+      rocmPackages.hipcub
+      rocmPackages.rocprim
+    ];
+  };
 
   meta = {
     description = "Causal depthwise conv1d in CUDA with a PyTorch interface";
     homepage = "https://github.com/Dao-AILab/causal-conv1d";
     license = lib.licenses.bsd3;
-    # The package requires CUDA or ROCm, the ROCm build hasn't
-    # been completed or tested, so broken if not using cuda.
-    broken = !cudaSupport;
+    # The package requires CUDA or ROCm
+    broken = !(cudaSupport || rocmSupport);
   };
 }
