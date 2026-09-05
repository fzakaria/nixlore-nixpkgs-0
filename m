From: =?utf-8?q?Luka_Bla=C5=A1kovi=C4=87?= <lblasc@tvbeat.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] buildRustCrate: do not add the lib output to the RPATH
Date: Sat, 05 Sep 2026 11:16:41 +0000
Message-ID: <560170.patch.2934f111f276@nixpkgs.nixlore.dev>
In-Reply-To: <560170@nixpkgs.nixlore.dev>
References: <560170@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/560170/commits/2934f111f27666ed7fce896574ee79ad375fd20d
X-GitHub-Login: lblasc
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

buildRustCrate has `outputs = [ "out" "lib" ]` and `outputDev = [ "lib" ]`.
The multiple-outputs hook adds `-rpath $lib/lib` to each binary in `$out`.
The hook also writes `$out` into `$lib/nix-support/propagated-build-inputs`.
The two outputs refer to each other.

No binary loads a file from `$lib/lib`. `patchelf --shrink-rpath` removes
the entry in the fixup phase. But the patchelf hook ignores a patchelf
failure. After such a failure the entry stays, and the build fails:

    error: cycle detected in build of '...' in the references of output
    'lib' from output 'out'

Each crate that has a library and binaries can show this failure.

`NIX_NO_SELF_RPATH` prevents the entry. The new test builds such a crate
with `dontPatchELF`. The test fails without this change.
---
 .../rust/build-rust-crate/default.nix         |  6 ++++
 .../rust/build-rust-crate/test/default.nix    | 30 +++++++++++++++++++
 2 files changed, 36 insertions(+)

diff --git a/pkgs/build-support/rust/build-rust-crate/default.nix b/pkgs/build-support/rust/build-rust-crate/default.nix
index 574af45c0575..ca5d37119cef 100644
--- a/pkgs/build-support/rust/build-rust-crate/default.nix
+++ b/pkgs/build-support/rust/build-rust-crate/default.nix
@@ -639,6 +639,12 @@ lib.makeOverridable
             ];
         outputDev = if buildTests then [ "out" ] else [ "lib" ];
 
+        # The multiple-outputs hook adds `-rpath $lib/lib` to each binary in `$out`.
+        # The `lib` output refers to `out`. The two references make a cycle and the
+        # build fails. No binary loads a file from `$lib/lib`. `patchelf --shrink-rpath`
+        # removes the entry, but the setup hook ignores a patchelf failure.
+        NIX_NO_SELF_RPATH = true;
+
         meta = {
           mainProgram = crateName;
           badPlatforms = [
diff --git a/pkgs/build-support/rust/build-rust-crate/test/default.nix b/pkgs/build-support/rust/build-rust-crate/test/default.nix
index c7fe6f461d01..5f4c8822c489 100644
--- a/pkgs/build-support/rust/build-rust-crate/test/default.nix
+++ b/pkgs/build-support/rust/build-rust-crate/test/default.nix
@@ -916,6 +916,36 @@ rec {
     tests
     // {
 
+      # A binary must not have an RPATH entry for the `lib` output of its crate.
+      # Such an entry makes a reference cycle and the build fails. The patchelf
+      # hook removes the entry and hides the problem. This test disables the hook.
+      noSelfRpath =
+        let
+          crate =
+            (mkHostCrate {
+              crateName = "nixtestcrate-self-rpath";
+              libPath = "src/lib.rs";
+              crateBin = [
+                {
+                  name = "test_self_rpath";
+                  path = "src/main.rs";
+                }
+              ];
+              src = symlinkJoin {
+                name = "buildRustCrateSelfRpathCase";
+                paths = [
+                  (mkLib "src/lib.rs")
+                  (mkBin "src/main.rs")
+                ];
+              };
+            }).overrideAttrs
+              { dontPatchELF = true; };
+        in
+        runCommand "run-buildRustCrate-no-self-rpath-test" { } ''
+          test -x ${crate}/bin/test_self_rpath
+          touch $out
+        '';
+
       crateBinWithPathOutputs = assertOutputs {
         name = "crateBinWithPath";
         crateArgs = {
