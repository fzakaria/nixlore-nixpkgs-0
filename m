From: "Winter M" <winter@antithesis.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 2/2] build-support/rust/build-rust-crate/configure-crate: fix using features that aren't valid Bash variable names
Date: Mon, 23 Mar 2026 20:46:36 +0000
Message-ID: <502814.patch.e71e4cae34b4@nixpkgs.nixlore.dev>
In-Reply-To: <502814@nixpkgs.nixlore.dev>
References: <502814@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/502814/commits/e71e4cae34b48bc6132ebefaad7afb22687c5a36
X-GitHub-Login: winterqt
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

`cxx` has feature names like `c++20` [0], which are valid Cargo feature
names, but not valid Bash variable names.

[0]: https://docs.rs/crate/cxx/latest/features

Co-authored-by: davidscherer <dscherer1@gmail.com>
---
 .../rust/build-rust-crate/configure-crate.nix         | 11 +++++------
 .../rust/build-rust-crate/test/default.nix            |  5 +++++
 2 files changed, 10 insertions(+), 6 deletions(-)

diff --git a/pkgs/build-support/rust/build-rust-crate/configure-crate.nix b/pkgs/build-support/rust/build-rust-crate/configure-crate.nix
index be4bbbe06dc9..060ce25df8db 100644
--- a/pkgs/build-support/rust/build-rust-crate/configure-crate.nix
+++ b/pkgs/build-support/rust/build-rust-crate/configure-crate.nix
@@ -49,7 +49,7 @@ let
   completeDepsDir = lib.concatStringsSep " " completeDeps;
   completeBuildDepsDir = lib.concatStringsSep " " completeBuildDeps;
   envFeatures = lib.concatStringsSep " " (
-    map (f: lib.replaceStrings [ "-" ] [ "_" ] (lib.toUpper f)) crateFeatures
+    map (f: "CARGO_FEATURE_${lib.replaceStrings [ "-" ] [ "_" ] (lib.toUpper f)}=1") crateFeatures
   );
 in
 ''
@@ -206,11 +206,10 @@ in
      (
        # Features should be set as environment variable for build scripts:
        # https://doc.rust-lang.org/cargo/reference/environment-variables.html#environment-variables-cargo-sets-for-build-scripts
-       for feature in ${envFeatures}; do
-         export CARGO_FEATURE_$feature=1
-       done
-
-       target/build/${crateName}/build_script_build | tee target/build/${crateName}.opt
+       #
+       # We use `env` instead of `export` because it's possible for a Cargo feature name to contain a character that Bash does
+       # not support for variables.
+       env ${envFeatures} target/build/${crateName}/build_script_build | tee target/build/${crateName}.opt
      )
 
      set +e
diff --git a/pkgs/build-support/rust/build-rust-crate/test/default.nix b/pkgs/build-support/rust/build-rust-crate/test/default.nix
index ca598655d463..dafb3ce631d7 100644
--- a/pkgs/build-support/rust/build-rust-crate/test/default.nix
+++ b/pkgs/build-support/rust/build-rust-crate/test/default.nix
@@ -477,6 +477,7 @@ rec {
           crateName = "build-script-feature-env";
           features = [
             "some-feature"
+            "some-c++17-thing"
             "crate/another_feature"
           ];
           src = symlinkJoin {
@@ -488,6 +489,8 @@ rec {
                 fn feature_not_visible() {
                   assert!(std::env::var("CARGO_FEATURE_SOME_FEATURE").is_err());
                   assert!(option_env!("CARGO_FEATURE_SOME_FEATURE").is_none());
+                  assert!(std::env::var("CARGO_FEATURE_SOME_C++17_THING").is_err());
+                  assert!(option_env!("CARGO_FEATURE_SOME_C++17_THING").is_none());
                   assert!(std::env::var("CARGO_FEATURE_ANOTHER_FEATURE").is_err());
                   assert!(option_env!("CARGO_FEATURE_ANOTHER_FEATURE").is_none());
                 }
@@ -497,6 +500,8 @@ rec {
                 fn main() {
                   assert!(std::env::var("CARGO_FEATURE_SOME_FEATURE").is_ok());
                   assert!(option_env!("CARGO_FEATURE_SOME_FEATURE").is_none());
+                  assert!(std::env::var("CARGO_FEATURE_SOME_C++17_THING").is_ok());
+                  assert!(option_env!("CARGO_FEATURE_SOME_C++17_THING").is_none());
                   assert!(std::env::var("CARGO_FEATURE_ANOTHER_FEATURE").is_err());
                   assert!(option_env!("CARGO_FEATURE_ANOTHER_FEATURE").is_none());
                 }
