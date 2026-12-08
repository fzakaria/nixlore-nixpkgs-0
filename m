From: "Gaetan Lepage" <gaetan@glepage.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 11/12] python3Packages.vllm: use a minimal CUDA home instead of cudatoolkit
Date: Tue, 08 Dec 2026 12:11:37 +0000
Message-ID: <599214.patch.07e954a00c93@nixpkgs.nixlore.dev>
In-Reply-To: <599214@nixpkgs.nixlore.dev>
References: <599214@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/599214/commits/07e954a00c93c2fbfe0cf23f281242ce7b7c84d2
X-GitHub-Login: GaetanLepage
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Assisted-by: Claude Code (claude-opus-5-5)
---
 .../python-modules/vllm/default.nix           | 34 +++++++++++++++++--
 1 file changed, 32 insertions(+), 2 deletions(-)

diff --git a/pkgs/development/python-modules/vllm/default.nix b/pkgs/development/python-modules/vllm/default.nix
index d868d6b2ad06..8c93ab6415b5 100644
--- a/pkgs/development/python-modules/vllm/default.nix
+++ b/pkgs/development/python-modules/vllm/default.nix
@@ -429,6 +429,35 @@ let
     (lib.getDev p)
   ];
 
+  # Minimal CUDA toolkit for the kernels JIT-compiled at runtime (vendored DeepGEMM, FlashInfer
+  # fallback, fmha_sm100), which look for $CUDA_HOME/bin/{nvcc,cuobjdump}, $CUDA_HOME/include and
+  # $CUDA_HOME/lib64.
+  cudaHome = symlinkJoin {
+    name = "vllm-cuda-home";
+    paths = lib.concatMap (p: map (o: p.${o}) (lib.remove "static" p.outputs)) (
+      with cudaPackages;
+      [
+        cccl # include/cuda/std/*, include/cub, include/thrust (libcu++)
+        cuda_crt # include/crt/host_config.h, required by nvcc
+        cuda_cudart # include/cuda_runtime.h, cuda_bf16.h, cuda_fp8.h, -lcudart
+        cuda_cuobjdump # bin/cuobjdump, used by DeepGEMM to check the generated SASS
+        cuda_nvcc # bin/nvcc, bin/ptxas, nvvm/
+      ]
+    );
+    # nvcc reads nvcc.profile next to its resolved binary, and the profile from cuda_nvcc only adds
+    # its own include directories. Copy both and add $CUDA_HOME/include so that the JIT compilers,
+    # which do not pass it themselves, find cuda_runtime.h and friends.
+    postBuild = ''
+      ln -s lib $out/lib64
+
+      rm $out/bin/nvcc $out/bin/nvcc.profile
+      cp ${lib.getBin cudaPackages.cuda_nvcc}/bin/nvcc $out/bin/nvcc
+      cp ${lib.getBin cudaPackages.cuda_nvcc}/bin/nvcc.profile $out/bin/nvcc.profile
+      chmod u+w $out/bin/nvcc.profile
+      echo 'INCLUDES += "-I$(TOP)/include" $(_SPACE_)' >> $out/bin/nvcc.profile
+    '';
+  };
+
 in
 
 buildPythonPackage.override { stdenv = torch.stdenv; } (finalAttrs: {
@@ -777,11 +806,11 @@ buildPythonPackage.override { stdenv = torch.stdenv; } (finalAttrs: {
     ++ lib.optionals cudaSupport [
       "--set"
       "CUDA_HOME"
-      "${cudaPackages.cudatoolkit}"
+      "${cudaHome}"
 
       "--set"
       "CUDA_PATH"
-      "${cudaPackages.cudatoolkit}"
+      "${cudaHome}"
     ]
     ++ lib.optionals rocmSupport [
       "--set"
@@ -797,6 +826,7 @@ buildPythonPackage.override { stdenv = torch.stdenv; } (finalAttrs: {
   passthru = {
     # make internal dependency available to overlays
     vllm-flash-attn = vllm-flash-attn';
+    inherit cudaHome;
     # updates the cutlass fetcher instead
     skipBulkUpdate = true;
   };
