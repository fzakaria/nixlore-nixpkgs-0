From: "Luna Nova" <git@lunnova.dev>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] rocmPackages.composable_kernel: adjust split, fix MIOPEN_REQ_LIBS_ONLY exclusions
Date: Tue, 17 Mar 2026 01:53:43 +0000
Message-ID: <500594.patch.43a1afef4c66@nixpkgs.nixlore.dev>
In-Reply-To: <500594@nixpkgs.nixlore.dev>
References: <500594@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/500594/commits/43a1afef4c665aa4786ae0c09af6fcaeeb94bf7c
X-GitHub-Login: LunNova
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

MIOPEN_REQ_LIBS_ONLY was incorrectly including unused kernels due to a str 'conv' match
hitting various unneeded instances.

Not turning into upstream PR, CK is in plans to migrate to header-only usage soon™ so
would be pointless churn.
---
 .../rocm-modules/composable_kernel/base.nix   |  4 +
 .../composable_kernel/default.nix             | 74 +++++++++++++++----
 .../miopen-req-libs-only-allowlist.patch      | 49 ++++++++++++
 3 files changed, 111 insertions(+), 16 deletions(-)
 create mode 100644 pkgs/development/rocm-modules/composable_kernel/miopen-req-libs-only-allowlist.patch

diff --git a/pkgs/development/rocm-modules/composable_kernel/base.nix b/pkgs/development/rocm-modules/composable_kernel/base.nix
index 739a65528ecf..ad01abb13ca6 100644
--- a/pkgs/development/rocm-modules/composable_kernel/base.nix
+++ b/pkgs/development/rocm-modules/composable_kernel/base.nix
@@ -127,6 +127,10 @@ stdenv.mkDerivation (finalAttrs: {
     # Hacky fix for failure for some targets when all targets are selected out
     # for a non-optional at link time kernel
     ./fix-empty-offload-targets.diff
+    # Replace the broad MIOPEN_REQ_LIBS_ONLY "conv" str filter with correct allowlist
+    # to avoid building kernels that are never used by MIOpen despite
+    # MIOPEN_REQ_LIBS_ONLY being set
+    ./miopen-req-libs-only-allowlist.patch
   ];
 
   postPatch =
diff --git a/pkgs/development/rocm-modules/composable_kernel/default.nix b/pkgs/development/rocm-modules/composable_kernel/default.nix
index ae0707fabbd0..505b4886998c 100644
--- a/pkgs/development/rocm-modules/composable_kernel/default.nix
+++ b/pkgs/development/rocm-modules/composable_kernel/default.nix
@@ -43,33 +43,59 @@ let
         "gfx950"
       ];
     };
-    grouped_conv_bwd = {
+    grouped_conv_bwd1 = {
       targets = [
-        "device_grouped_conv1d_bwd_weight_instance"
         "device_grouped_conv2d_bwd_data_instance"
+      ];
+    };
+    grouped_conv_bwd2 = {
+      targets = [
         "device_grouped_conv2d_bwd_weight_instance"
       ];
     };
-    grouped_conv_fwd = {
+    grouped_conv_bwd3 = {
+      enabled = !miOpenReqLibsOnly;
+      targets = [
+        "device_grouped_conv1d_bwd_weight_instance"
+      ];
+    };
+    grouped_conv_fwd1 = {
       targets = [
-        "device_grouped_conv1d_fwd_instance"
         "device_grouped_conv2d_fwd_instance"
-        "device_grouped_conv2d_fwd_bias_bnorm_clamp_instance"
+      ];
+    };
+    grouped_conv_fwd2 = {
+      targets = [
         "device_grouped_conv2d_fwd_bias_clamp_instance"
         "device_grouped_conv2d_fwd_clamp_instance"
+      ];
+    };
+    grouped_conv_fwd3 = {
+      enabled = !miOpenReqLibsOnly;
+      targets = [
+        "device_grouped_conv1d_fwd_instance"
+        "device_grouped_conv2d_fwd_bias_bnorm_clamp_instance"
         "device_grouped_conv2d_fwd_dynamic_op_instance"
       ];
     };
     grouped_conv_bwd_3d1 = {
       targets = [
         "device_grouped_conv3d_bwd_data_instance"
+      ];
+    };
+    grouped_conv_bwd_3d2 = {
+      targets = [
         "device_grouped_conv3d_bwd_data_bilinear_instance"
         "device_grouped_conv3d_bwd_data_scale_instance"
       ];
     };
-    grouped_conv_bwd_3d2 = {
+    grouped_conv_bwd_3d3 = {
       targets = [
         "device_grouped_conv3d_bwd_weight_instance"
+      ];
+    };
+    grouped_conv_bwd_3d4 = {
+      targets = [
         "device_grouped_conv3d_bwd_weight_bilinear_instance"
         "device_grouped_conv3d_bwd_weight_scale_instance"
       ];
@@ -77,25 +103,35 @@ let
     grouped_conv_fwd_3d1 = {
       targets = [
         "device_grouped_conv3d_fwd_instance"
-        "device_grouped_conv3d_fwd_clamp_instance"
-        "device_grouped_conv3d_fwd_bias_bnorm_clamp_instance"
+      ];
+    };
+    grouped_conv_fwd_3d2 = {
+      targets = [
         "device_grouped_conv3d_fwd_bias_clamp_instance"
+      ];
+    };
+    grouped_conv_fwd_3d3 = {
+      targets = [
         "device_grouped_conv3d_fwd_bilinear_instance"
-        "device_grouped_conv3d_fwd_convinvscale_instance"
-        "device_grouped_conv3d_fwd_convscale_instance"
-        "device_grouped_conv3d_fwd_convscale_add_instance"
+        "device_grouped_conv3d_fwd_clamp_instance"
+        "device_grouped_conv3d_fwd_scale_instance"
+        "device_grouped_conv3d_fwd_scaleadd_scaleadd_relu_instance"
       ];
     };
-    grouped_conv_fwd_3d2 = {
+    grouped_conv_fwd_3d4 = {
+      enabled = !miOpenReqLibsOnly;
       targets = [
+        "device_grouped_conv3d_fwd_bias_bnorm_clamp_instance"
+        "device_grouped_conv3d_fwd_convinvscale_instance"
+        "device_grouped_conv3d_fwd_convscale_instance"
+        "device_grouped_conv3d_fwd_convscale_add_instance"
         "device_grouped_conv3d_fwd_convscale_relu_instance"
         "device_grouped_conv3d_fwd_dynamic_op_instance"
-        "device_grouped_conv3d_fwd_scale_instance"
         "device_grouped_conv3d_fwd_scaleadd_ab_instance"
-        "device_grouped_conv3d_fwd_scaleadd_scaleadd_relu_instance"
       ];
     };
     grouped_conv_fwd_nd = {
+      enabled = !miOpenReqLibsOnly;
       targets = [
         "device_grouped_convnd_bwd_weight_instance"
       ];
@@ -169,14 +205,19 @@ let
     };
     conv = {
       targets = [
-        "device_conv1d_bwd_data_instance"
         "device_conv2d_bwd_data_instance"
         "device_conv2d_fwd_instance"
         "device_conv2d_fwd_bias_relu_instance"
-        "device_conv2d_fwd_bias_relu_add_instance"
         "device_conv3d_bwd_data_instance"
       ];
     };
+    conv2 = {
+      enabled = !miOpenReqLibsOnly;
+      targets = [
+        "device_conv1d_bwd_data_instance"
+        "device_conv2d_fwd_bias_relu_add_instance"
+      ];
+    };
     pool = {
       enabled = !miOpenReqLibsOnly;
       targets = [
@@ -188,6 +229,7 @@ let
       ];
     };
     other0 = {
+      enabled = !miOpenReqLibsOnly;
       targets = [
         "device_quantization_instance"
       ];
diff --git a/pkgs/development/rocm-modules/composable_kernel/miopen-req-libs-only-allowlist.patch b/pkgs/development/rocm-modules/composable_kernel/miopen-req-libs-only-allowlist.patch
new file mode 100644
index 000000000000..c8bf5a676df3
--- /dev/null
+++ b/pkgs/development/rocm-modules/composable_kernel/miopen-req-libs-only-allowlist.patch
@@ -0,0 +1,49 @@
+diff --git a/library/src/tensor_operation_instance/gpu/CMakeLists.txt b/library/src/tensor_operation_instance/gpu/CMakeLists.txt
+index 172f6681b8..826b6bf50b 100644
+--- a/library/src/tensor_operation_instance/gpu/CMakeLists.txt
++++ b/library/src/tensor_operation_instance/gpu/CMakeLists.txt
+@@ -321,8 +321,42 @@ FOREACH(subdir_path ${dir_list})
+         endif()
+ 
+         if(MIOPEN_REQ_LIBS_ONLY)
+-            message(STATUS "Removing all sources that are not required for MIOpen")
+-            if(NOT "${cmake_instance}" MATCHES "conv")
++            get_filename_component(_subdir_name ${subdir_path} NAME)
++            # Allowlist of instance directories used by MIOpen.
++            # MIOpen links device_conv_operations; traced from includes
++            # in MIOpen solver source (implicitgemm_ck_util.hpp,
++            # conv_hip_implicit_gemm_*_xdlops.cpp, conv_ck_igemm_*_fused.cpp).
++            set(_miopen_required_subdirs
++                # non-grouped conv (convolution_forward.hpp, convolution_backward_data.hpp)
++                conv2d_fwd
++                conv2d_fwd_bias_relu
++                conv2d_bwd_data
++                conv3d_bwd_data
++                # 2D grouped conv (grouped_convolution_forward.hpp, _backward_data.hpp, _backward_weight.hpp)
++                grouped_conv2d_fwd
++                grouped_conv2d_bwd_data
++                grouped_conv2d_bwd_weight
++                # 2D grouped fused (grouped_convolution_forward_clamp.hpp, _bias_clamp.hpp)
++                grouped_conv2d_fwd_clamp
++                grouped_conv2d_fwd_bias_clamp
++                # 3D grouped conv (same headers as 2D, NumDimSpatial=3 branches)
++                grouped_conv3d_fwd
++                grouped_conv3d_bwd_data
++                grouped_conv3d_bwd_weight
++                # 3D grouped fused (grouped_convolution_forward_{bilinear,scale,clamp,bias_clamp,scaleadd_scaleadd_relu}.hpp)
++                grouped_conv3d_fwd_bilinear
++                grouped_conv3d_fwd_scale
++                grouped_conv3d_fwd_clamp
++                grouped_conv3d_fwd_bias_clamp
++                grouped_conv3d_fwd_scaleadd_scaleadd_relu
++                # 3D grouped bwd fused (grouped_convolution_backward_data_{bilinear,scale}.hpp)
++                grouped_conv3d_bwd_data_bilinear
++                grouped_conv3d_bwd_data_scale
++                # 3D grouped wrw fused (grouped_convolution_backward_weight_{bilinear,scale}.hpp)
++                grouped_conv3d_bwd_weight_bilinear
++                grouped_conv3d_bwd_weight_scale
++            )
++            if(NOT _subdir_name IN_LIST _miopen_required_subdirs)
+                 set(add_inst 0)
+             endif()
+         endif()
