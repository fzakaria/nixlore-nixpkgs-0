From: "randomizedcoder" <dave.seddon.ca@gmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 05/59] rocmPackages_10.rocm-device-libs: init at 24.0.0-rocm
Date: Tue, 27 Oct 2026 04:25:56 +0000
Message-ID: <579523.patch.a686ab5daac8@nixpkgs.nixlore.dev>
In-Reply-To: <579523@nixpkgs.nixlore.dev>
References: <579523@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/579523/commits/a686ab5daac83193b3a2b237e61b48ab644e2694
X-GitHub-Login: randomizedcoder
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Update the rocmPackages.rocm-device-libs copy from the previous commit
to ROCm 10.1 and add it to the rocmPackages_10 scope.

From "rocmPackages.llvm: 7.2.4 -> 10.1.0, build LLVM 24 on the
llvmPackages_23 base":

ROCm 10.1's llvm-project fork is LLVM 24 (LLVMVersion.cmake:
LLVM_VERSION_MAJOR 24), sourced from the therock-10.1 tag. nixpkgs has
no released llvmPackages_24, and the 24.0.0-git snapshot
(llvmPackages_git) is an alias reserved for testing whose package-set
splice resolves through that alias, so it cannot be evaluated with
allowAliases = false (as CI does). Keep the released llvmPackages_23 as
the base: it only supplies the shared compilers/llvm/common packaging
and the bootstrap clang/bintools, while rocmLlvmVersion = "24.0.0-rocm"
selects the LLVM 24 patch set for ROCm's own source. LTO is off, so the
base's bitcode version is moot.

Toolchain changes for the LLVM 22 -> 24 jump:
- Drop the LLVM 22 backports (select-ptr-combine, arm64e_x1 bridge,
  v64i8 VBMI shuffle, scan-build-py option): all upstream in LLVM 24.
- Drop the CompressedOffloadBundle::decompress postPatch and the
  EmissaryIds postUnpack symlink: ROCm 10.1 uses the raw_ostream*
  decompress form and removed CGEmitEmissaryExec.cpp/EmissaryIds.h
  (llvm#175265).
- Replace the GZGavinZhao GetBundleIDsInFile fetchpatch (no longer
  applies) with a locally rebased clang-add-getbundleidsinfile.diff; it
  adds the set-returning OffloadBundler::GetBundleIDsInFile the comgr
  ISA-compat patch calls.
- Drop clang-log-jobs.diff: LLVM 24 rewrote Compilation::ExecuteJobs
  around parallel offload job groups, so the patched loop no longer
  exists; it was cosmetic CI-progress logging.
- Put zstd's lib dir on the toolchain default link path: LLVM 24's
  clang-linker-wrapper links libzstd when combining compressed offload
  images (--offload-compress defaults on).
- Rebase rocm-device-libs' cmake.patch and guard rocm-comgr's
  EnvLLVMPath substitution against a null default.

Assisted-by: Claude Code (claude-opus-5-5)
---
 pkgs/development/rocm-modules/10/default.nix  |  7 +++++++
 .../10/rocm-device-libs/cmake.patch           | 21 ++++++-------------
 2 files changed, 13 insertions(+), 15 deletions(-)

diff --git a/pkgs/development/rocm-modules/10/default.nix b/pkgs/development/rocm-modules/10/default.nix
index a82d45132733..07d5e6bca569 100644
--- a/pkgs/development/rocm-modules/10/default.nix
+++ b/pkgs/development/rocm-modules/10/default.nix
@@ -2,6 +2,7 @@
   lib,
   callPackage,
   newScope,
+  stdenv,
 }:
 
 let
@@ -9,8 +10,11 @@ let
     self:
     let
       inherit (self) llvm;
+      rocmClangStdenv = llvm.rocmClangStdenv;
     in
     {
+      inherit rocmClangStdenv;
+      stdenv = rocmClangStdenv;
 
       rocmUpdateScript = self.callPackage ../update.nix {
         maxMajor = 10;
@@ -29,6 +33,9 @@ let
           inherit (self) rocm-device-libs;
         }
       );
+      inherit (self.llvm) rocm-toolchain clang openmp;
+
+      rocm-device-libs = self.callPackage ./rocm-device-libs { };
     }
   );
 in
diff --git a/pkgs/development/rocm-modules/10/rocm-device-libs/cmake.patch b/pkgs/development/rocm-modules/10/rocm-device-libs/cmake.patch
index 500ff37a9905..89160e66970e 100644
--- a/pkgs/development/rocm-modules/10/rocm-device-libs/cmake.patch
+++ b/pkgs/development/rocm-modules/10/rocm-device-libs/cmake.patch
@@ -1,8 +1,6 @@
-diff --git a/cmake/Packages.cmake b/cmake/Packages.cmake
-index 07c60eb..c736b3e 100644
---- a/cmake/Packages.cmake
-+++ b/cmake/Packages.cmake
-@@ -12,24 +12,29 @@ set_target_properties(${target} PROPERTIES
+--- a/cmake/Packages.cmake	2026-09-20 19:45:16.236395164 -0700
++++ b/cmake/Packages.cmake	2026-09-20 19:45:16.252171984 -0700
+@@ -12,21 +12,25 @@
    IMPORTED_LOCATION \"${target_path}\")")
  endforeach()
  configure_file(AMDDeviceLibsConfig.cmake.in
@@ -10,20 +8,14 @@ index 07c60eb..c736b3e 100644
 +  lib/cmake/AMDDeviceLibs/AMDDeviceLibsConfig.cmake
    @ONLY)
  
- 
- set(install_path_suffix "amdgcn/bitcode")
- 
  # Generate the install-tree package.
--# We do not know the absolute path to the intall tree until we are installed,
--# so we calculate it dynamically in AMD_DEVICE_LIBS_PREFIX_CODE and use
--# relative paths in the target imports in AMD_DEVICE_LIBS_TARGET_CODE.
+ # We do not know the absolute path to the intall tree until we are installed,
+ # so we calculate it dynamically in AMD_DEVICE_LIBS_PREFIX_CODE and use
+ # relative paths in the target imports in AMD_DEVICE_LIBS_TARGET_CODE.
 -set(AMD_DEVICE_LIBS_PREFIX_CODE "
 +if(IS_ABSOLUTE "${CMAKE_INSTALL_PREFIX}")
 +  set(AMD_DEVICE_LIBS_PREFIX_CODE "set(AMD_DEVICE_LIBS_PREFIX \"${CMAKE_INSTALL_PREFIX}\")")
 +else()
-+  # We do not know the absolute path to the install tree until we are installed,
-+  # so we calculate it dynamically in AMD_DEVICE_LIBS_PREFIX_CODE and use
-+  # relative paths in the target imports in AMD_DEVICE_LIBS_TARGET_CODE.
 +  set(AMD_DEVICE_LIBS_PREFIX_CODE "
  # Derive absolute install prefix from config file path.
  get_filename_component(AMD_DEVICE_LIBS_PREFIX \"\${CMAKE_CURRENT_LIST_FILE}\" PATH)")
@@ -37,7 +29,6 @@ index 07c60eb..c736b3e 100644
 -endforeach()
 +  endforeach()
 +endif()
-+
  set(AMD_DEVICE_LIBS_TARGET_CODE)
  foreach(target ${AMDGCN_LIB_LIST})
    get_target_property(target_name ${target} ARCHIVE_OUTPUT_NAME)
