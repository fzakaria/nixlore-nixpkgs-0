From: "randomizedcoder" <dave.seddon.ca@gmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 58/58] rocmPackages_10.composable_kernel: init at 10.1
Date: Tue, 27 Oct 2026 04:26:46 +0000
Message-ID: <579522.patch.0fbdfd42ffe0@nixpkgs.nixlore.dev>
In-Reply-To: <579522@nixpkgs.nixlore.dev>
References: <579522@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/579522/commits/0fbdfd42ffe012ab47ed110c67e8a8e1509b3159
X-GitHub-Login: randomizedcoder
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Update the rocmPackages.composable_kernel copy from the previous commit
to ROCm 10.1 and add it to the rocmPackages_10 scope.

From "rocmPackages.composable_kernel: adapt to ROCm 10 conv targets and
clang 24":

ROCm 10 restructured CK's per-op conv instance libraries into OBJECT
libraries aggregated under a single STATIC target
device_conv_operations.

clang 24 forwards NIX_LDFLAGS to the HIP device linker, so every split
"parts" instance's device object is stamped with DT_RUNPATH=$out/lib.
That RUNPATH is baked into the --offload-compress'd .hip_fatbin (a CCOB
integrity-checked blob that cannot be scrubbed post-hoc without
corrupting the device code), and since those .o are copied into the
final CK derivation it becomes a disallowed cross-reference. The parts
only emit relocatable .o, so the self-rpath is useless here; strip
"-rpath $out/lib" from NIX_LDFLAGS (and any role-suffixed copies) in
preConfigure, keeping offload compression.

Also give fix-empty-offload-targets.diff a gfx90a fallback for an empty
offload-target list.

Revised during the split review:

Restore memory-bounded per-group parts for the convolution instances,
using ROCm 10's layout-specific OBJECT targets; the final build only
archives their objects into device_conv_operations. Parts skip targets
CMake did not generate for the configuration and fail on names the CK
source no longer defines. Drop the streamk targets, removed upstream.

Assisted-by: Claude Code (claude-opus-5-5)
---
 .../10/composable_kernel/base.nix             |   6 +-
 .../10/composable_kernel/default.nix          | 184 ++++++++++--------
 .../fix-empty-offload-targets.diff            |   9 +-
 pkgs/development/rocm-modules/10/default.nix  |   9 +
 4 files changed, 124 insertions(+), 84 deletions(-)

diff --git a/pkgs/development/rocm-modules/10/composable_kernel/base.nix b/pkgs/development/rocm-modules/10/composable_kernel/base.nix
index ef7304291ed4..b740419c1bf4 100644
--- a/pkgs/development/rocm-modules/10/composable_kernel/base.nix
+++ b/pkgs/development/rocm-modules/10/composable_kernel/base.nix
@@ -44,7 +44,7 @@ stdenv.mkDerivation (finalAttrs: {
   '';
 
   pname = "composable_kernel_base";
-  version = "7.2.4";
+  version = "10.1";
 
   outputs = [
     "out"
@@ -59,12 +59,12 @@ stdenv.mkDerivation (finalAttrs: {
   src = fetchFromGitHub {
     owner = "ROCm";
     repo = "rocm-libraries";
-    tag = "rocm-${finalAttrs.version}";
+    tag = "therock-${finalAttrs.version}";
     sparseCheckout = [
       projectRoot
       "shared"
     ];
-    hash = "sha256-Zs6wwPmys1kUlgDD4XzKKw273nH/Ur3HtuYxJjvjDs0=";
+    hash = "sha256-1ycnnO7ul/uFsIPAOWfg641nsx96LI/Txs79RAxaBDI=";
   };
   sourceRoot = "${finalAttrs.src.name}/${projectRoot}";
 
diff --git a/pkgs/development/rocm-modules/10/composable_kernel/default.nix b/pkgs/development/rocm-modules/10/composable_kernel/default.nix
index ae0707fabbd0..cbe11dfebd2a 100644
--- a/pkgs/development/rocm-modules/10/composable_kernel/default.nix
+++ b/pkgs/development/rocm-modules/10/composable_kernel/default.nix
@@ -7,6 +7,88 @@
 let
   inherit (composable_kernel_base) miOpenReqLibsOnly;
   parts = {
+    # Compile convolution OBJECT targets in groups; the final build archives them.
+    grouped_conv_bwd = {
+      targets = [
+        "device_grouped_conv1d_bwd_weight_gnwc_instance"
+        "device_grouped_conv1d_bwd_weight_nwgc_instance"
+        "device_grouped_conv2d_bwd_data_nhwgc_instance"
+        "device_grouped_conv2d_bwd_data_gnhwc_instance"
+        "device_grouped_conv2d_bwd_data_ngchw_instance"
+        "device_grouped_conv2d_bwd_weight_nhwgc_instance"
+        "device_grouped_conv2d_bwd_weight_gnhwc_instance"
+        "device_grouped_conv2d_bwd_weight_ngchw_instance"
+      ];
+    };
+    grouped_conv_fwd = {
+      targets = [
+        "device_grouped_conv1d_fwd_gnwc_instance"
+        "device_grouped_conv2d_fwd_nhwgc_instance"
+        "device_grouped_conv2d_fwd_gnhwc_instance"
+        "device_grouped_conv2d_fwd_ngchw_instance"
+        "device_grouped_conv2d_fwd_bias_bnorm_clamp_nhwgc_instance"
+        "device_grouped_conv2d_fwd_bias_clamp_nhwgc_instance"
+        "device_grouped_conv2d_fwd_clamp_nhwgc_instance"
+        "device_grouped_conv2d_fwd_dynamic_op_nhwgc_instance"
+      ];
+    };
+    grouped_conv_bwd_3d1 = {
+      targets = [
+        "device_grouped_conv3d_bwd_data_ndhwgc_instance"
+        "device_grouped_conv3d_bwd_data_gndhwc_instance"
+        "device_grouped_conv3d_bwd_data_ngcdhw_instance"
+        "device_grouped_conv3d_bwd_data_bilinear_ndhwgc_instance"
+        "device_grouped_conv3d_bwd_data_scale_ndhwgc_instance"
+      ];
+    };
+    grouped_conv_bwd_3d2 = {
+      targets = [
+        "device_grouped_conv3d_bwd_weight_ndhwgc_instance"
+        "device_grouped_conv3d_bwd_weight_gndhwc_instance"
+        "device_grouped_conv3d_bwd_weight_ngcdhw_instance"
+        "device_grouped_conv3d_bwd_weight_bilinear_ndhwgc_instance"
+        "device_grouped_conv3d_bwd_weight_scale_ndhwgc_instance"
+      ];
+    };
+    grouped_conv_fwd_3d1 = {
+      targets = [
+        "device_grouped_conv3d_fwd_ndhwgc_instance"
+        "device_grouped_conv3d_fwd_gndhwc_instance"
+        "device_grouped_conv3d_fwd_ngcdhw_instance"
+        "device_grouped_conv3d_fwd_clamp_ndhwgc_instance"
+        "device_grouped_conv3d_fwd_bias_bnorm_clamp_ndhwgc_instance"
+        "device_grouped_conv3d_fwd_bias_bnorm_clamp_nhwgc_instance"
+        "device_grouped_conv3d_fwd_bias_clamp_ndhwgc_instance"
+        "device_grouped_conv3d_fwd_bilinear_ndhwgc_instance"
+        "device_grouped_conv3d_fwd_convinvscale_ndhwgc_instance"
+        "device_grouped_conv3d_fwd_convscale_ndhwgc_instance"
+        "device_grouped_conv3d_fwd_convscale_add_ndhwgc_instance"
+      ];
+    };
+    grouped_conv_fwd_3d2 = {
+      targets = [
+        "device_grouped_conv3d_fwd_convscale_relu_ndhwgc_instance"
+        "device_grouped_conv3d_fwd_dynamic_op_ndhwgc_instance"
+        "device_grouped_conv3d_fwd_scale_ndhwgc_instance"
+        "device_grouped_conv3d_fwd_scaleadd_ab_ndhwgc_instance"
+        "device_grouped_conv3d_fwd_scaleadd_scaleadd_relu_ndhwgc_instance"
+      ];
+    };
+    grouped_conv_fwd_nd = {
+      targets = [
+        "device_grouped_convnd_bwd_weight_instance"
+      ];
+    };
+    conv_other = {
+      targets = [
+        "device_conv1d_bwd_data_instance"
+        "device_conv2d_bwd_data_instance"
+        "device_conv2d_fwd_instance"
+        "device_conv2d_fwd_bias_relu_instance"
+        "device_conv2d_fwd_bias_relu_add_instance"
+        "device_conv3d_bwd_data_instance"
+      ];
+    };
     _mha = {
       enabled = !miOpenReqLibsOnly;
       # mha takes ~3hrs on 64 cores on an EPYC milan system at ~2.5GHz
@@ -43,63 +125,6 @@ let
         "gfx950"
       ];
     };
-    grouped_conv_bwd = {
-      targets = [
-        "device_grouped_conv1d_bwd_weight_instance"
-        "device_grouped_conv2d_bwd_data_instance"
-        "device_grouped_conv2d_bwd_weight_instance"
-      ];
-    };
-    grouped_conv_fwd = {
-      targets = [
-        "device_grouped_conv1d_fwd_instance"
-        "device_grouped_conv2d_fwd_instance"
-        "device_grouped_conv2d_fwd_bias_bnorm_clamp_instance"
-        "device_grouped_conv2d_fwd_bias_clamp_instance"
-        "device_grouped_conv2d_fwd_clamp_instance"
-        "device_grouped_conv2d_fwd_dynamic_op_instance"
-      ];
-    };
-    grouped_conv_bwd_3d1 = {
-      targets = [
-        "device_grouped_conv3d_bwd_data_instance"
-        "device_grouped_conv3d_bwd_data_bilinear_instance"
-        "device_grouped_conv3d_bwd_data_scale_instance"
-      ];
-    };
-    grouped_conv_bwd_3d2 = {
-      targets = [
-        "device_grouped_conv3d_bwd_weight_instance"
-        "device_grouped_conv3d_bwd_weight_bilinear_instance"
-        "device_grouped_conv3d_bwd_weight_scale_instance"
-      ];
-    };
-    grouped_conv_fwd_3d1 = {
-      targets = [
-        "device_grouped_conv3d_fwd_instance"
-        "device_grouped_conv3d_fwd_clamp_instance"
-        "device_grouped_conv3d_fwd_bias_bnorm_clamp_instance"
-        "device_grouped_conv3d_fwd_bias_clamp_instance"
-        "device_grouped_conv3d_fwd_bilinear_instance"
-        "device_grouped_conv3d_fwd_convinvscale_instance"
-        "device_grouped_conv3d_fwd_convscale_instance"
-        "device_grouped_conv3d_fwd_convscale_add_instance"
-      ];
-    };
-    grouped_conv_fwd_3d2 = {
-      targets = [
-        "device_grouped_conv3d_fwd_convscale_relu_instance"
-        "device_grouped_conv3d_fwd_dynamic_op_instance"
-        "device_grouped_conv3d_fwd_scale_instance"
-        "device_grouped_conv3d_fwd_scaleadd_ab_instance"
-        "device_grouped_conv3d_fwd_scaleadd_scaleadd_relu_instance"
-      ];
-    };
-    grouped_conv_fwd_nd = {
-      targets = [
-        "device_grouped_convnd_bwd_weight_instance"
-      ];
-    };
     batched_gemm1 = {
       enabled = !miOpenReqLibsOnly;
       targets = [
@@ -136,7 +161,6 @@ let
       enabled = !miOpenReqLibsOnly;
       targets = [
         "device_gemm_universal_reduce_instance"
-        "device_gemm_universal_streamk_instance"
       ];
     };
     gemm_other1 = {
@@ -164,17 +188,6 @@ let
         "device_gemm_multiply_add_instance"
         "device_gemm_reduce_instance"
         "device_gemm_splitk_instance"
-        "device_gemm_streamk_instance"
-      ];
-    };
-    conv = {
-      targets = [
-        "device_conv1d_bwd_data_instance"
-        "device_conv2d_bwd_data_instance"
-        "device_conv2d_fwd_instance"
-        "device_conv2d_fwd_bias_relu_instance"
-        "device_conv2d_fwd_bias_relu_add_instance"
-        "device_conv3d_bwd_data_instance"
       ];
     };
     pool = {
@@ -187,11 +200,6 @@ let
         "device_max_pool_bwd_instance"
       ];
     };
-    other0 = {
-      targets = [
-        "device_quantization_instance"
-      ];
-    };
     other1 = {
       enabled = !miOpenReqLibsOnly;
       targets = [
@@ -243,7 +251,24 @@ let
         makeTargets = targets;
         preBuild = ''
           echo "Building ${part}"
-          makeFlagsArray+=($makeTargets)
+          # Build the targets this configuration generates; fail on names the CK
+          # source no longer defines, so they are not compiled unsplit later.
+          partTargets=()
+          for target in $makeTargets; do
+            if grep -q "^$target:" Makefile; then
+              partTargets+=("$target")
+            elif grep -rqsE "add_instance_library\($target([[:space:])]|$)" ../library/src/tensor_operation_instance; then
+              echo "CK part ${part}: $target not configured, skipping"
+            else
+              echo "CK part ${part}: $target is not defined in the CK source" >&2
+              exit 1
+            fi
+          done
+          if (( ''${#partTargets[@]} == 0 )); then
+            mkdir -p "$out"
+            exit 0
+          fi
+          makeFlagsArray+=("''${partTargets[@]}")
           substituteInPlace $(find ./ -name "Makefile" -type f) \
             --replace-fail '.NOTPARALLEL:' '.UNUSED_NOTPARALLEL:'
         '';
@@ -254,7 +279,14 @@ let
         # Nix/nixpkgs doesn't really have any infra to tell it that this build is unusually memory hungry
         # So, bodge. Otherwise you end up having to build all of ROCm with a low core limit when
         # it's only this package that has trouble.
-        preConfigure = old.preConfigure or "" + ''
+        preConfigure = (old.preConfigure or "") + ''
+          # clang 24 passes NIX_LDFLAGS' self-rpath into the compressed .hip_fatbin,
+          # where it cannot be scrubbed; the parts only emit objects.
+          for _v in NIX_LDFLAGS ''${!NIX_LDFLAGS_*}; do
+            printf -v "$_v" '%s' "$(sed "s| *-rpath $out/lib||g" <<< "''${!_v-}")"
+            export "$_v"
+          done
+
           MEM_GB_TOTAL=$(awk '/MemTotal/ { printf "%d \n", $2/1024/1024 }' /proc/meminfo)
           MEM_GB_AVAILABLE=$(awk '/MemAvailable/ { printf "%d \n", $2/1024/1024 }' /proc/meminfo)
           APPX_GB=$((MEM_GB_AVAILABLE > MEM_GB_TOTAL ? MEM_GB_TOTAL : MEM_GB_AVAILABLE))
diff --git a/pkgs/development/rocm-modules/10/composable_kernel/fix-empty-offload-targets.diff b/pkgs/development/rocm-modules/10/composable_kernel/fix-empty-offload-targets.diff
index d314873ff61b..ca7b7aceccae 100644
--- a/pkgs/development/rocm-modules/10/composable_kernel/fix-empty-offload-targets.diff
+++ b/pkgs/development/rocm-modules/10/composable_kernel/fix-empty-offload-targets.diff
@@ -1,8 +1,7 @@
 diff --git a/library/src/tensor_operation_instance/gpu/CMakeLists.txt b/library/src/tensor_operation_instance/gpu/CMakeLists.txt
-index 172f6681b8..d3ddbb2f15 100644
---- a/library/src/tensor_operation_instance/gpu/CMakeLists.txt
-+++ b/library/src/tensor_operation_instance/gpu/CMakeLists.txt
-@@ -154,9 +154,15 @@ function(add_instance_library INSTANCE_NAME)
+--- a/library/src/tensor_operation_instance/gpu/CMakeLists.txt	2026-10-08 00:34:05.472466099 -0700
++++ b/library/src/tensor_operation_instance/gpu/CMakeLists.txt	2026-10-08 00:34:05.502420794 -0700
+@@ -182,9 +182,15 @@
                  list(FILTER INST_TARGETS INCLUDE REGEX "gfx12")
              endif()
              set(offload_targets)
@@ -18,6 +17,6 @@ index 172f6681b8..d3ddbb2f15 100644
 +                    string(APPEND offload_targets "--offload-arch=${target} ")
 +                endforeach()
 +            endif()
-             set_source_files_properties(${source} PROPERTIES COMPILE_FLAGS ${offload_targets})
+             set_source_files_properties(${source} PROPERTIES COMPILE_FLAGS "${offload_targets}")
              list(APPEND INST_OBJ ${source})
          endforeach()
diff --git a/pkgs/development/rocm-modules/10/default.nix b/pkgs/development/rocm-modules/10/default.nix
index 709e07e947f7..5c966e60298b 100644
--- a/pkgs/development/rocm-modules/10/default.nix
+++ b/pkgs/development/rocm-modules/10/default.nix
@@ -158,6 +158,15 @@ let
 
       hipsparselt = self.callPackage ./hipsparselt { };
 
+      # hipTensor - Only supports GFX9
+
+      composable_kernel_base = self.callPackage ./composable_kernel/base.nix { };
+      composable_kernel = self.callPackage ./composable_kernel { };
+
+      ck4inductor = pyPackages.callPackage ./composable_kernel/ck4inductor.nix {
+        inherit (self) composable_kernel rocm-toolchain;
+      };
+
       half = self.callPackage ./half { };
 
       # Even if config.rocmSupport is false we need rocmSupport true
