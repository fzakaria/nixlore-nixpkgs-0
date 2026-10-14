From: "randomizedcoder dave.seddon.ca@gmail.com" <dave.seddon.ca@gmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 25/36] torch: fix ROCm 10 build and import hang
Date: Wed, 14 Oct 2026 04:44:12 +0000
Message-ID: <573885.patch.5680940d9e48@nixpkgs.nixlore.dev>
In-Reply-To: <573885@nixpkgs.nixlore.dev>
References: <573885@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/573885/commits/5680940d9e487579e45cf66dcb0e0296579a3407
X-GitHub-Login: randomizedcoder
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

- ROCm 10 rocm-smi's config.cmake REQUIREs libdrm via pkg-config, but
  rocmtoolkit_joined's symlinkJoin drops propagatedBuildInputs, so add
  libdrm directly to put libdrm.pc on PKG_CONFIG_PATH.
- ROCm 10's rocprofiler-sdk ships an OMPT plugin whose one-time init
  dlopens a library while libomp still holds its (non-recursive) init
  ticket lock: OpenBLAS's constructor queries the CPU count -> libomp
  __kmp_middle_initialize -> ompt_pre_init -> rocprofiler-sdk -> dlopen ->
  OpenBLAS ctor -> libomp again, which busy-waits on the already-held lock
  forever. `import torch` therefore hangs, both as a pythonImportsCheck
  hang at build time and at runtime (e.g. under vllm). Patch
  torch/__init__.py to set OMP_TOOL=disabled before the native libraries
  are loaded, using os.environ.setdefault so a user who wants rocprofv3
  can still override it.

Assisted-by: Claude Code (Claude Opus 4.8, Claude Fable 5.1)
---
 .../python-modules/torch/source/default.nix    | 18 ++++++++++++++++++
 1 file changed, 18 insertions(+)

diff --git a/pkgs/development/python-modules/torch/source/default.nix b/pkgs/development/python-modules/torch/source/default.nix
index d462c1cd428b..e10181e85e6d 100644
--- a/pkgs/development/python-modules/torch/source/default.nix
+++ b/pkgs/development/python-modules/torch/source/default.nix
@@ -55,6 +55,7 @@
   openssl,
   numactl,
   llvmPackages,
+  libdrm,
 
   # dependencies
   filelock,
@@ -399,6 +400,16 @@ buildPythonPackage.override { inherit stdenv; } (finalAttrs: {
       --replace-fail "list(APPEND ATen_HIP_INCLUDE \''${CMAKE_CURRENT_SOURCE_DIR}/../../../third_party/composable_kernel/include)" "" \
       --replace-fail "list(APPEND ATen_HIP_INCLUDE \''${CMAKE_CURRENT_SOURCE_DIR}/../../../third_party/composable_kernel/library/include)" ""
   ''
+  + lib.optionalString rocmSupport ''
+    # ROCm 10's rocprofiler-sdk ships an OMPT plugin whose one-time init dlopens a
+    # library while libomp holds its (non-recursive) init ticket lock: OpenBLAS's
+    # constructor queries the CPU count -> libomp __kmp_middle_initialize ->
+    # ompt_pre_init -> rocprofiler-sdk -> dlopen -> OpenBLAS ctor -> libomp again,
+    # busy-waiting on the held lock forever, so `import torch` hangs (surfaced as a
+    # pythonImportsCheck hang; also hits runtime, e.g. vllm). Disable the OMPT tool
+    # interface by default (setdefault, so a user wanting rocprofv3 can override).
+    sed -i '/^    if USE_GLOBAL_DEPS:$/i\    os.environ.setdefault("OMP_TOOL", "disabled")' torch/__init__.py
+  ''
   # Remove PyTorch's FindCUDAToolkit.cmake and use CMake's default.
   # NOTE: Parts of pytorch rely on unmaintained FindCUDA.cmake with custom patches to support e.g.
   # newer architectures (sm_90a). We do want to delete vendored patches, but have to keep them
@@ -625,6 +636,13 @@ buildPythonPackage.override { inherit stdenv; } (finalAttrs: {
   ++ lib.optionals rocmSupport [
     rocmtoolkit_joined
     rocmPackages.clr # Added separately so setup hook applies
+    # ROCm 10's rocm-smi exports a rocm_smi-config.cmake that does
+    # pkg_check_modules(_ROCM_SMI_DRM REQUIRED libdrm) (its public headers pull in
+    # libdrm/drm.h via kfd_ioctl.h). rocm-smi propagates libdrm, but torch consumes
+    # it through the rocmtoolkit_joined symlinkJoin, which drops propagatedBuildInputs
+    # -> libdrm.pc is off PKG_CONFIG_PATH and torch's LoadHIP find_package(rocm_smi)
+    # fails at configure. Add libdrm directly so the pkg-config hook finds libdrm.pc.
+    libdrm
   ];
 
   dependencies = [
