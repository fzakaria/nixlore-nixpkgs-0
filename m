From: "Josh Hoffer" <jhoffer@sansorgan.es>
To: nixpkgs@nixlore.dev
Subject: [PATCH 2/2] kani: allow overriding the rust toolchain
Date: Thu, 03 Dec 2026 03:37:23 +0000
Message-ID: <596902.patch.8292415e1e64@nixpkgs.nixlore.dev>
In-Reply-To: <596902@nixpkgs.nixlore.dev>
References: <596902@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/596902/commits/8292415e1e643dd164cc34bbb6e4c5dbf88bb356
X-GitHub-Login: Princemachiavelli
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

kaniRustToolchain takes a rustup-style toolchain, such as the nightly Kani
pins from rust-overlay. It defaults to nixpkgs' rustc 1.100 laid out the
same way (toolchain.nix), so stable and nightly builds share one path.

The patches are for stable rustc; with Kani's pinned nightly, override
them with `patches = [ ]`.

Also: vendor std's dependencies in postPatch instead of a custom
cargoDeps, honour $NIX_BUILD_CORES in the custom buildPhase, and install
kani-cov as Kani's release bundle does.

Assisted-by: Claude Code (claude-opus-5-5)
---
 pkgs/by-name/ka/kani/package.nix   | 84 ++++++++++++------------------
 pkgs/by-name/ka/kani/tests.nix     |  6 +--
 pkgs/by-name/ka/kani/toolchain.nix | 29 +++++++++++
 3 files changed, 66 insertions(+), 53 deletions(-)
 create mode 100644 pkgs/by-name/ka/kani/toolchain.nix

diff --git a/pkgs/by-name/ka/kani/package.nix b/pkgs/by-name/ka/kani/package.nix
index 408034976532..af2f9b06c5ed 100644
--- a/pkgs/by-name/ka/kani/package.nix
+++ b/pkgs/by-name/ka/kani/package.nix
@@ -4,7 +4,6 @@
   rustPackages_1_100,
   fetchFromGitHub,
   fetchpatch,
-  symlinkJoin,
   linkFarm,
   makeWrapper,
   cbmc,
@@ -12,55 +11,46 @@
   versionCheckHook,
   callPackage,
   writeShellScriptBin,
+  makeRustPlatform,
+  # Or the nightly Kani pins, with rust-src and rustc-dev (e.g. from rust-overlay).
+  kaniRustToolchain ? callPackage ./toolchain.nix { rustPackages = rustPackages_1_100; },
 }:
 
 let
+  rustPlatform = makeRustPlatform {
+    rustc = kaniRustToolchain;
+    cargo = kaniRustToolchain;
+  };
+
   # goto-cc preprocesses Kani's C library by running the program `gcc` from PATH: CBMC defaults to
   # `gcc` for `goto-cc`, and Kani does not pass `--native-compiler`. The Darwin stdenv provides only
   # clang (`cc`, `clang`), so this shim runs stdenv's C compiler under the name `gcc`.
   gccShim = writeShellScriptBin "gcc" ''
     exec ${stdenv.cc}/bin/cc "$@"
   '';
-
-  # kani-compiler uses rustc's internal APIs, so it builds only against the rustc of the nightly
-  # that Kani pins in rust-toolchain.toml, or a stable rustc branched just after it. This Kani pins
-  # nightly-2026-09-25, and rustc 1.100 branched on 2026-09-26. Update rustc and Kani together.
-  inherit (rustPackages_1_100) rustPlatform rustc cargo;
-
-  # What Kani's release bundle calls `toolchain/`: the rustc whose librustc_driver kani-compiler
-  # links, its cargo, and the standard library sources that Kani recompiles with `-Z build-std`.
-  toolchain = symlinkJoin {
-    name = "kani-rust-toolchain-${rustc.version}";
-    paths = [
-      rustc.unwrapped
-      cargo
-    ];
-    postBuild = ''
-      mkdir -p $out/lib/rustlib/src/rust
-      ln -s ${rustPlatform.rustLibSrc} $out/lib/rustlib/src/rust/library
-    '';
-  };
 in
 rustPlatform.buildRustPackage (finalAttrs: {
   pname = "kani";
-  # The last commit before Kani moved to a rustc 1.101 nightly. No release builds with rustc 1.100:
-  # 0.68.0 pins nightly-2026-08-21.
+  # The last commit before Kani moved to a rustc 1.101 nightly. Kani builds only with the nightly
+  # it pins or the stable rustc branched just after it, so update rustc and Kani together.
   version = "0.68.0-unstable-2026-10-12";
 
   src = fetchFromGitHub {
     owner = "model-checking";
     repo = "kani";
     rev = "a52785a9c3ca12cbf2512dc651440b627ce8792a";
+    hash = "sha256-LYFs3jTJU+3/TLB7Cirqa55jFGXaH5a5B98UwY87LpY=";
     # For the `charon` submodule: only the `llbc` feature (off) uses it, but it is a workspace
     # member, so cargo reads its manifest.
     fetchSubmodules = true;
-    hash = "sha256-LYFs3jTJU+3/TLB7Cirqa55jFGXaH5a5B98UwY87LpY=";
   };
 
+  cargoHash = "sha256-m292+dae7gUYmP2QUzJl/RtfMSbLEJIWT2F4AwbkfZA=";
+
+  # For stable rustc only: with Kani's pinned nightly, set `patches = [ ]`.
   patches = [
-    # rustc 1.100 keeps `use a::{b, c}` as one HIR item with a tree of imports
-    # (rust-lang/rust#161349), which Kani's nightly-2026-09-25 predates. This is the part of the
-    # next toolchain upgrade that adapts to it; the rest of that commit needs a newer rustc.
+    # Backported from Kani: rustc 1.100 groups `use a::{b, c}` into one HIR item
+    # (rust-lang/rust#161349).
     (fetchpatch {
       name = "kani-resolve-use-tree.patch";
       url = "https://github.com/model-checking/kani/commit/08c1e7ca1bf9b3d988a7a2fe2b0a2034609a5d0f.patch";
@@ -70,45 +60,38 @@ rustPlatform.buildRustPackage (finalAttrs: {
   ];
 
   # kani-compiler takes its sysroot from the librustc_driver it loads, which has no standard
-  # library sources; cargo looks for them in the host sysroot for `-Z build-std`.
+  # library sources; cargo looks for them in the host sysroot for `-Z build-std`. Kani rebuilds the
+  # standard library, so its dependencies are vendored too.
   postPatch = ''
     substituteInPlace tools/build-kani/src/sysroot.rs \
       --replace-fail '"host.rustflags=[\"--cfg=kani\", \"--cfg=kani_sysroot\"]"' \
-        '"host.rustflags=[\"--cfg=kani\", \"--cfg=kani_sysroot\", \"--sysroot=${toolchain}\"]"'
+        '"host.rustflags=[\"--cfg=kani\", \"--cfg=kani_sysroot\", \"--sysroot=${kaniRustToolchain}\"]"'
+    cp -rn ${kaniRustToolchain}/lib/rustlib/src/rust/library/vendor/. "$cargoDepsCopy/source-registry-0/"
   '';
 
-  # Kani's dependencies, plus those of the standard library, which Kani rebuilds.
-  cargoDeps = symlinkJoin {
-    name = "kani-${finalAttrs.version}-vendor";
-    paths = [
-      (rustPlatform.fetchCargoVendor {
-        inherit (finalAttrs) pname version src;
-        hash = "sha256-m292+dae7gUYmP2QUzJl/RtfMSbLEJIWT2F4AwbkfZA=";
-      })
-    ];
-    postBuild = ''
-      cp -rsn ${rustPlatform.rustVendorSrc}/* $out/source-registry-0/
-    '';
-  };
-
   nativeBuildInputs = [ makeWrapper ];
 
   # librustc_driver links the shared LLVM, as in clippy.
-  buildInputs = [ rustc.llvm ];
+  buildInputs = lib.optional (kaniRustToolchain ? llvm) kaniRustToolchain.llvm;
 
   env = {
     # kani-compiler is a rustc driver (`#![feature(rustc_private)]`), and Kani builds its
     # libraries with `-Z build-std`.
     RUSTC_BOOTSTRAP = 1;
     # kani-compiler's build script adds $RUSTUP_HOME/toolchains/$RUSTUP_TOOLCHAIN/lib to its rpath.
-    RUSTUP_HOME = linkFarm "kani-rustup-home" { "toolchains/${rustc.version}" = toolchain; };
-    RUSTUP_TOOLCHAIN = rustc.version;
+    RUSTUP_HOME = linkFarm "kani-rustup-home" {
+      "toolchains/${kaniRustToolchain.version}" = kaniRustToolchain;
+    };
+    RUSTUP_TOOLCHAIN = kaniRustToolchain.version;
   };
 
-  # Builds kani-driver and kani-compiler, then Kani's libraries and std with kani-compiler.
+  # Builds kani-driver and kani-compiler, then Kani's libraries and std with kani-compiler, and
+  # kani-cov, as Kani's release bundle does.
   buildPhase = ''
     runHook preBuild
+    export CARGO_BUILD_JOBS=$NIX_BUILD_CORES
     cargo build-dev --release
+    cargo build --release -p kani-cov
     runHook postBuild
   '';
 
@@ -121,11 +104,12 @@ rustPlatform.buildRustPackage (finalAttrs: {
 
     base=$out/libexec/kani-${finalAttrs.version}
     mkdir -p $base/bin $base/library $out/bin
-    cp target/kani/bin/kani-driver target/kani/bin/kani-compiler $base/bin/
+    cp target/kani/bin/kani-driver target/kani/bin/kani-compiler target/release/kani-cov $base/bin/
     cp -r target/kani/lib target/kani/playback target/kani/no_core $base/
     cp -r library/kani library/kani_macros library/std $base/library/
-    printf %s $RUSTUP_TOOLCHAIN >$base/rust-toolchain-version
-    ln -s ${toolchain} $base/toolchain
+    printf %s "$RUSTUP_TOOLCHAIN" >$base/rust-toolchain-version
+    ln -s ${kaniRustToolchain} $base/toolchain
+    ln -s $base/bin/kani-cov $out/bin/kani-cov
 
     # kani-driver picks its mode from the name it runs under. goto-cc preprocesses Kani's C
     # library with the C compiler.
@@ -136,7 +120,7 @@ rustPlatform.buildRustPackage (finalAttrs: {
         --prefix PATH : ${
           lib.makeBinPath (
             [
-              toolchain
+              kaniRustToolchain
               cbmc
               kissat
               stdenv.cc
diff --git a/pkgs/by-name/ka/kani/tests.nix b/pkgs/by-name/ka/kani/tests.nix
index 588ce0e46f5f..822e9b3638fc 100644
--- a/pkgs/by-name/ka/kani/tests.nix
+++ b/pkgs/by-name/ka/kani/tests.nix
@@ -64,12 +64,12 @@ let
   };
 in
 runCommand "kani-test-proofs" { nativeBuildInputs = [ kani ]; } ''
-  cp -r --no-preserve=mode ${crate} proofs
+  cp -rL --no-preserve=mode ${crate} proofs
   cd proofs
   export HOME=$TMPDIR
   # One harness must fail, so cargo-kani exits non-zero; the summary is checked instead.
   cargo-kani kani 2>&1 | tee log || true
-  grep -q 'Complete - 2 successfully verified harnesses, 1 failures, 3 total.' log
-  grep -q 'Failed Checks: called `Option::unwrap()` on a `None` value' log
+  grep -qF 'Complete - 2 successfully verified harnesses, 1 failures, 3 total.' log
+  grep -qF 'Failed Checks: called `Option::unwrap()` on a `None` value' log
   touch $out
 ''
diff --git a/pkgs/by-name/ka/kani/toolchain.nix b/pkgs/by-name/ka/kani/toolchain.nix
new file mode 100644
index 000000000000..c225f8d23fac
--- /dev/null
+++ b/pkgs/by-name/ka/kani/toolchain.nix
@@ -0,0 +1,29 @@
+# nixpkgs' rustc and cargo in one directory, laid out like a rustup toolchain.
+{
+  symlinkJoin,
+  rustPackages,
+}:
+
+let
+  inherit (rustPackages) rustc cargo rustPlatform;
+in
+symlinkJoin {
+  name = "kani-rust-toolchain-${rustc.version}";
+  paths = [
+    rustc.unwrapped
+    cargo
+  ];
+  # The std sources and their vendored crates, for `-Z build-std`.
+  postBuild = ''
+    mkdir -p $out/lib/rustlib/src/rust
+    ln -s ${rustPlatform.rustLibSrc} $out/lib/rustlib/src/rust/library
+  '';
+  passthru = {
+    inherit (rustc)
+      version
+      llvm
+      targetPlatforms
+      badTargetPlatforms
+      ;
+  };
+}
