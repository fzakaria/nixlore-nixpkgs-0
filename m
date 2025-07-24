From: "Guillaume Girol" <symphorien+git@xlumurb.eu>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] buildRustCrate: add a way to compile integration tests using CARGO_BIN_EXE_...
Date: Thu, 24 Jul 2025 19:31:19 +0000
Message-ID: <428140.patch.4edfa0bd6ab1@nixpkgs.nixlore.dev>
In-Reply-To: <428140@nixpkgs.nixlore.dev>
References: <428140@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/428140/commits/4edfa0bd6ab12da1fe6a63d59c49a0ee2b051222
X-GitHub-Login: symphorien
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

when *compiling* integration tests, cargo exports the following
variable:
CARGO_BIN_EXE_<name> — The absolute path to a binary target’s executable. This is only set when building an integration test or benchmark. This may be used with the env macro to find the executable to run for testing purposes. The <name> is the name of the binary target, exactly as-is. For example, CARGO_BIN_EXE_my-program for a binary named my-program. Binaries are automatically built when the test is built, unless the binary has required features that are not enabled.

(excerpt of the documentation)

so buildRustCrate in buildTests mode must take as argument the crate
built in normal mode, so that it may point to it.
---
 .../rust/build-rust-crate/build-crate.nix     |  8 ++++
 .../rust/build-rust-crate/default.nix         | 11 ++++-
 .../rust/build-rust-crate/lib.sh              |  6 ++-
 .../rust/build-rust-crate/test/default.nix    | 47 ++++++++++++++++++-
 4 files changed, 66 insertions(+), 6 deletions(-)

diff --git a/pkgs/build-support/rust/build-rust-crate/build-crate.nix b/pkgs/build-support/rust/build-rust-crate/build-crate.nix
index 32ab0fd55c3b..676d662419f2 100644
--- a/pkgs/build-support/rust/build-rust-crate/build-crate.nix
+++ b/pkgs/build-support/rust/build-rust-crate/build-crate.nix
@@ -23,6 +23,7 @@
   verbose,
   colors,
   buildTests,
+  testedCrate,
   codegenUnits,
 }:
 
@@ -88,6 +89,13 @@ in
   fi
 
 
+  ${lib.optionalString (testedCrate != null) ''
+    for exe in ${testedCrate}/bin/*; do
+      # if $exe contains a dash we cannot use export
+      # hence the indirection through EXTRA_ENV
+      EXTRA_ENV+=("CARGO_BIN_EXE_$(basename $exe)=$exe")
+    done
+  ''}
 
   ${lib.optionalString (lib.length crateBin > 0) (
     lib.concatMapStringsSep "\n" (
diff --git a/pkgs/build-support/rust/build-rust-crate/default.nix b/pkgs/build-support/rust/build-rust-crate/default.nix
index 323b39c2e1f0..ca3d27f5e623 100644
--- a/pkgs/build-support/rust/build-rust-crate/default.nix
+++ b/pkgs/build-support/rust/build-rust-crate/default.nix
@@ -196,10 +196,13 @@ lib.makeOverridable
       # Example: [ "-Z debuginfo=2" ]
       # Default: []
       extraRustcOptsForBuildRs,
-      # Whether to enable building tests.
-      # Use true to enable.
+      # if True, executables running tests are built instead of the actual
+      # binaries/libararies.
       # Default: false
       buildTests,
+      # if buildTests is true, test executables may need to reference the
+      # actual executables to be tested
+      testedCrate,
       # Passed to stdenv.mkDerivation.
       preUnpack,
       # Passed to stdenv.mkDerivation.
@@ -249,6 +252,7 @@ lib.makeOverridable
         "buildTests"
         "codegenUnits"
         "links"
+        "testedCrate"
       ];
       extraDerivationAttrs = builtins.removeAttrs crate processedAttrs;
       nativeBuildInputs_ = nativeBuildInputs;
@@ -291,6 +295,7 @@ lib.makeOverridable
           preInstall
           postInstall
           buildTests
+          testedCrate
           ;
 
         src = crate.src or (fetchCrate { inherit (crate) crateName version sha256; });
@@ -433,6 +438,7 @@ lib.makeOverridable
             colors
             extraRustcOpts
             buildTests
+            testedCrate
             codegenUnits
             ;
         };
@@ -492,4 +498,5 @@ lib.makeOverridable
     buildDependencies = crate_.buildDependencies or [ ];
     crateRenames = crate_.crateRenames or { };
     buildTests = crate_.buildTests or false;
+    testedCrate = crate_.testedCrate or null;
   }
diff --git a/pkgs/build-support/rust/build-rust-crate/lib.sh b/pkgs/build-support/rust/build-rust-crate/lib.sh
index 36ddc9ac23c4..065ac7fa841d 100644
--- a/pkgs/build-support/rust/build-rust-crate/lib.sh
+++ b/pkgs/build-support/rust/build-rust-crate/lib.sh
@@ -1,3 +1,5 @@
+declare -a EXTRA_ENV
+
 echo_build_heading() {
   if (( $# == 1 )); then
     echo_colored "Building $1"
@@ -10,7 +12,7 @@ build_lib() {
   lib_src=$1
   echo_build_heading $lib_src ${libName}
 
-  noisily rustc \
+  noisily env "${EXTRA_ENV[@]}" rustc \
     --crate-name $CRATE_NAME \
     $lib_src \
     --out-dir target/lib \
@@ -41,7 +43,7 @@ build_bin() {
     main_file=$2
   fi
   echo_build_heading $@
-  noisily rustc \
+  noisily env "${EXTRA_ENV[@]}" rustc \
     --crate-name $crate_name_ \
     $main_file \
     --crate-type bin \
diff --git a/pkgs/build-support/rust/build-rust-crate/test/default.nix b/pkgs/build-support/rust/build-rust-crate/test/default.nix
index f4a417a6a8e6..9b7994c04924 100644
--- a/pkgs/build-support/rust/build-rust-crate/test/default.nix
+++ b/pkgs/build-support/rust/build-rust-crate/test/default.nix
@@ -90,8 +90,17 @@ let
   mkTest =
     crateArgs:
     let
-      crate = mkHostCrate (builtins.removeAttrs crateArgs [ "expectedTestOutput" ]);
+      untestedcrate = mkHostCrate (
+        builtins.removeAttrs (crateArgs // { buildTests = false; }) [ "expectedTestOutput" ]
+      );
       hasTests = crateArgs.buildTests or false;
+      crate =
+        if hasTests then
+          mkHostCrate (
+            builtins.removeAttrs (crateArgs // { testedCrate = untestedcrate; }) [ "expectedTestOutput" ]
+          )
+        else
+          untestedcrate;
       expectedTestOutputs = crateArgs.expectedTestOutputs or null;
       binaries = map (v: lib.escapeShellArg v.name) (crateArgs.crateBin or [ ]);
       isLib = crateArgs ? libName || crateArgs ? libPath;
@@ -133,8 +142,9 @@ let
           ''
         else if stdenv.hostPlatform == stdenv.buildPlatform then
           ''
+            echo testing ${crate}
             for file in ${crate}/tests/*; do
-              $file 2>&1 >> $out
+              $file 2>&1 | tee -a $out
             done
             set -e
             ${lib.concatMapStringsSep "\n" (
@@ -408,6 +418,39 @@ rec {
             "test tests_bar ... ok"
           ];
         };
+        rustBinTestsEnvVar = {
+          src = symlinkJoin {
+            name = "rustBinTestsEnvVar";
+            paths = [
+              (mkFile "src/main.rs" "pub fn main() { std::process::exit(32); }")
+              (mkFile "src/bin/exe.rs" "pub fn main() { std::process::exit(33); }")
+              (mkFile "src/bin/exe-with-dash.rs" "pub fn main() { std::process::exit(34); }")
+              (mkFile "tests/foo.rs" ''
+                #[test]
+                fn test_main() {
+                  let mut cmd = std::process::Command::new(env!("CARGO_BIN_EXE_rustBinTestsEnvVar"));
+                  assert_eq!(cmd.status().unwrap().code().unwrap(), 32);
+                }
+                #[test]
+                fn test_exe() {
+                  let mut cmd = std::process::Command::new(env!("CARGO_BIN_EXE_exe"));
+                  assert_eq!(cmd.status().unwrap().code().unwrap(), 33);
+                }
+                #[test]
+                fn test_exe_with_dash() {
+                  let mut cmd = std::process::Command::new(env!("CARGO_BIN_EXE_exe-with-dash"));
+                  assert_eq!(cmd.status().unwrap().code().unwrap(), 34);
+                }
+              '')
+            ];
+          };
+          buildTests = true;
+          expectedTestOutputs = [
+            "test test_main ... ok"
+            "test test_exe ... ok"
+            "test test_exe_with_dash ... ok"
+          ];
+        };
         rustBinTestsSubdirCombined = {
           src = symlinkJoin {
             name = "rust-bin-tests-subdir-combined";
