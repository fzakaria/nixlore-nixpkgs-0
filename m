From: "Bouke van der Bijl" <i@bou.ke>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] buildRustCrate: use links for dependency metadata
Date: Mon, 14 Sep 2026 12:04:28 +0000
Message-ID: <563186.patch.bbe131e404c6@nixpkgs.nixlore.dev>
In-Reply-To: <563186@nixpkgs.nixlore.dev>
References: <563186@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/563186/commits/bbe131e404c6c97e2bc6d8f7dda3992f39f6d811
X-GitHub-Login: bouk
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Use the links value for the DEP_ metadata prefix and skip metadata exports
when links is absent.

Assisted-by: Codex (GPT-6)
---
 .../rust/build-rust-crate/configure-crate.nix | 12 ++++++----
 .../rust/build-rust-crate/test/default.nix    | 22 ++++++++++++++-----
 2 files changed, 25 insertions(+), 9 deletions(-)

diff --git a/pkgs/build-support/rust/build-rust-crate/configure-crate.nix b/pkgs/build-support/rust/build-rust-crate/configure-crate.nix
index 6d7b530454d9..1a0827bce1b0 100644
--- a/pkgs/build-support/rust/build-rust-crate/configure-crate.nix
+++ b/pkgs/build-support/rust/build-rust-crate/configure-crate.nix
@@ -245,14 +245,18 @@ in
      done
      IFS="$_OLDIFS"
 
-     CRATENAME=$(echo ${crateName} | sed -e "s/\(.*\)-sys$/\U\1/" -e "s/-/_/g")
+     # Cargo exposes DEP_ metadata only for packages with links.
+     # https://github.com/rust-lang/cargo/blob/175537e6698a02940dd181ffcd466a46e5d73b57/src/compiler/custom_build.rs#L568-L575
+     METADATA_PREFIX=$(echo ${lib.escapeShellArg crateLinks} | sed -e "s/-/_/g")
      # SemVer allows version numbers to contain alphanumeric characters and `.+-`
      # which aren't legal bash identifiers.
      # https://semver.org/#backusnaur-form-grammar-for-valid-semver-versions
      CRATEVERSION=$(echo ${crateVersion} | sed -e "s/[\.\+-]/_/g")
-     grep -P "^cargo:(?!:?(rustc-|warning=|rerun-if-changed=|rerun-if-env-changed))" target/build/${crateName}.opt \
-       | awk -F= "/^cargo::metadata=/ {  gsub(/-/, \"_\", \$2); print \"export \" toupper(\"DEP_$(echo $CRATENAME)_\" \$2) \"=\" \"\\\"\"\$3\"\\\"\"; next }
-                  /^cargo:/ { sub(/^cargo::?/, \"\", \$1); gsub(/-/, \"_\", \$1); print \"export \" toupper(\"DEP_$(echo $CRATENAME)_\" \$1) \"=\" \"\\\"\"\$2\"\\\"\"; print \"export \" toupper(\"DEP_$(echo $CRATENAME)_$(echo $CRATEVERSION)_\" \$1) \"=\" \"\\\"\"\$2\"\\\"\"; next }" > target/env
+     if [[ -n "$METADATA_PREFIX" ]]; then
+       grep -P "^cargo:(?!:?(rustc-|warning=|rerun-if-changed=|rerun-if-env-changed))" target/build/${crateName}.opt \
+         | awk -F= "/^cargo::metadata=/ {  gsub(/-/, \"_\", \$2); print \"export \" toupper(\"DEP_$(echo $METADATA_PREFIX)_\" \$2) \"=\" \"\\\"\"\$3\"\\\"\"; next }
+                    /^cargo:/ { sub(/^cargo::?/, \"\", \$1); gsub(/-/, \"_\", \$1); print \"export \" toupper(\"DEP_$(echo $METADATA_PREFIX)_\" \$1) \"=\" \"\\\"\"\$2\"\\\"\"; print \"export \" toupper(\"DEP_$(echo $METADATA_PREFIX)_$(echo $CRATEVERSION)_\" \$1) \"=\" \"\\\"\"\$2\"\\\"\"; next }" > target/env
+     fi
      set -e
   fi
   runHook postConfigure
diff --git a/pkgs/build-support/rust/build-rust-crate/test/default.nix b/pkgs/build-support/rust/build-rust-crate/test/default.nix
index c7fe6f461d01..3969a26637c4 100644
--- a/pkgs/build-support/rust/build-rust-crate/test/default.nix
+++ b/pkgs/build-support/rust/build-rust-crate/test/default.nix
@@ -639,6 +639,7 @@ rec {
           let
             depCrate = mkHostCrate {
               crateName = "bar";
+              links = "bar";
               src = symlinkJoin {
                 name = "build-script-and-include-dir-bar";
                 paths = [
@@ -652,6 +653,10 @@ rec {
                 ];
               };
             };
+            unlinkedCrate = mkHostCrate {
+              crateName = "unlinked";
+              src = depCrate.src;
+            };
           in
           {
             crateName = "foo";
@@ -662,12 +667,18 @@ rec {
                   fn main() { }
                 '')
                 (mkFile "build.rs" ''
-                  fn main() { assert!(std::env::var_os("DEP_BAR_INCLUDE_DIR").is_some()); }
+                  fn main() {
+                    assert!(std::env::var_os("DEP_BAR_INCLUDE_DIR").is_some());
+                    assert!(std::env::var_os("DEP_UNLINKED_INCLUDE_DIR").is_none());
+                  }
                 '')
               ];
             };
             buildDependencies = [ depCrate ];
-            dependencies = [ depCrate ];
+            dependencies = [
+              depCrate
+              unlinkedCrate
+            ];
           };
         # Support new invocation prefix for build scripts `cargo::`
         # https://doc.rust-lang.org/cargo/reference/build-scripts.html#outputs-of-the-build-script
@@ -677,6 +688,7 @@ rec {
               buildRustCrate:
               mkCrate buildRustCrate {
                 crateName = "bar";
+                links = "native-library-sys";
                 src = mkFile "build.rs" ''
                   fn main() {
                     // Old invocation prefix
@@ -706,9 +718,9 @@ rec {
                 (mkFile "build.rs" ''
                   use std::env;
                   fn main() {
-                    assert!(env::var_os("DEP_BAR_KEY_OLD").expect("metadata key 'key_old' not set in dependency") == "value_old");
-                    assert!(env::var_os("DEP_BAR_KEY").expect("metadata key 'key' not set in dependency") == "value");
-                    assert!(env::var_os("DEP_BAR_KEY_COMPLEX").expect("metadata key 'key_complex' not set in dependency") == "complex(value)");
+                    assert!(env::var_os("DEP_NATIVE_LIBRARY_SYS_KEY_OLD").expect("metadata key 'key_old' not set in dependency") == "value_old");
+                    assert!(env::var_os("DEP_NATIVE_LIBRARY_SYS_KEY").expect("metadata key 'key' not set in dependency") == "value");
+                    assert!(env::var_os("DEP_NATIVE_LIBRARY_SYS_KEY_COMPLEX").expect("metadata key 'key_complex' not set in dependency") == "complex(value)");
 
                     println!("cargo::rustc-env=BUILDFOO=yes(check)");
                   }
