From: "Bernardo Meurer" <beme@anthropic.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] buildRustCrate: add buildDocs parameter for rustdoc output
Date: Tue, 19 May 2026 16:32:49 +0000
Message-ID: <521996.patch.17a79b2383a5@nixpkgs.nixlore.dev>
In-Reply-To: <521996@nixpkgs.nixlore.dev>
References: <521996@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/521996/commits/17a79b2383a57eadd07e2dbee817a8ce980cc2dc
X-GitHub-Login: lovesegfault
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

buildRustCrate has buildTests but no analogue for generating API
documentation. Producing per-crate rustdoc today requires a downstream
wrapper that intercepts the rustc invocation, strips the flags rustdoc
rejects (--crate-type, --emit, -C codegen flags, --remap-path-prefix),
re-execs rustdoc with --out-dir target/doc, special-cases
build_script_build (the build script must run with real rustc so OUT_DIR
files exist for rustdoc to resolve include!/#[path]), and overrides
installPhase to pick up target/doc instead of target/lib while stubbing
a fake $lib output. None of the argv lib.sh constructs is a stable API,
so that wrapper is brittle.

Add a buildDocs parameter that does the translation where the flag
plumbing lives:

- build-crate.nix constructs a separate LIB_RUSTDOC_OPTS string from the
  pieces rustdoc needs (--extern dep args, --cfg feature, --target,
  --edition, --extern proc_macro) and dispatches to a new build_lib_doc
  helper in lib.sh, which runs rustdoc with --out-dir target/doc.
- install-crate.nix gains a buildDocs branch that copies target/doc/ to
  $out/share/doc/.
- The derivation has only an "out" output (no "lib" stub), matching
  buildTests.
- The build script still compiles and runs with real rustc in
  configurePhase, unchanged, so OUT_DIR is populated before rustdoc.

buildDocs and buildTests are mutually exclusive (one binary harness, one
HTML tree, both want the output layout). Only library targets are
documented; binary targets are skipped — same default `cargo doc` had
until --bins/--lib were stabilised, and the simplest first cut.
---
 .../rust/build-rust-crate/build-crate.nix     | 32 +++++++++--
 .../rust/build-rust-crate/default.nix         | 33 +++++++++--
 .../rust/build-rust-crate/install-crate.nix   | 13 ++++-
 .../rust/build-rust-crate/lib.sh              | 26 +++++++++
 .../rust/build-rust-crate/test/default.nix    | 56 +++++++++++++++++++
 5 files changed, 148 insertions(+), 12 deletions(-)

diff --git a/pkgs/build-support/rust/build-rust-crate/build-crate.nix b/pkgs/build-support/rust/build-rust-crate/build-crate.nix
index d5b7166207fa..6e80abf38539 100644
--- a/pkgs/build-support/rust/build-rust-crate/build-crate.nix
+++ b/pkgs/build-support/rust/build-rust-crate/build-crate.nix
@@ -23,6 +23,7 @@
   verbose,
   colors,
   buildTests,
+  buildDocs,
   codegenUnits,
   capLints,
 }:
@@ -69,7 +70,29 @@ let
 
   binRustcOpts = lib.concatStringsSep " " baseRustcOpts;
 
+  # rustdoc does not accept --crate-type or -C metadata/extra-filename, and
+  # the codegen / linker / path-remap flags are irrelevant for HTML output.
+  # Keep dependency/feature plumbing, cross --target, --edition (carried in
+  # extraRustcOpts), and the proc_macro prelude.
+  docRustcOpts = lib.concatStringsSep " " (
+    [
+      (mkRustcDepArgs dependencies crateRenames)
+      (mkRustcFeatureArgs crateFeatures)
+    ]
+    ++ lib.optionals (stdenv.hostPlatform != stdenv.buildPlatform) [
+      "--target"
+      stdenv.hostPlatform.rust.rustcTargetSpec
+    ]
+    ++ lib.optionals (needUnstableCLI dependencies) [
+      "-Z"
+      "unstable-options"
+    ]
+    ++ extraRustcOpts
+    ++ lib.optional (lib.elem "proc-macro" crateType) "--extern proc_macro"
+  );
+
   build_bin = if buildTests then "build_bin_test" else "build_bin";
+  build_lib = if buildDocs then "build_lib_doc" else "build_lib";
 
   # Shell snippet that builds a binary target to target/cargo-bin-exe/
   # so integration tests can exec it via CARGO_BIN_EXE_<name>.
@@ -95,6 +118,7 @@ in
 
   # configure & source common build functions
   LIB_RUSTC_OPTS="${libRustcOpts}"
+  LIB_RUSTDOC_OPTS="${docRustcOpts}"
   BIN_RUSTC_OPTS="${binRustcOpts}"
   LIB_EXT="${stdenv.hostPlatform.extensions.library}"
   LIB_PATH="${libPath}"
@@ -106,9 +130,9 @@ in
   setup_link_paths
 
   if [[ -e "$LIB_PATH" ]]; then
-     build_lib "$LIB_PATH"
+     ${build_lib} "$LIB_PATH"
   elif [[ -e src/lib.rs ]]; then
-     build_lib src/lib.rs
+     ${build_lib} src/lib.rs
   fi
 
   ${
@@ -162,7 +186,7 @@ in
     fi
   ''}
 
-  ${lib.optionalString (lib.length crateBin > 0) (
+  ${lib.optionalString (lib.length crateBin > 0 && !buildDocs) (
     lib.concatMapStringsSep "\n" (
       bin:
       let
@@ -219,7 +243,7 @@ in
 
   # If crateBin is empty and hasCrateBin is not set then we must try to
   # detect some kind of bin target based on some files that might exist.
-  ${lib.optionalString (lib.length crateBin == 0 && !hasCrateBin) ''
+  ${lib.optionalString (lib.length crateBin == 0 && !hasCrateBin && !buildDocs) ''
     if [[ -e src/main.rs ]]; then
       mkdir -p target/bin
       ${build_bin} ${crateName} src/main.rs
diff --git a/pkgs/build-support/rust/build-rust-crate/default.nix b/pkgs/build-support/rust/build-rust-crate/default.nix
index af1ec421da9b..1f762016ce0a 100644
--- a/pkgs/build-support/rust/build-rust-crate/default.nix
+++ b/pkgs/build-support/rust/build-rust-crate/default.nix
@@ -295,6 +295,18 @@ lib.makeOverridable
       # Use true to enable.
       # Default: false
       buildTests,
+      # Whether to build the crate's API documentation with rustdoc instead
+      # of compiling it with rustc. Output is placed in `$out/share/doc/`.
+      #
+      # Mutually exclusive with `buildTests`.
+      #
+      # The crate's build script (if any) is still compiled and run with the
+      # real `rustc`, since rustdoc needs the `OUT_DIR` artifacts it produces
+      # to resolve `include!` and `#[path]` attributes.
+      #
+      # Only library targets are documented. Binary targets are skipped.
+      # Default: false
+      buildDocs,
       # Passed to stdenv.mkDerivation.
       preUnpack,
       # Passed to stdenv.mkDerivation.
@@ -319,6 +331,10 @@ lib.makeOverridable
       postInstall,
     }:
 
+    assert lib.assertMsg (
+      !(buildTests && buildDocs)
+    ) "buildRustCrate: buildTests and buildDocs are mutually exclusive";
+
     let
       crate = crate_ // (lib.attrByPath [ crate_.crateName ] (attr: { }) crateOverrides crate_);
       dependencies_ = dependencies;
@@ -343,6 +359,7 @@ lib.makeOverridable
         "colors"
         "edition"
         "buildTests"
+        "buildDocs"
         "codegenUnits"
         "links"
         "capLints"
@@ -354,6 +371,7 @@ lib.makeOverridable
       extraRustcOpts_ = extraRustcOpts;
       extraRustcOptsForBuildRs_ = extraRustcOptsForBuildRs;
       buildTests_ = buildTests;
+      buildDocs_ = buildDocs;
       resolvedLints = crate.lints or lints;
       lintFlags = lintsToRustcFlags resolvedLints;
       resolvedCapLints =
@@ -401,10 +419,11 @@ lib.makeOverridable
           preInstall
           postInstall
           buildTests
+          buildDocs
           ;
 
         src = crate.src or (fetchCrate { inherit (crate) crateName version sha256; });
-        name = "rust_${crate.crateName}-${crate.version}${lib.optionalString buildTests_ "-test"}";
+        name = "rust_${crate.crateName}-${crate.version}${lib.optionalString buildTests_ "-test"}${lib.optionalString buildDocs_ "-doc"}";
         version = crate.version;
         depsBuildBuild = [ pkgsBuildBuild.stdenv.cc ];
         nativeBuildInputs = [
@@ -557,6 +576,7 @@ lib.makeOverridable
             colors
             extraRustcOpts
             buildTests
+            buildDocs
             codegenUnits
             capLints
             ;
@@ -566,19 +586,19 @@ lib.makeOverridable
         # We need to preserve metadata in .rlib, which might get stripped on macOS. See https://github.com/NixOS/nixpkgs/issues/218712
         stripExclude = [ "*.rlib" ];
 
-        installPhase = installCrate crateName metadata buildTests;
+        installPhase = installCrate crateName metadata buildTests buildDocs;
 
-        # depending on the test setting we are either producing something with bins
-        # and libs or just test binaries
+        # depending on the test/doc setting we are either producing something
+        # with bins and libs, just test binaries, or just rustdoc HTML
         outputs =
-          if buildTests then
+          if buildTests || buildDocs then
             [ "out" ]
           else
             [
               "out"
               "lib"
             ];
-        outputDev = if buildTests then [ "out" ] else [ "lib" ];
+        outputDev = if buildTests || buildDocs then [ "out" ] else [ "lib" ];
 
         meta = {
           mainProgram = crateName;
@@ -619,4 +639,5 @@ lib.makeOverridable
     buildDependencies = crate_.buildDependencies or [ ];
     crateRenames = crate_.crateRenames or { };
     buildTests = crate_.buildTests or false;
+    buildDocs = crate_.buildDocs or false;
   }
diff --git a/pkgs/build-support/rust/build-rust-crate/install-crate.nix b/pkgs/build-support/rust/build-rust-crate/install-crate.nix
index 4c67dd977696..d384e2c12c8a 100644
--- a/pkgs/build-support/rust/build-rust-crate/install-crate.nix
+++ b/pkgs/build-support/rust/build-rust-crate/install-crate.nix
@@ -1,6 +1,15 @@
 { stdenv }:
-crateName: metadata: buildTests:
-if !buildTests then
+crateName: metadata: buildTests: buildDocs:
+if buildDocs then
+  ''
+    runHook preInstall
+    mkdir -p $out/share/doc
+    if [ -d target/doc ] && [ "$(ls -A target/doc)" ]; then
+      cp -r target/doc/* $out/share/doc/
+    fi
+    runHook postInstall
+  ''
+else if !buildTests then
   ''
     runHook preInstall
     # always create $out even if we do not have binaries. We are detecting binary targets during compilation, if those are missing there is no way to only have $lib
diff --git a/pkgs/build-support/rust/build-rust-crate/lib.sh b/pkgs/build-support/rust/build-rust-crate/lib.sh
index 4d736302a0c9..78f26de02355 100644
--- a/pkgs/build-support/rust/build-rust-crate/lib.sh
+++ b/pkgs/build-support/rust/build-rust-crate/lib.sh
@@ -32,6 +32,32 @@ build_lib() {
   fi
 }
 
+# Like build_lib, but invoke rustdoc instead of rustc to produce HTML
+# documentation under target/doc/. Drops the link-arg variables (rustdoc
+# does not link) and the EXTRA_LIB side-effect (no rlib is produced for
+# downstream bins to --extern). Keeps $BUILD_OUT_DIR / $EXTRA_BUILD /
+# $EXTRA_FEATURES so build-script outputs (OUT_DIR, cargo:rustc-cfg=,
+# cargo:rustc-flags=-l/-L) reach rustdoc.
+build_lib_doc() {
+  lib_src=$1
+  echo_build_heading $lib_src ${libName}
+
+  mkdir -p target/doc
+  noisily env "${CARGO_BIN_EXE_ENV[@]}" rustdoc \
+    --crate-name $CRATE_NAME \
+    $lib_src \
+    --out-dir target/doc \
+    -L dependency=target/deps \
+    --cap-lints $CAP_LINTS \
+    $LINK \
+    $LIB_RUSTDOC_OPTS \
+    $BUILD_OUT_DIR \
+    $EXTRA_BUILD \
+    $EXTRA_FEATURES \
+    $EXTRA_RUSTC_FLAGS \
+    --color $colors
+}
+
 build_bin() {
   local crate_name=$1
   local crate_name_=$(echo $crate_name | tr '-' '_')
diff --git a/pkgs/build-support/rust/build-rust-crate/test/default.nix b/pkgs/build-support/rust/build-rust-crate/test/default.nix
index 75a483a0096f..3722fc377c1e 100644
--- a/pkgs/build-support/rust/build-rust-crate/test/default.nix
+++ b/pkgs/build-support/rust/build-rust-crate/test/default.nix
@@ -1123,6 +1123,62 @@ rec {
 
             touch $out
           '';
+
+      # buildDocs should produce $out/share/doc/<crate>/index.html instead of
+      # an rlib, and the derivation must have a single "out" output (no $lib).
+      buildDocs =
+        let
+          crate = mkHostCrate {
+            crateName = "doc-test";
+            src = mkLib "src/lib.rs";
+            buildDocs = true;
+          };
+        in
+        assert crate.outputs == [ "out" ];
+        runCommand "buildRustCrate-buildDocs-test" { } ''
+          test -f ${crate}/share/doc/doc_test/index.html
+          touch $out
+        '';
+
+      # buildDocs must still compile and run build.rs with real rustc so that
+      # OUT_DIR is populated before rustdoc resolves the source. A crate whose
+      # public API is `include!`d from a build-script-generated file documents
+      # the generated items; if rustdoc ran with an empty/missing OUT_DIR the
+      # `include!` would fail and there would be no `fn.generated.html`.
+      buildDocsWithBuildScript =
+        let
+          crate = mkHostCrate {
+            crateName = "doc-build-script";
+            src = symlinkJoin {
+              name = "doc-build-script-src";
+              paths = [
+                (mkFile "src/lib.rs" ''
+                  //! Crate-level docs.
+                  include!(concat!(env!("OUT_DIR"), "/gen.rs"));
+                '')
+                (mkFile "build.rs" ''
+                  use std::env;
+                  use std::fs;
+                  use std::path::Path;
+                  fn main() {
+                    let out_dir = env::var_os("OUT_DIR").expect("OUT_DIR not set");
+                    let out_file = Path::new(&out_dir).join("gen.rs");
+                    fs::write(out_file, "/// Generated by build.rs.\npub fn generated() -> i32 { 42 }\n")
+                      .expect("failed to write gen.rs");
+                  }
+                '')
+              ];
+            };
+            buildDocs = true;
+          };
+        in
+        assert crate.outputs == [ "out" ];
+        runCommand "buildRustCrate-buildDocsWithBuildScript-test" { } ''
+          test -f ${crate}/share/doc/doc_build_script/index.html
+          test -f ${crate}/share/doc/doc_build_script/fn.generated.html
+          grep -q 'Generated by build.rs' ${crate}/share/doc/doc_build_script/fn.generated.html
+          touch $out
+        '';
     }
   );
   test = releaseTools.aggregate {
