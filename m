From: "Alessio Caiazza" <code.git@caiazza.info>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] rust/hooks: remap build dir to /build on Darwin
Date: Thu, 10 Sep 2026 18:40:42 +0000
Message-ID: <561970.patch.d177f79145f4@nixpkgs.nixlore.dev>
In-Reply-To: <561970@nixpkgs.nixlore.dev>
References: <561970@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/561970/commits/d177f79145f4fbae9f64746eea9a7ffc72d15f53
X-GitHub-Login: nolith
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

On Linux the sandbox bind-mounts the build directory to /build, so the
absolute paths rustc embeds for vendored dependencies (panic locations,
debug info) are stable. On Darwin there is no mount namespace and
NIX_BUILD_TOP is /nix/var/nix/builds/nix-<pid>-<random>, different for
every build, so no buildRustPackage with dependencies is reproducible:
`nix build --rebuild` of hexyl fails with 745865 bytes differing.

Add a small setup hook that appends
`--remap-path-prefix=$NIX_BUILD_TOP=/build` to NIX_RUSTFLAGS, and have
cargoSetupHook propagate it when the build platform is Darwin. The
resulting vendor paths match the ones produced on Linux byte for byte.

NIX_RUSTFLAGS is used rather than RUSTFLAGS because cargo ignores the
`target.<triple>.rustflags` from .cargo/config.toml (where
cargoSetupHook puts -Cforce-frame-pointers=yes) whenever RUSTFLAGS is
set in the environment. NIX_RUSTFLAGS is consumed by the rustc wrapper
after cargo, so it composes with per-package RUSTFLAGS.

The gate is buildPlatform because the leaked path exists on the machine
running rustc. It is evaluated in Nix rather than in the shell so that
the hook derivations, and hence every Rust package, keep the same store
paths on Linux builders.

A test in tests.rust-hooks guards the propagation: the flag must be
present in NIX_RUSTFLAGS on Darwin and absent on Linux. The attribute
exists on every platform so that Hydra, which discovers jobs from a
Linux evaluation, schedules it.

Assisted-by: OpenCode (Anthropic Claude Fable 5.1)
---
 pkgs/build-support/rust/hooks/default.nix     | 12 +++++++
 .../rust/hooks/rust-remap-build-dir-hook.sh   | 13 ++++++++
 .../build-support/rust/hooks/test/default.nix | 31 +++++++++++++++++++
 3 files changed, 56 insertions(+)
 create mode 100644 pkgs/build-support/rust/hooks/rust-remap-build-dir-hook.sh

diff --git a/pkgs/build-support/rust/hooks/default.nix b/pkgs/build-support/rust/hooks/default.nix
index 7c8c846e3109..42697eeef911 100644
--- a/pkgs/build-support/rust/hooks/default.nix
+++ b/pkgs/build-support/rust/hooks/default.nix
@@ -16,6 +16,14 @@
   tests,
   pkgsCross,
 }:
+let
+  # See the comment in the hook. Only needed where the builder does not
+  # provide a stable build directory, i.e. on Darwin.
+  rustRemapBuildDirHook = makeSetupHook {
+    name = "rust-remap-build-dir-hook.sh";
+    meta.license = lib.licenses.mit;
+  } ./rust-remap-build-dir-hook.sh;
+in
 {
   cargoBuildHook = makeSetupHook {
     name = "cargo-build-hook.sh";
@@ -75,6 +83,9 @@
 
   cargoSetupHook = makeSetupHook {
     name = "cargo-setup-hook.sh";
+    # The build directory is a property of the machine running rustc, hence
+    # buildPlatform rather than hostPlatform.
+    propagatedBuildInputs = lib.optionals stdenv.buildPlatform.isDarwin [ rustRemapBuildDirHook ];
     substitutions = {
       defaultConfig = ../fetchcargo-default-config.toml;
 
@@ -108,6 +119,7 @@
       test = tests.rust-hooks.cargoSetupHook;
       ${if stdenv.hostPlatform.isLinux then "testCross" else null} =
         pkgsCross.riscv64.tests.rust-hooks.cargoSetupHook;
+      testRemapBuildDir = tests.rust-hooks.cargoSetupHookRemapBuildDir;
     };
     meta.license = lib.licenses.mit;
   } ./cargo-setup-hook.sh;
diff --git a/pkgs/build-support/rust/hooks/rust-remap-build-dir-hook.sh b/pkgs/build-support/rust/hooks/rust-remap-build-dir-hook.sh
new file mode 100644
index 000000000000..9a2de4e43378
--- /dev/null
+++ b/pkgs/build-support/rust/hooks/rust-remap-build-dir-hook.sh
@@ -0,0 +1,13 @@
+# shellcheck shell=bash
+
+# Nix on Darwin does not bind-mount the build directory to /build like the
+# Linux sandbox does, so $NIX_BUILD_TOP is a random path that rustc would embed
+# in the panic locations and debug info of vendored dependencies, making the
+# output irreproducible. Remap it to /build to match the Linux layout.
+#
+# NIX_RUSTFLAGS is consumed by the rustc wrapper and is used instead of
+# RUSTFLAGS because the latter would make cargo ignore the
+# `target.<triple>.rustflags` written to .cargo/config.toml by cargoSetupHook.
+if [ -n "${NIX_BUILD_TOP-}" ]; then
+    export NIX_RUSTFLAGS+=" --remap-path-prefix=$NIX_BUILD_TOP=/build"
+fi
diff --git a/pkgs/build-support/rust/hooks/test/default.nix b/pkgs/build-support/rust/hooks/test/default.nix
index 505c3edd577a..5084f98ce046 100644
--- a/pkgs/build-support/rust/hooks/test/default.nix
+++ b/pkgs/build-support/rust/hooks/test/default.nix
@@ -26,6 +26,37 @@
     '';
   };
 
+  # cargoSetupHook propagates rustRemapBuildDirHook on Darwin builders only.
+  # This guards the wiring in both directions: the flag must be present on
+  # Darwin and absent on Linux, where the build directory is already /build.
+  cargoSetupHookRemapBuildDir = stdenv.mkDerivation {
+    name = "test-cargoSetupHook-remap-build-dir";
+    src = ./example-rust-project;
+    cargoVendorDir = "hello";
+    nativeBuildInputs = [
+      rustPlatform.cargoSetupHook
+      cargo
+    ];
+    buildPhase = ''
+      runHook preBuild
+      remapFlag="--remap-path-prefix=$NIX_BUILD_TOP=/build"
+      ${
+        if stdenv.buildPlatform.isDarwin then
+          ''[[ "$NIX_RUSTFLAGS" == *"$remapFlag"* ]]''
+        else
+          ''[[ "''${NIX_RUSTFLAGS-}" != *"$remapFlag"* ]]''
+      }
+      cargo build --profile release --target ${stdenv.hostPlatform.rust.rustcTarget}
+      runHook postBuild
+    '';
+    installPhase = ''
+      runHook preInstall
+      mkdir -p $out/bin
+      mv target/${stdenv.hostPlatform.rust.cargoShortTarget}/release/hello $out/bin/
+      runHook postInstall
+    '';
+  };
+
   cargoBuildHook = stdenv.mkDerivation {
     name = "test-cargoBuildHook";
     src = ./example-rust-project;
