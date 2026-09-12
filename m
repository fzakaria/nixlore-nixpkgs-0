From: "Anund" <anundm@gmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] python3Packages.comfy-kitchen: add rocm build support
Date: Sat, 12 Sep 2026 16:37:50 +0000
Message-ID: <562637.patch.4af775e9d223@nixpkgs.nixlore.dev>
In-Reply-To: <562637@nixpkgs.nixlore.dev>
References: <562637@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/562637/commits/4af775e9d2236790304e1aa5ba74ce4ad893ecab
X-GitHub-Login: anund
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 .../python-modules/comfy-kitchen/default.nix  | 50 ++++++++++++++-----
 1 file changed, 37 insertions(+), 13 deletions(-)

diff --git a/pkgs/development/python-modules/comfy-kitchen/default.nix b/pkgs/development/python-modules/comfy-kitchen/default.nix
index 79b5c4fe487c..0c8ea19e978f 100644
--- a/pkgs/development/python-modules/comfy-kitchen/default.nix
+++ b/pkgs/development/python-modules/comfy-kitchen/default.nix
@@ -4,16 +4,28 @@
   cmake,
   config,
   cudaSupport ? config.cudaSupport,
+  rocmSupport ? config.rocmSupport,
   fetchFromGitHub,
   nanobind,
   ninja,
   setuptools,
   torch,
   comfyui,
+  symlinkJoin,
+  gpuTargets ? torch.rocmPackages.clr.localGpuTargets or [ ],
 }:
 
 let
-  inherit (torch) cudaPackages;
+  inherit (torch) cudaPackages rocmPackages;
+  rocm-sdk = symlinkJoin {
+    name = "rocm-merged";
+    paths = with rocmPackages; [
+      clr
+      rocm-comgr
+      rocm-device-libs
+      rocm-runtime
+    ];
+  };
 in
 buildPythonPackage (finalAttrs: {
   pname = "comfy-kitchen";
@@ -30,13 +42,15 @@ buildPythonPackage (finalAttrs: {
     hash = "sha256-iGkW1jRUFVNAH+XzSQLjzzMDDPhPVWidUMuV8Goi9DU=";
   };
 
-  buildInputs = lib.optionals cudaSupport (
-    with cudaPackages;
-    [
-      cuda_cudart
-      libcublas
-    ]
-  );
+  buildInputs =
+    lib.optionals cudaSupport (
+      with cudaPackages;
+      [
+        cuda_cudart
+        libcublas
+      ]
+    )
+    ++ lib.optionals rocmSupport [ rocm-sdk ];
 
   build-system = [
     cmake
@@ -50,18 +64,28 @@ buildPythonPackage (finalAttrs: {
   dontUseCmakeConfigure = true;
 
   pypaBuildFlags =
-    if cudaSupport then
-      [
+    if cudaSupport || rocmSupport then
+      lib.optionals cudaSupport [
         ''--config-setting=--cuda-archs="${
           lib.concatMapStringsSep ";" cudaPackages.flags.dropDots torch.cudaCapabilities
         }"''
       ]
+      ++ lib.optionals rocmSupport [
+        "-C--global-option=--hip"
+      ]
     else
       [ "-C--global-option=--no-cuda" ];
 
-  env = lib.optionalAttrs cudaSupport {
-    CUDA_HOME = cudaPackages.cuda_nvcc;
-  };
+  env =
+    lib.optionalAttrs cudaSupport {
+      CUDA_HOME = cudaPackages.cuda_nvcc;
+    }
+    // lib.optionalAttrs rocmSupport {
+      ROCM_HOME = rocm-sdk;
+    }
+    // lib.optionalAttrs (rocmSupport && gpuTargets != [ ]) {
+      COMFY_HIP_ARCHS = (lib.concatStringsSep ";" gpuTargets);
+    };
 
   # Upstream tests exercise the CUDA/Triton kernel backends; this build
   # might use BUILD_NO_CUDA = True, so those backends would be unavailable
