From: "randomizedcoder" <dave.seddon.ca@gmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 14/56] rocmPackages_10.amdsmi: init at 10.1
Date: Tue, 27 Oct 2026 04:25:59 +0000
Message-ID: <579521.patch.5ed18de7bf13@nixpkgs.nixlore.dev>
In-Reply-To: <579521@nixpkgs.nixlore.dev>
References: <579521@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/579521/commits/5ed18de7bf133222a75cce2834a409bcfc8286d6
X-GitHub-Login: randomizedcoder
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Update the rocmPackages.amdsmi copy from the previous commit to ROCm
10.1 and add it to the rocmPackages_10 scope.

From "rocmPackages.amdsmi: adapt to 27.0.0 ABI":

amdsmi 27.0.0 (SONAME libamd_smi.so.27) requires libnl-3/libnl-genl-3
and libmnl; add them.

py-interface/CMakeLists.txt now FATAL_ERRORs at configure time if it
cannot locate a system python3 (it probes /usr/bin/python3 and
/usr/libexec/platform-python, neither in the sandbox) unless
AMDSMI_SYSTEM_PYTHON_SITELIB is set. The install it guards is
DESTDIR-gated (nix uses CMAKE_INSTALL_PREFIX) and thus skipped anyway,
so pass nix's sitePackages to satisfy the guard.

Revised during the split review:

Drop the drm_color_ctm_3x4 patch: amdsmi 10.1 builds without it against
libdrm 2.4.134, whose drm_mode.h shares the bundled copy's include
guard. Pin esmi_ib_library by the commit amdsmi pins. Link libamd_smi.so
with -Bsymbolic-functions: with librocm_smi64 loaded (as after import
torch) its exported rsmi_init was interposed and amdsmi enumerated no
GPUs, so torch.cuda.device_count() was 0.

Assisted-by: Claude Code (claude-opus-5-5)
---
 .../rocm-modules/10/amdsmi/default.nix        | 40 ++++++++++---------
 .../amdsmi/drm-struct-redefinition-fix.patch  | 35 ----------------
 pkgs/development/rocm-modules/10/default.nix  |  5 +++
 3 files changed, 27 insertions(+), 53 deletions(-)
 delete mode 100644 pkgs/development/rocm-modules/10/amdsmi/drm-struct-redefinition-fix.patch

diff --git a/pkgs/development/rocm-modules/10/amdsmi/default.nix b/pkgs/development/rocm-modules/10/amdsmi/default.nix
index d483dde8b6e8..abb1ecd74e48 100644
--- a/pkgs/development/rocm-modules/10/amdsmi/default.nix
+++ b/pkgs/development/rocm-modules/10/amdsmi/default.nix
@@ -6,62 +6,57 @@
   cmake,
   pkg-config,
   libdrm,
+  libnl,
+  libmnl,
   python,
   wrapPython,
   autoPatchelfHook,
+  binutils,
 }:
 
 let
   esmi_ib_src = fetchFromGitHub {
     owner = "amd";
     repo = "esmi_ib_library";
-    tag = "esmi_pkg_ver-4.2";
-    hash = "sha256-czF9ezkAO0PuDkXh8y639AcOZH+KVcWiXPX74H5W/nw=";
+    # The commit amdsmi pins (tag esmi_pkg_ver-5.2.1.1)
+    rev = "d494a3194ceb4cc4dbb2debf9fcbe8773c6d3bef";
+    hash = "sha256-StSYzyIujaH8UJIRpfJC0lf+oVT9fWflJgQONvRqu70=";
   };
 in
 stdenv.mkDerivation (finalAttrs: {
   pname = "amdsmi";
-  version = "7.2.4";
+  version = "10.1";
   src = fetchFromGitHub {
     owner = "ROCm";
     repo = "rocm-systems";
-    tag = "rocm-${finalAttrs.version}";
+    tag = "therock-${finalAttrs.version}";
     sparseCheckout = [
       "projects/amdsmi"
       "shared"
     ];
-    hash = "sha256-TFi+3txemvV6K827e8S3hZOd9jcj4Qzop6V9CdKrpLg=";
+    hash = "sha256-CmCVPmqgU0HtqIBuJUs+Nr7LRKtngOaNNsWFek9Nino=";
   };
   sourceRoot = "${finalAttrs.src.name}/projects/amdsmi";
 
   postPatch = ''
-    substituteInPlace goamdsmi_shim/CMakeLists.txt \
-      --replace-fail "amd_smi)" ${"'"}''${AMD_SMI_TARGET})' \
-      --replace-fail 'target_link_libraries(''${GOAMDSMI_SHIM_TARGET} -L' '#'
-    substituteInPlace CMakeLists.txt \
-      --replace-fail "if(NOT latest_esmi_tag STREQUAL current_esmi_tag)" "if(OFF)"
-
-    # Manually unpack esmi_ib_src and add amd_hsmp.h so execute-process git clone doesn't run
+    # Pre-populate esmi_ib_library so CMake does not FetchContent it.
     cp -rf --no-preserve=mode ${esmi_ib_src} ./esmi_ib_library
     mkdir -p ./esmi_ib_library/include/asm
     cp ./include/amd_smi/impl/amd_hsmp.h ./esmi_ib_library/include/asm/amd_hsmp.h
   '';
 
-  patches = [
-    # Fix error: redefinition of 'struct drm_color_ctm_3x4'
-    # https://github.com/ROCm/amdsmi/pull/165
-    ./drm-struct-redefinition-fix.patch
-  ];
-
   nativeBuildInputs = [
     cmake
     pkg-config
     wrapPython
     autoPatchelfHook
+    binutils # CMake resolves link-lib SONAMEs via `objdump -p`
   ];
 
   buildInputs = [
     libdrm
+    libnl # pkg_check_modules libnl-3.0 + libnl-genl-3.0
+    libmnl # pkg_check_modules libmnl
   ];
 
   cmakeFlags = [
@@ -70,6 +65,15 @@ stdenv.mkDerivation (finalAttrs: {
     "-DCMAKE_INSTALL_BINDIR=bin"
     "-DCMAKE_INSTALL_LIBDIR=lib"
     "-DCMAKE_INSTALL_INCLUDEDIR=include"
+    # py-interface/CMakeLists.txt fails without a system python3 unless this is set.
+    "-DAMDSMI_SYSTEM_PYTHON_SITELIB=${placeholder "out"}/${python.sitePackages}"
+    # libamd_smi.so still exports rsmi_init, and its own call to it goes
+    # through the PLT. Once librocm_smi64 is loaded globally (torch's
+    # libtorch_hip needs it), that call binds to rocm_smi's copy, amdsmi's own
+    # state is never initialised, and enumeration returns no processors:
+    # torch.cuda.device_count() is then 0. Upstream links only the wheel's
+    # libamd_smi_python.so this way; do the same for the system library.
+    "-DCMAKE_SHARED_LINKER_FLAGS=-Wl,-Bsymbolic-functions"
   ];
 
   postInstall = ''
diff --git a/pkgs/development/rocm-modules/10/amdsmi/drm-struct-redefinition-fix.patch b/pkgs/development/rocm-modules/10/amdsmi/drm-struct-redefinition-fix.patch
deleted file mode 100644
index caf23edcef57..000000000000
--- a/pkgs/development/rocm-modules/10/amdsmi/drm-struct-redefinition-fix.patch
+++ /dev/null
@@ -1,35 +0,0 @@
-From b8b4a6bcfe35ba9539a120cfd16573123ddd9241 Mon Sep 17 00:00:00 2001
-From: "Sv. Lockal" <lockalsash@gmail.com>
-Date: Mon, 15 Dec 2025 03:46:35 +0800
-Subject: [PATCH] Fix compilation with libdrm-2.4.130
-
-Fix error: redefinition of 'struct drm_color_ctm_3x4'.
-
-drm_color_ctm_3x4 structure is now defined in https://github.com/torvalds/linux/commit/e5719e7f19009d4fbedf685fc22eec9cd8de154f#diff-4c51fb416ec7cc69566cd7b795ee57eb070aa1006ad65d6962081f039ffb2718
-
-As this structure is unused and not a part of amdsmi public interface,
-it is safe to remove it.
----
- include/amd_smi/impl/amdgpu_drm.h | 9 ---------
- 1 file changed, 9 deletions(-)
-
-diff --git a/include/amd_smi/impl/amdgpu_drm.h b/include/amd_smi/impl/amdgpu_drm.h
-index b56a5ac4b..0e483d13b 100644
---- a/include/amd_smi/impl/amdgpu_drm.h
-+++ b/include/amd_smi/impl/amdgpu_drm.h
-@@ -1625,15 +1625,6 @@ struct drm_amdgpu_info_uq_metadata {
- #define AMDGPU_FAMILY_GC_11_5_0			150 /* GC 11.5.0 */
- #define AMDGPU_FAMILY_GC_12_0_0			152 /* GC 12.0.0 */
- 
--/* FIXME wrong namespace! */
--struct drm_color_ctm_3x4 {
--	/*
--	 * Conversion matrix with 3x4 dimensions in S31.32 sign-magnitude
--	 * (not two's complement!) format.
--	 */
--	__u64 matrix[12];
--};
--
- #if defined(__cplusplus)
- }
- #endif
diff --git a/pkgs/development/rocm-modules/10/default.nix b/pkgs/development/rocm-modules/10/default.nix
index 834bdb6efef8..486046756902 100644
--- a/pkgs/development/rocm-modules/10/default.nix
+++ b/pkgs/development/rocm-modules/10/default.nix
@@ -12,6 +12,7 @@ let
     let
       inherit (self) llvm;
       origStdenv = stdenv;
+      pyPackages = python3Packages;
       rocmClangStdenv = llvm.rocmClangStdenv;
     in
     {
@@ -51,6 +52,10 @@ let
 
       rocminfo = self.callPackage ./rocminfo { stdenv = origStdenv; };
 
+      amdsmi = pyPackages.callPackage ./amdsmi {
+        inherit (self) rocmUpdateScript;
+      };
+
       rocm-docs-core = python3Packages.callPackage ../rocm-docs-core { };
 
       hipcc = self.callPackage ../hipcc { stdenv = origStdenv; };
