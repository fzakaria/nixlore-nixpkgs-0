From: "ThinkChaos" <ThinkChaos@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/4] rust: add x86_64-uefi target platform
Date: Tue, 03 Mar 2026 02:26:08 +0000
Message-ID: <496059.patch.8138553f2879@nixpkgs.nixlore.dev>
In-Reply-To: <496059@nixpkgs.nixlore.dev>
References: <496059@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/496059/commits/8138553f2879ffbaea7af90412d0096599171d8d
X-GitHub-Login: ThinkChaos
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 doc/languages-frameworks/rust.section.md       |  2 +-
 .../build-support/bintools-wrapper/default.nix |  5 ++---
 pkgs/build-support/rust/lib/default.nix        |  8 +++++++-
 pkgs/by-name/ca/cargo-auditable/builder.nix    |  6 ++++--
 pkgs/development/compilers/rust/binary.nix     |  7 +++++--
 pkgs/development/compilers/rust/rustc.nix      | 18 ++++++++++++++++--
 6 files changed, 35 insertions(+), 11 deletions(-)

diff --git a/doc/languages-frameworks/rust.section.md b/doc/languages-frameworks/rust.section.md
index 48c395f482d0..8f74466615ec 100644
--- a/doc/languages-frameworks/rust.section.md
+++ b/doc/languages-frameworks/rust.section.md
@@ -280,7 +280,7 @@ where they are known to differ. But there are ways to customize the argument:
    Note that some tools like Cargo and some crates like `cc` make use of the
    file name of the target JSON.  Therefore, do not use
    `./path/to/target-spec.json` directly, because it will be renamed by Nix.
-   Instead, place it a directory and use `"${./path/to/dir}/target-spec.json"`.
+   Instead, place it in a directory and use `"${./path/to/dir}/target-spec.json"`.
    The directory should contain only this one file, to avoid unrelated changes
    causing unnecessary rebuilds.
 
diff --git a/pkgs/build-support/bintools-wrapper/default.nix b/pkgs/build-support/bintools-wrapper/default.nix
index 69dc6afc9f93..2b74e20ec173 100644
--- a/pkgs/build-support/bintools-wrapper/default.nix
+++ b/pkgs/build-support/bintools-wrapper/default.nix
@@ -80,7 +80,6 @@ let
     optionalAttrs
     optionals
     optionalString
-    platforms
     removePrefix
     replaceStrings
     ;
@@ -257,7 +256,7 @@ stdenvNoCC.mkDerivation {
   # Create symlinks for rest of the binaries.
   + ''
     for binary in objdump objcopy size strings as ar nm gprof dwp c++filt addr2line \
-        ranlib readelf elfedit dlltool dllwrap windmc windres; do
+        ranlib readelf elfedit lld lld-link wasm-ld dlltool dllwrap windmc windres; do
       if [ -e $ldPath/${targetPrefix}''${binary}${exeSuffix} ]; then
         ln -s $ldPath/${targetPrefix}''${binary}${exeSuffix} $out/bin/${targetPrefix}''${binary}${exeSuffix}
       fi
@@ -381,7 +380,7 @@ stdenvNoCC.mkDerivation {
       hardening_unsupported_flags+=" pic"
     ''
 
-    + optionalString (targetPlatform.isAvr || targetPlatform.isWindows) ''
+    + optionalString (targetPlatform.isAvr || targetPlatform.isPE) ''
       hardening_unsupported_flags+=" relro bindnow"
     ''
 
diff --git a/pkgs/build-support/rust/lib/default.nix b/pkgs/build-support/rust/lib/default.nix
index e492d03e3026..f8322dd2271e 100644
--- a/pkgs/build-support/rust/lib/default.nix
+++ b/pkgs/build-support/rust/lib/default.nix
@@ -28,6 +28,12 @@
       # a targetPlatform to them).
       ccForTarget = "${pkgsTargetTarget.stdenv.cc}/bin/${pkgsTargetTarget.stdenv.cc.targetPrefix}cc";
       cxxForTarget = "${pkgsTargetTarget.stdenv.cc}/bin/${pkgsTargetTarget.stdenv.cc.targetPrefix}c++";
+      linkerForTarget =
+        if stdenv.targetPlatform.isUefi then
+          # UEFI linking uses Windows-style arguments (/arg, not -arg) which our cc wrapper doesn't support
+          "${pkgsTargetTarget.stdenv.cc.targetPrefix}lld-link"
+        else
+          ccForTarget;
 
       rustBuildPlatform = stdenv.buildPlatform.rust.rustcTarget;
       rustBuildPlatformSpec = stdenv.buildPlatform.rust.rustcTargetSpec;
@@ -77,7 +83,7 @@
       + lib.optionalString (rustTargetPlatform != rustHostPlatform) ''
         "CC_${stdenv.targetPlatform.rust.cargoEnvVarTarget}=${ccForTarget}" \
         "CXX_${stdenv.targetPlatform.rust.cargoEnvVarTarget}=${cxxForTarget}" \
-        "CARGO_TARGET_${stdenv.targetPlatform.rust.cargoEnvVarTarget}_LINKER=${ccForTarget}" \
+        "CARGO_TARGET_${stdenv.targetPlatform.rust.cargoEnvVarTarget}_LINKER=${linkerForTarget}" \
       '';
     };
 }
diff --git a/pkgs/by-name/ca/cargo-auditable/builder.nix b/pkgs/by-name/ca/cargo-auditable/builder.nix
index 80cc950c20e3..ac5a49cd256c 100644
--- a/pkgs/by-name/ca/cargo-auditable/builder.nix
+++ b/pkgs/by-name/ca/cargo-auditable/builder.nix
@@ -15,7 +15,6 @@ lib.extendMkDerivation {
       pname ? "cargo-auditable",
       auditable ? true,
       hash ? "",
-      cargoHash ? "",
       passthru ? { },
       ...
     }:
@@ -66,7 +65,10 @@ lib.extendMkDerivation {
             asl20
           ];
         maintainers = with lib.maintainers; [ RossSmyth ];
-        broken = stdenv.hostPlatform != stdenv.buildPlatform;
+        broken =
+          stdenv.hostPlatform != stdenv.buildPlatform
+          # The driver assumes Unix-style arguments (-arg) and UEFI linkage uses Windows-style arguments (/arg)
+          || stdenv.targetPlatform.isUefi;
       };
     };
 }
diff --git a/pkgs/development/compilers/rust/binary.nix b/pkgs/development/compilers/rust/binary.nix
index ecbb2932eea9..0445a09008de 100644
--- a/pkgs/development/compilers/rust/binary.nix
+++ b/pkgs/development/compilers/rust/binary.nix
@@ -97,7 +97,9 @@ rec {
     passthru = rec {
       targetPlatformsWithHostTools = [
         # Platforms with host tools from
-        # https://doc.rust-lang.org/nightly/rustc/platform-support.html
+        # https://doc.rust-lang.org/nightly/rustc/platform-support.html#tier-1-with-host-tools
+        # https://doc.rust-lang.org/nightly/rustc/platform-support.html#tier-2-with-host-tools
+        # "x86_64-darwin" # platform deprecated in nixpkgs
         "aarch64-darwin"
         "i686-freebsd"
         "x86_64-freebsd"
@@ -125,7 +127,7 @@ rec {
       ];
       targetPlatforms = targetPlatformsWithHostTools ++ [
         # Platforms without host tools from
-        # https://doc.rust-lang.org/nightly/rustc/platform-support.html
+        # https://doc.rust-lang.org/nightly/rustc/platform-support.html#tier-2-without-host-tools
         "armv5tel-linux"
         "armv7a-linux"
         "m68k-linux"
@@ -140,6 +142,7 @@ rec {
         "riscv32-none"
         "x86_64-redox"
         "wasm32-wasip1"
+        "x86_64-uefi"
       ];
       badTargetPlatforms = [
         # Rust is currently unable to target the n32 ABI
diff --git a/pkgs/development/compilers/rust/rustc.nix b/pkgs/development/compilers/rust/rustc.nix
index 3a4a444f760f..8d3326f36d74 100644
--- a/pkgs/development/compilers/rust/rustc.nix
+++ b/pkgs/development/compilers/rust/rustc.nix
@@ -11,7 +11,6 @@
   llvmSharedForHost,
   llvmSharedForTarget,
   llvmPackages,
-  runCommandLocal,
   fetchurl,
   file,
   python3,
@@ -115,7 +114,22 @@ stdenv.mkDerivation (finalAttrs: {
         # https://github.com/rust-lang/rust/issues/163272
         # Default in built rustc is patched, still need to override the one from the unpatched prebuilt binaries
         RUST_MIN_STACK = 17 * 1024 * 1024;
-      };
+      }
+  // lib.optionalAttrs stdenv.targetPlatform.isUefi {
+    # Workaround for:
+    # > warning: compiler_builtins@0.1.160: Warning: supplying the --target x86_64-unknown-windows-gnu != x86_64-unknown-uefi argument to a nix-wrapped
+    # > compiler may not work correctly - cc-wrapper is currently not designed with multi-target compilers in mind. You may want to use an un-wrapped compiler instead.
+    #
+    # This happens due to a Rust workaround for legacy LLVM not having UEFI targets:
+    # https://github.com/rust-lang/cc-rs/blob/0882deacc8d3a29237fcc73d86af1782b5a91a2d/src/target/llvm.rs#L32-L55
+    # called by https://github.com/rust-lang/cc-rs/blob/0882deacc8d3a29237fcc73d86af1782b5a91a2d/src/lib.rs#L2854-L2856
+    #
+    # It's ok to ignore because these targets are the same, just historically named differently.
+    #
+    # A Rust fix is pending (since 2024):
+    # https://github.com/rust-lang/rust/pull/132570
+    NIX_CC_WRAPPER_SUPPRESS_TARGET_WARNING = "1";
+  };
 
   # We need rust to build rust. If we don't provide it, configure will try to download it.
   # Reference: https://github.com/rust-lang/rust/blob/master/src/bootstrap/configure.py
