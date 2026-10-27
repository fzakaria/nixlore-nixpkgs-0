From: "randomizedcoder" <dave.seddon.ca@gmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 30/56] rocmPackages_10.rccl: init at 10.1
Date: Tue, 27 Oct 2026 04:26:15 +0000
Message-ID: <579521.patch.3cc455cdf06b@nixpkgs.nixlore.dev>
In-Reply-To: <579521@nixpkgs.nixlore.dev>
References: <579521@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/579521/commits/3cc455cdf06b25b9b297d9aa35df477ae9e49441
X-GitHub-Login: randomizedcoder
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Update the rocmPackages.rccl copy from the previous commit to ROCm 10.1
and add it to the rocmPackages_10 scope.

From "rocmPackages.rccl: monorepo source, rocm_smi -> amd_smi, drop
mscclpp":

rccl moved into the rocm-systems monorepo in ROCm 10. Switch to the
sparse-checkout source and adapt:
- rocm_smi -> amd_smi (CMakeLists find_package(amd_smi) gated on
  ROCM_VERSION >= 71100; SMI is dlopen'd at runtime).
- Drop fix_hw_reg_hw_id_gt_gfx10.patch: its __trace_hwreg() target was
  removed when collTrace was restructured; the other hunk only touches
  tools/JitterBench (not built by default).
- Drop the MSCCLPP integration (ENABLE_MSCCLPP / MSCCLPP_ROOT): upstream
  removed it from CMakeLists, so the separate mscclpp input is gone.

Revised during the split review:

Drop -DENABLE_MSCCL_KERNEL; 10.x no longer has the option.

Assisted-by: Claude Code (claude-opus-5-5)
---
 pkgs/development/rocm-modules/10/default.nix  |  2 ++
 .../rocm-modules/10/rccl/default.nix          | 29 +++++++---------
 .../10/rccl/fix_hw_reg_hw_id_gt_gfx10.patch   | 33 -------------------
 3 files changed, 14 insertions(+), 50 deletions(-)
 delete mode 100644 pkgs/development/rocm-modules/10/rccl/fix_hw_reg_hw_id_gt_gfx10.patch

diff --git a/pkgs/development/rocm-modules/10/default.nix b/pkgs/development/rocm-modules/10/default.nix
index 9f2264f660ab..c129e332e4ee 100644
--- a/pkgs/development/rocm-modules/10/default.nix
+++ b/pkgs/development/rocm-modules/10/default.nix
@@ -104,6 +104,8 @@ let
 
       mscclpp = self.callPackage ../mscclpp { };
 
+      rccl = self.callPackage ./rccl { };
+
       half = self.callPackage ./half { };
 
       # Even if config.rocmSupport is false we need rocmSupport true
diff --git a/pkgs/development/rocm-modules/10/rccl/default.nix b/pkgs/development/rocm-modules/10/rccl/default.nix
index 1dbcd0c84945..2269b178b928 100644
--- a/pkgs/development/rocm-modules/10/rccl/default.nix
+++ b/pkgs/development/rocm-modules/10/rccl/default.nix
@@ -5,11 +5,10 @@
   rocmUpdateScript,
   cmake,
   rocm-cmake,
-  rocm-smi,
+  amdsmi,
   rocm-core,
   pkg-config,
   clr,
-  mscclpp,
   perl,
   hipify,
   python3,
@@ -40,7 +39,7 @@ in
 # infiniband ib_peer_mem support isn't in the mainline kernel but is carried by some distros
 stdenv.mkDerivation (finalAttrs: {
   pname = "rccl${clr.gpuArchSuffix}";
-  version = "7.2.4";
+  version = "10.1";
 
   outputs = [
     "out"
@@ -51,15 +50,19 @@ stdenv.mkDerivation (finalAttrs: {
 
   patches = [
     ./rccl-test-missing-iomanip.diff
-    ./fix_hw_reg_hw_id_gt_gfx10.patch
   ];
 
   src = fetchFromGitHub {
     owner = "ROCm";
-    repo = "rccl";
-    tag = "rocm-${finalAttrs.version}";
-    hash = "sha256-A1IQYIDWqu3JLiPQ70G52s1/0ZweQxFlgMUH81qJWmU=";
+    repo = "rocm-systems";
+    tag = "therock-${finalAttrs.version}";
+    sparseCheckout = [
+      "projects/rccl"
+      "shared"
+    ];
+    hash = "sha256-OkX15/P1wQ9E8QfAOklXvxmVw700kvIyi6CwdorqNhA=";
   };
+  sourceRoot = "${finalAttrs.src.name}/projects/rccl";
 
   requiredSystemFeatures = [ "big-parallel" ]; # Very resource intensive LTO
 
@@ -75,13 +78,13 @@ stdenv.mkDerivation (finalAttrs: {
   ];
 
   buildInputs = [
-    rocm-smi
+    # Headers only; RCCL dlopens amd_smi at runtime.
+    amdsmi
     fmt
     gtest
     roctracer
     rocprofiler
     rocprofiler-register
-    mscclpp
   ]
   ++ lib.optionals buildTests [
     chrpath
@@ -95,10 +98,6 @@ stdenv.mkDerivation (finalAttrs: {
     "-DROCM_PATCH_VERSION=${rocm-core.ROCM_LIBPATCH_VERSION}"
     "-DROCM_VERSION=${rocm-core.ROCM_LIBPATCH_VERSION}"
     "-DBUILD_BFD=OFF" # Can't get it to detect bfd.h
-    "-DENABLE_MSCCL_KERNEL=ON"
-    # FIXME: this is still running a download because if(NOT mscclpp_nccl_FOUND) is commented out T_T
-    "-DENABLE_MSCCLPP=OFF"
-    #"-DMSCCLPP_ROOT=${mscclpp}"
     # Manually define CMAKE_INSTALL_<DIR>
     # See: https://github.com/NixOS/nixpkgs/pull/197838
     "-DCMAKE_INSTALL_BINDIR=bin"
@@ -121,10 +120,6 @@ stdenv.mkDerivation (finalAttrs: {
   env.LDFLAGS = "${san}";
   postPatch = ''
     patchShebangs src tools
-    substituteInPlace CMakeLists.txt \
-      --replace-fail '${"\${HOST_OS_ID}"}' '"ubuntu"' \
-      --replace-fail 'target_include_directories(rccl PRIVATE ''${ROCM_SMI_INCLUDE_DIR})' \
-      'target_include_directories(rccl PRIVATE ''${ROCM_SMI_INCLUDE_DIRS})'
   '';
 
   postInstall =
diff --git a/pkgs/development/rocm-modules/10/rccl/fix_hw_reg_hw_id_gt_gfx10.patch b/pkgs/development/rocm-modules/10/rccl/fix_hw_reg_hw_id_gt_gfx10.patch
deleted file mode 100644
index c69000814a8a..000000000000
--- a/pkgs/development/rocm-modules/10/rccl/fix_hw_reg_hw_id_gt_gfx10.patch
+++ /dev/null
@@ -1,33 +0,0 @@
-fix: __trace_hwreg should use HW_REG_HW_ID1 for all gfx10/11/12
-diff --git a/src/device/common.h b/src/device/common.h
-index c6c61021..742885f4 100644
---- a/src/device/common.h
-+++ b/src/device/common.h
-@@ -26,8 +26,9 @@
-   { __atomic_store_n((DST), (SRC), __ATOMIC_SEQ_CST); }
- #endif
- 
--#if defined(__gfx1100__) || defined(__gfx1101__) || defined(__gfx1102__) || defined(__gfx1200__) || defined(__gfx1201__)
--#define __trace_hwreg()
-+#if defined(__GFX10__) || defined(__GFX11__) || defined(__GFX12__)
-+#define __trace_hwreg() \
-+  asm volatile ("s_getreg_b32 %0, hwreg(HW_REG_HW_ID1)" : "=s" (collTrace->data_0));
- #else
- #define __trace_hwreg() \
-   asm volatile ("s_getreg_b32 %0, hwreg(HW_REG_HW_ID)" : "=s" (collTrace->data_0));
-diff --git a/tools/JitterBench/Common.hpp b/tools/JitterBench/Common.hpp
-index bad12a1b..b59856a8 100644
---- a/tools/JitterBench/Common.hpp
-+++ b/tools/JitterBench/Common.hpp
-@@ -43,9 +43,9 @@ THE SOFTWARE.
- #endif
- 
- // Macro for collecting HW_REG_HW_ID
--#if defined(__gfx1100__) || defined(__gfx1101__) || defined(__gfx1102__) || defined(__NVCC__)
-+#if defined(__GFX10__) || defined(__GFX11__) || defined(__GFX12__)
- #define GetHwId(val) \
--  val = 0
-+  asm volatile ("s_getreg_b32 %0, hwreg(HW_REG_HW_ID1)" : "=s" (val));
- #else
- #define GetHwId(val) \
-   asm volatile ("s_getreg_b32 %0, hwreg(HW_REG_HW_ID)" : "=s" (val));
