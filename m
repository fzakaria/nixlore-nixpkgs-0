From: "Ihar Hrachyshka" <ihar.hrachyshka@gmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 04/13] pdfium: fix cross
Date: Mon, 27 Apr 2026 04:31:48 +0000
Message-ID: <513864.patch.0113925afac2@nixpkgs.nixlore.dev>
In-Reply-To: <513864@nixpkgs.nixlore.dev>
References: <513864@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/513864/commits/0113925afac2f80badb30fc4e28ad033441673a5
X-GitHub-Login: booxter
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Assisted-by: Codex, gpt-5.4 xhigh
---
 .../pd/pdfium/clang-arm64-target.patch        | 15 ++++
 pkgs/by-name/pd/pdfium/cross-compile.patch    | 30 +++++++
 pkgs/by-name/pd/pdfium/package.nix            | 83 +++++++++++++++----
 3 files changed, 111 insertions(+), 17 deletions(-)
 create mode 100644 pkgs/by-name/pd/pdfium/clang-arm64-target.patch
 create mode 100644 pkgs/by-name/pd/pdfium/cross-compile.patch

diff --git a/pkgs/by-name/pd/pdfium/clang-arm64-target.patch b/pkgs/by-name/pd/pdfium/clang-arm64-target.patch
new file mode 100644
index 000000000000..db6d3529ec48
--- /dev/null
+++ b/pkgs/by-name/pd/pdfium/clang-arm64-target.patch
@@ -0,0 +1,15 @@
+diff --git a/build/config/compiler/BUILD.gn b/build/config/compiler/BUILD.gn
+index 58d3a1788e6d2..38f364c6b471d 100644
+--- a/build/config/compiler/BUILD.gn
++++ b/build/config/compiler/BUILD.gn
+@@ -1349,8 +1349,8 @@ config("compiler_cpu_abi") {
+       ]
+     } else if (current_cpu == "arm64") {
+       if (is_clang && !is_android && !is_fuchsia && !is_chromeos_device) {
+-        cflags += [ "--target=aarch64-linux-gnu" ]
+-        ldflags += [ "--target=aarch64-linux-gnu" ]
++        cflags += [ "--target=aarch64-unknown-linux-gnu" ]
++        ldflags += [ "--target=aarch64-unknown-linux-gnu" ]
+       }
+       if (target_os == "chromeos" && cros_target_cpu_arch != "" &&
+           is_a_target_toolchain) {
diff --git a/pkgs/by-name/pd/pdfium/cross-compile.patch b/pkgs/by-name/pd/pdfium/cross-compile.patch
new file mode 100644
index 000000000000..dfbfe9a69bbe
--- /dev/null
+++ b/pkgs/by-name/pd/pdfium/cross-compile.patch
@@ -0,0 +1,30 @@
+diff --git a/build/toolchain/linux/unbundle/BUILD.gn b/build/toolchain/linux/unbundle/BUILD.gn
+index a091491236bb1..d36fd4e652fbf 100644
+--- a/build/toolchain/linux/unbundle/BUILD.gn
++++ b/build/toolchain/linux/unbundle/BUILD.gn
+@@ -9,6 +9,7 @@ gcc_toolchain("default") {
+   cxx = getenv("CXX")
+   ar = getenv("AR")
+   nm = getenv("NM")
++  readelf = getenv("READELF")
+   ld = cxx
+
+   extra_cflags = getenv("CFLAGS")
+@@ -27,6 +28,7 @@ gcc_toolchain("host") {
+   cxx = getenv("BUILD_CXX")
+   ar = getenv("BUILD_AR")
+   nm = getenv("BUILD_NM")
++  readelf = getenv("BUILD_READELF")
+   ld = cxx
+
+   extra_cflags = getenv("BUILD_CFLAGS")
+@@ -35,7 +37,7 @@ gcc_toolchain("host") {
+   extra_ldflags = getenv("BUILD_LDFLAGS")
+
+   toolchain_args = {
+-    current_cpu = current_cpu
+-    current_os = current_os
++    current_cpu = host_cpu
++    current_os = host_os
+   }
+ }
diff --git a/pkgs/by-name/pd/pdfium/package.nix b/pkgs/by-name/pd/pdfium/package.nix
index 8639ed396052..4e62201792df 100644
--- a/pkgs/by-name/pd/pdfium/package.nix
+++ b/pkgs/by-name/pd/pdfium/package.nix
@@ -1,5 +1,9 @@
 {
+  buildPackages,
   lib,
+  pkgsBuildBuild,
+  pkgsBuildHost,
+  pkgsCross,
   pdfium,
   stdenv,
   fetchurl,
@@ -18,8 +22,6 @@
   llvmPackages,
   ninja,
   openjpeg,
-  pkg-config,
-  python3,
   symlinkJoin,
   xcodebuild,
   zlib,
@@ -34,6 +36,10 @@ let
   chromiumSrcRef = "refs/branch-heads/${version}";
 
   canRunTests = stdenv.buildPlatform.canExecute stdenv.hostPlatform;
+  canCrossTest =
+    stdenv.buildPlatform == stdenv.hostPlatform
+    && stdenv.hostPlatform.isLinux
+    && stdenv.hostPlatform.isx86_64;
 
   gclientDeps = gclient2nix.importGclientDeps (
     {
@@ -130,6 +136,20 @@ let
       "//build/toolchain/mac:clang_${chromiumCpu stdenv.hostPlatform}"
     else
       throw "unsupported platform for pdfium";
+  chromiumHostToolchain =
+    if stdenv.hostPlatform.isLinux && stdenv.buildPlatform != stdenv.hostPlatform then
+      "//build/toolchain/linux/unbundle:host"
+    else
+      chromiumToolchain;
+  chromiumOs =
+    platform:
+    if platform.isLinux then
+      "linux"
+    else if platform.isDarwin then
+      "mac"
+    else
+      throw "unsupported OS for pdfium";
+  buildToolStdenv = buildPackages.stdenv;
   clangMajor = builtins.head (lib.splitVersion (lib.getVersion stdenv.cc.cc));
 
   chromiumClang = symlinkJoin {
@@ -194,6 +214,10 @@ stdenv.mkDerivation (finalAttrs: {
     ./use-system-libcxx-hardening.patch
     # Keep thin archives linkable when Linux Clang builds use the system linker.
     ./thin-archive-no-lld.patch
+    # Fix Chromium's Linux unbundle cross toolchain on nixpkgs.
+    ./cross-compile.patch
+    # Use the full GNU target triple expected by nixpkgs' cross Clang wrapper.
+    ./clang-arm64-target.patch
     # Let Chromium's pkg-config helper run on non-Linux hosts.
     ./pkg-config-non-linux.patch
     # Keep /nix/store paths out of the macOS SDK sysroot rewrite.
@@ -207,8 +231,13 @@ stdenv.mkDerivation (finalAttrs: {
     gclient2nix.gclientUnpackHook
     gn
     ninja
-    pkg-config
-    python3
+    pkgsBuildHost.pkg-config
+    buildPackages.python3
+  ]
+  ++ lib.optionals (stdenv.hostPlatform.isLinux && stdenv.buildPlatform != stdenv.hostPlatform) [
+    # host_pkg_config points at the build-side wrapper, so it must be part of
+    # the environment for its setup hook to populate build-side search paths.
+    pkgsBuildBuild.pkg-config
   ]
   ++ lib.optionals stdenv.hostPlatform.isDarwin [
     xcodebuild
@@ -260,14 +289,18 @@ stdenv.mkDerivation (finalAttrs: {
     tar -xzf ${testFontsBundle} -C third_party/test_fonts
   '';
 
-  preConfigure = lib.optionalString stdenv.hostPlatform.isLinux ''
-    # Chromium's unbundle host toolchain reads BUILD_* directly from the
-    # environment rather than discovering the wrappers itself.
-    export BUILD_CC="$CC"
-    export BUILD_CXX="$CXX"
-    export BUILD_AR="$AR"
-    export BUILD_NM="$NM"
-  '';
+  preConfigure =
+    lib.optionalString (stdenv.hostPlatform.isLinux && stdenv.buildPlatform != stdenv.hostPlatform)
+      ''
+        # Chromium's unbundle host toolchain reads BUILD_* directly from the
+        # environment rather than discovering the wrappers itself.
+        export READELF="${lib.getExe' stdenv.cc.bintools "${stdenv.cc.targetPrefix}readelf"}"
+        export BUILD_CC="${lib.getExe' buildToolStdenv.cc "cc"}"
+        export BUILD_CXX="${lib.getExe' buildToolStdenv.cc "c++"}"
+        export BUILD_AR="${lib.getExe' buildToolStdenv.cc.bintools "ar"}"
+        export BUILD_NM="${lib.getExe' buildToolStdenv.cc.bintools "nm"}"
+        export BUILD_READELF="${lib.getExe' buildToolStdenv.cc.bintools "readelf"}"
+      '';
 
   gnFlags = [
     # Build a release-style shared library rather than GN's default
@@ -278,7 +311,7 @@ stdenv.mkDerivation (finalAttrs: {
     # Linux, unbundle expects host_toolchain to be the same :default toolchain;
     # only cross builds switch it to :host for build-machine tools.
     "custom_toolchain=\"${chromiumToolchain}\""
-    "host_toolchain=\"${chromiumToolchain}\""
+    "host_toolchain=\"${chromiumHostToolchain}\""
 
     # Upstream's PDFium checkout defaults to Chromium sysroots and in-tree
     # libc++, neither of which exists in this minimal nixpkgs build.
@@ -306,6 +339,18 @@ stdenv.mkDerivation (finalAttrs: {
     "use_system_zlib=true"
     "use_system_harfbuzz=true"
   ]
+  ++ lib.optionals (stdenv.hostPlatform.isLinux && stdenv.buildPlatform != stdenv.hostPlatform) [
+    # GN otherwise infers these from the build machine instead of the target.
+    "host_cpu=\"${chromiumCpu stdenv.buildPlatform}\""
+    "host_os=\"${chromiumOs stdenv.buildPlatform}\""
+    "target_cpu=\"${chromiumCpu stdenv.hostPlatform}\""
+    "target_os=\"${chromiumOs stdenv.hostPlatform}\""
+
+    # Chromium's pkg-config helper needs explicit build-side and target-side
+    # wrappers when cross-compiling with the unbundle toolchain.
+    "host_pkg_config=\"${pkgsBuildBuild.pkg-config}/bin/pkg-config\""
+    "pkg_config=\"${pkgsBuildHost.pkg-config}/bin/${stdenv.cc.targetPrefix}pkg-config\""
+  ]
   ++ lib.optionals stdenv.hostPlatform.isDarwin [
     # Match the deployment target used by nixpkgs' Darwin libraries.
     "mac_deployment_target=\"${stdenv.hostPlatform.darwinMinVersion}\""
@@ -378,11 +423,15 @@ stdenv.mkDerivation (finalAttrs: {
         versionInfo.patch
       ]
     );
-    tests = lib.optionalAttrs stdenv.hostPlatform.isLinux {
-      clang = pdfium.override {
-        stdenv = llvmPackages.stdenv;
+    tests =
+      lib.optionalAttrs stdenv.hostPlatform.isLinux {
+        clang = pdfium.override {
+          stdenv = llvmPackages.stdenv;
+        };
+      }
+      // lib.optionalAttrs canCrossTest {
+        cross = pkgsCross.aarch64-multiplatform.pdfium;
       };
-    };
   };
 
   meta = {
