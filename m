From: "randomizedcoder dave.seddon.ca@gmail.com" <dave.seddon.ca@gmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 11/36] rocmPackages.composable_kernel: adapt to ROCm 10 conv targets and clang 24
Date: Wed, 14 Oct 2026 04:43:58 +0000
Message-ID: <573885.patch.a0866fb7777e@nixpkgs.nixlore.dev>
In-Reply-To: <573885@nixpkgs.nixlore.dev>
References: <573885@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/573885/commits/a0866fb7777e34684bcb1d2a26ef596a6d9f9e71
X-GitHub-Login: randomizedcoder
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

ROCm 10 restructured CK's per-op conv instance libraries into OBJECT
libraries aggregated under a single STATIC target device_conv_operations.
Under MIOPEN_REQ_LIBS_ONLY (our default) that umbrella is the only conv
target built, so replace the old per-instance grouped_conv/conv/other0
shards with the single device_conv_operations target.

clang 24 forwards NIX_LDFLAGS to the HIP device linker, so every split
"parts" instance's device object is stamped with DT_RUNPATH=$out/lib. That
RUNPATH is baked into the --offload-compress'd .hip_fatbin (a CCOB
integrity-checked blob that cannot be scrubbed post-hoc without corrupting
the device code), and since those .o are copied into the final CK derivation
it becomes a disallowed cross-reference. The parts only emit relocatable .o,
so the self-rpath is useless here; strip "-rpath $out/lib" from NIX_LDFLAGS
(and any role-suffixed copies) in preConfigure, keeping offload compression.

Also make the empty-offload-targets fallback diff append with string(APPEND)
instead of set().

Assisted-by: Claude Code (Claude Opus 4.8, Claude Fable 5.1)
---
 .../rocm-modules/composable_kernel/base.nix   |  6 +-
 .../composable_kernel/default.nix             | 99 +++++--------------
 .../fix-empty-offload-targets.diff            |  9 +-
 3 files changed, 34 insertions(+), 80 deletions(-)

diff --git a/pkgs/development/rocm-modules/composable_kernel/base.nix b/pkgs/development/rocm-modules/composable_kernel/base.nix
index ef7304291ed4..615898b51416 100644
--- a/pkgs/development/rocm-modules/composable_kernel/base.nix
+++ b/pkgs/development/rocm-modules/composable_kernel/base.nix
@@ -44,7 +44,7 @@ stdenv.mkDerivation (finalAttrs: {
   '';
 
   pname = "composable_kernel_base";
-  version = "7.2.4";
+  version = "10.1.0";
 
   outputs = [
     "out"
@@ -59,12 +59,12 @@ stdenv.mkDerivation (finalAttrs: {
   src = fetchFromGitHub {
     owner = "ROCm";
     repo = "rocm-libraries";
-    tag = "rocm-${finalAttrs.version}";
+    tag = "therock-${lib.versions.majorMinor finalAttrs.version}";
     sparseCheckout = [
       projectRoot
       "shared"
     ];
-    hash = "sha256-Zs6wwPmys1kUlgDD4XzKKw273nH/Ur3HtuYxJjvjDs0=";
+    hash = "sha256-1ycnnO7ul/uFsIPAOWfg641nsx96LI/Txs79RAxaBDI=";
   };
   sourceRoot = "${finalAttrs.src.name}/${projectRoot}";
 
diff --git a/pkgs/development/rocm-modules/composable_kernel/default.nix b/pkgs/development/rocm-modules/composable_kernel/default.nix
index ae0707fabbd0..95b0a35d0919 100644
--- a/pkgs/development/rocm-modules/composable_kernel/default.nix
+++ b/pkgs/development/rocm-modules/composable_kernel/default.nix
@@ -7,6 +7,16 @@
 let
   inherit (composable_kernel_base) miOpenReqLibsOnly;
   parts = {
+    # In ROCm 10 CK's per-op conv instance libraries are OBJECT libraries aggregated
+    # into a single STATIC target `device_conv_operations`
+    # (library/src/tensor_operation_instance/gpu/CMakeLists.txt). Under
+    # MIOPEN_REQ_LIBS_ONLY (our default) that umbrella is the only conv target built
+    # (device_other/gemm/mha/contraction are gated NOT MIOPEN_REQ_LIBS_ONLY).
+    conv_ops = {
+      targets = [
+        "device_conv_operations"
+      ];
+    };
     _mha = {
       enabled = !miOpenReqLibsOnly;
       # mha takes ~3hrs on 64 cores on an EPYC milan system at ~2.5GHz
@@ -43,63 +53,6 @@ let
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
@@ -167,16 +120,6 @@ let
         "device_gemm_streamk_instance"
       ];
     };
-    conv = {
-      targets = [
-        "device_conv1d_bwd_data_instance"
-        "device_conv2d_bwd_data_instance"
-        "device_conv2d_fwd_instance"
-        "device_conv2d_fwd_bias_relu_instance"
-        "device_conv2d_fwd_bias_relu_add_instance"
-        "device_conv3d_bwd_data_instance"
-      ];
-    };
     pool = {
       enabled = !miOpenReqLibsOnly;
       targets = [
@@ -187,11 +130,6 @@ let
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
@@ -255,6 +193,23 @@ let
         # So, bodge. Otherwise you end up having to build all of ROCm with a low core limit when
         # it's only this package that has trouble.
         preConfigure = old.preConfigure or "" + ''
+          # Drop the cc-wrapper's "-rpath $out/lib" self-reference
+          # from NIX_LDFLAGS for the split "parts" builds. clang-24 forwards
+          # NIX_LDFLAGS to the HIP *device* linker, so every instance's device code
+          # object is stamped with DT_RUNPATH=$out/lib. That RUNPATH gets baked into
+          # the --offload-compress'd .hip_fatbin (a CCOB integrity-checked blob, so it
+          # cannot be scrubbed post-hoc with remove-references-to without corrupting
+          # the device code), and because these .o are copied from the part's store
+          # output into the final CK derivation it becomes a disallowed cross-reference
+          # (disallowedReferences fails). The parts only emit relocatable .o, so the
+          # self-rpath is useless here; removing it leaves nothing to leak while
+          # keeping offload compression. Scrub the plain var and any role-suffixed
+          # copies the bintools wrapper may already hold.
+          for _v in NIX_LDFLAGS ''${!NIX_LDFLAGS_*}; do
+            printf -v "$_v" '%s' "$(sed "s| *-rpath $out/lib||g" <<< "''${!_v-}")"
+            export "$_v"
+          done
+
           MEM_GB_TOTAL=$(awk '/MemTotal/ { printf "%d \n", $2/1024/1024 }' /proc/meminfo)
           MEM_GB_AVAILABLE=$(awk '/MemAvailable/ { printf "%d \n", $2/1024/1024 }' /proc/meminfo)
           APPX_GB=$((MEM_GB_AVAILABLE > MEM_GB_TOTAL ? MEM_GB_TOTAL : MEM_GB_AVAILABLE))
diff --git a/pkgs/development/rocm-modules/composable_kernel/fix-empty-offload-targets.diff b/pkgs/development/rocm-modules/composable_kernel/fix-empty-offload-targets.diff
index d314873ff61b..ca7b7aceccae 100644
--- a/pkgs/development/rocm-modules/composable_kernel/fix-empty-offload-targets.diff
+++ b/pkgs/development/rocm-modules/composable_kernel/fix-empty-offload-targets.diff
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
