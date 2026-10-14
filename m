From: "randomizedcoder dave.seddon.ca@gmail.com" <dave.seddon.ca@gmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 07/36] rocmPackages.amdsmi: adapt to 27.0.0 ABI
Date: Wed, 14 Oct 2026 04:43:54 +0000
Message-ID: <573885.patch.c6c3a29a5a2b@nixpkgs.nixlore.dev>
In-Reply-To: <573885@nixpkgs.nixlore.dev>
References: <573885@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/573885/commits/c6c3a29a5a2bc5982d319e23be5b1509047285aa
X-GitHub-Login: randomizedcoder
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

amdsmi 27.0.0 (SONAME libamd_smi.so.27) requires libnl-3/libnl-genl-3 and
libmnl; add them and rebase drm-struct-redefinition-fix.patch.

py-interface/CMakeLists.txt now FATAL_ERRORs at configure time if it cannot
locate a system python3 (it probes /usr/bin/python3 and
/usr/libexec/platform-python, neither in the sandbox) unless
AMDSMI_SYSTEM_PYTHON_SITELIB is set. The install it guards is DESTDIR-gated
(nix uses CMAKE_INSTALL_PREFIX) and thus skipped anyway, so pass nix's
sitePackages to satisfy the guard.

Assisted-by: Claude Code (Claude Opus 4.8, Claude Fable 5.1)
---
 .../rocm-modules/amdsmi/default.nix           | 41 ++++++++++++-------
 .../drm-mode-remove-color-ctm-3x4.patch       | 37 +++++++++++++++++
 .../amdsmi/drm-struct-redefinition-fix.patch  | 35 ----------------
 3 files changed, 64 insertions(+), 49 deletions(-)
 create mode 100644 pkgs/development/rocm-modules/amdsmi/drm-mode-remove-color-ctm-3x4.patch
 delete mode 100644 pkgs/development/rocm-modules/amdsmi/drm-struct-redefinition-fix.patch

diff --git a/pkgs/development/rocm-modules/amdsmi/default.nix b/pkgs/development/rocm-modules/amdsmi/default.nix
index d483dde8b6e8..c30523b26484 100644
--- a/pkgs/development/rocm-modules/amdsmi/default.nix
+++ b/pkgs/development/rocm-modules/amdsmi/default.nix
@@ -6,42 +6,42 @@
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
+    # amdsmi 27 pins esmi commit d494a319 = tag esmi_pkg_ver-5.2.1.1
+    tag = "esmi_pkg_ver-5.2.1.1";
+    hash = "sha256-StSYzyIujaH8UJIRpfJC0lf+oVT9fWflJgQONvRqu70=";
   };
 in
 stdenv.mkDerivation (finalAttrs: {
   pname = "amdsmi";
-  version = "7.2.4";
+  version = "10.1.0";
   src = fetchFromGitHub {
     owner = "ROCm";
     repo = "rocm-systems";
-    tag = "rocm-${finalAttrs.version}";
+    tag = "therock-${lib.versions.majorMinor finalAttrs.version}";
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
+    # Provide esmi_ib_library locally so CMake's FetchContent branch
+    # (if NOT EXISTS esmi_ib_library/src/e_smi.c) is never taken. The source has
+    # no .git, so the pin-hash check is skipped and CMake copies amd_hsmp.h itself.
     cp -rf --no-preserve=mode ${esmi_ib_src} ./esmi_ib_library
     mkdir -p ./esmi_ib_library/include/asm
     cp ./include/amd_smi/impl/amd_hsmp.h ./esmi_ib_library/include/asm/amd_hsmp.h
@@ -49,8 +49,8 @@ stdenv.mkDerivation (finalAttrs: {
 
   patches = [
     # Fix error: redefinition of 'struct drm_color_ctm_3x4'
-    # https://github.com/ROCm/amdsmi/pull/165
-    ./drm-struct-redefinition-fix.patch
+    # Based on https://github.com/ROCm/amdsmi/pull/165
+    ./drm-mode-remove-color-ctm-3x4.patch
   ];
 
   nativeBuildInputs = [
@@ -58,10 +58,13 @@ stdenv.mkDerivation (finalAttrs: {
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
@@ -70,6 +73,16 @@ stdenv.mkDerivation (finalAttrs: {
     "-DCMAKE_INSTALL_BINDIR=bin"
     "-DCMAKE_INSTALL_LIBDIR=lib"
     "-DCMAKE_INSTALL_INCLUDEDIR=include"
+    # amdsmi's py-interface/CMakeLists.txt FATAL_ERRORs at
+    # configure time if it cannot locate a system python3 (it probes
+    # /usr/bin/python3 and /usr/libexec/platform-python, neither of which exists
+    # in the sandbox) unless AMDSMI_SYSTEM_PYTHON_SITELIB is set explicitly. The
+    # actual site-packages install it guards is DESTDIR-gated (nix uses
+    # CMAKE_INSTALL_PREFIX, not DESTDIR) and thus skipped; the module is always
+    # staged under share/amd_smi, which the postInstall symlink below exposes on
+    # sys.path. So this value only satisfies the guard — point it at nix's
+    # sitePackages for correctness.
+    "-DAMDSMI_SYSTEM_PYTHON_SITELIB=${placeholder "out"}/${python.sitePackages}"
   ];
 
   postInstall = ''
diff --git a/pkgs/development/rocm-modules/amdsmi/drm-mode-remove-color-ctm-3x4.patch b/pkgs/development/rocm-modules/amdsmi/drm-mode-remove-color-ctm-3x4.patch
new file mode 100644
index 000000000000..436220c6f040
--- /dev/null
+++ b/pkgs/development/rocm-modules/amdsmi/drm-mode-remove-color-ctm-3x4.patch
@@ -0,0 +1,37 @@
+From: randomizedcoder <dave.seddon.ca@gmail.com>
+Subject: [PATCH] libdrm: drop bundled struct drm_color_ctm_3x4
+
+Recent kernel/libdrm headers define struct drm_color_ctm_3x4, so the copy in
+amdsmi's bundled include/libdrm/drm_mode.h fails with "redefinition of
+'struct drm_color_ctm_3x4'". The struct is unused and not part of the amdsmi
+public interface.
+
+Same fix as https://github.com/ROCm/amdsmi/pull/165, redone for ROCm 10,
+where the bundled header moved from include/amd_smi/impl/amdgpu_drm.h to
+include/libdrm/drm_mode.h.
+---
+ include/libdrm/drm_mode.h | 14 --------------
+ 1 file changed, 14 deletions(-)
+--- a/include/libdrm/drm_mode.h
++++ b/include/libdrm/drm_mode.h
+@@ -825,20 +825,6 @@
+   __u64 matrix[9];
+ };
+ 
+-struct drm_color_ctm_3x4 {
+-  /*
+-   * Conversion matrix with 3x4 dimensions in S31.32 sign-magnitude
+-   * (not two's complement!) format.
+-   *
+-   * out   matrix          in
+-   * |R|   |0  1  2  3 |   | R |
+-   * |G| = |4  5  6  7 | x | G |
+-   * |B|   |8  9  10 11|   | B |
+-   *                       |1.0|
+-   */
+-  __u64 matrix[12];
+-};
+-
+ struct drm_color_lut {
+   /*
+    * Values are mapped linearly to 0.0 - 1.0 range, with 0x0 == 0.0 and
diff --git a/pkgs/development/rocm-modules/amdsmi/drm-struct-redefinition-fix.patch b/pkgs/development/rocm-modules/amdsmi/drm-struct-redefinition-fix.patch
deleted file mode 100644
index caf23edcef57..000000000000
--- a/pkgs/development/rocm-modules/amdsmi/drm-struct-redefinition-fix.patch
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
