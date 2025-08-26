From: "SandaruKasa" <sandarukasa@ya.ru>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] sqruff: 0.25.28 -> 0.29.3
Date: Tue, 26 Aug 2025 21:11:03 +0000
Message-ID: <437270.patch.f83f2fa800f5@nixpkgs.nixlore.dev>
In-Reply-To: <437270@nixpkgs.nixlore.dev>
References: <437270@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/437270/commits/f83f2fa800f5202726897c1fd120fb5e47b5156b
X-GitHub-Login: SandaruKasa
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Diff: https://github.com/quarylabs/sqruff/compare/v0.25.28...v0.29.3

Changelog: https://github.com/quarylabs/sqruff/releases/tag/0.29.3
---
 .../sq/sqruff/disable-templaters-test.diff    | 15 ---------------
 .../sq/sqruff/disable-ui_with_dbt-test.diff   | 15 ---------------
 .../sq/sqruff/disable-ui_with_jinja-test.diff | 15 ---------------
 .../sqruff/disable-ui_with_python-test.diff   | 15 ---------------
 pkgs/by-name/sq/sqruff/package.nix            | 19 ++++---------------
 5 files changed, 4 insertions(+), 75 deletions(-)
 delete mode 100644 pkgs/by-name/sq/sqruff/disable-templaters-test.diff
 delete mode 100644 pkgs/by-name/sq/sqruff/disable-ui_with_dbt-test.diff
 delete mode 100644 pkgs/by-name/sq/sqruff/disable-ui_with_jinja-test.diff
 delete mode 100644 pkgs/by-name/sq/sqruff/disable-ui_with_python-test.diff

diff --git a/pkgs/by-name/sq/sqruff/disable-templaters-test.diff b/pkgs/by-name/sq/sqruff/disable-templaters-test.diff
deleted file mode 100644
index 1da2192fedf1..000000000000
--- a/pkgs/by-name/sq/sqruff/disable-templaters-test.diff
+++ /dev/null
@@ -1,15 +0,0 @@
-diff --git a/crates/lib/tests/templaters.rs b/crates/lib/tests/templaters.rs
-index f92604e1..84885f9f 100644
---- a/crates/lib/tests/templaters.rs
-+++ b/crates/lib/tests/templaters.rs
-@@ -32,6 +32,10 @@ impl Args {
-     }
- }
- 
-+#[cfg(not(feature = "python"))]
-+fn main() {}
-+
-+#[cfg(feature = "python")]
- // FIXME: Simplify FluffConfig handling. It's quite chaotic right now.
- fn main() {
-     let mut args = Args::default();
diff --git a/pkgs/by-name/sq/sqruff/disable-ui_with_dbt-test.diff b/pkgs/by-name/sq/sqruff/disable-ui_with_dbt-test.diff
deleted file mode 100644
index ee6e3250adb8..000000000000
--- a/pkgs/by-name/sq/sqruff/disable-ui_with_dbt-test.diff
+++ /dev/null
@@ -1,15 +0,0 @@
-diff --git a/crates/cli/tests/ui_with_dbt.rs b/crates/cli/tests/ui_with_dbt.rs
-index d71a26c1..4d4ffe4f 100644
---- a/crates/cli/tests/ui_with_dbt.rs
-+++ b/crates/cli/tests/ui_with_dbt.rs
-@@ -3,6 +3,10 @@ use std::path::PathBuf;
- use assert_cmd::Command;
- use expect_test::expect_file;
- 
-+#[cfg(not(feature = "python"))]
-+fn main() {}
-+
-+#[cfg(feature = "python")]
- fn main() {
-     let sample_dbt_dir = PathBuf::from(env!("CARGO_MANIFEST_DIR"))
-         .parent()
diff --git a/pkgs/by-name/sq/sqruff/disable-ui_with_jinja-test.diff b/pkgs/by-name/sq/sqruff/disable-ui_with_jinja-test.diff
deleted file mode 100644
index 0c202dadc247..000000000000
--- a/pkgs/by-name/sq/sqruff/disable-ui_with_jinja-test.diff
+++ /dev/null
@@ -1,15 +0,0 @@
-diff --git a/crates/cli/tests/ui_with_jinja.rs b/crates/cli/tests/ui_with_jinja.rs
-index 7c39f8a1..e4c96d41 100644
---- a/crates/cli/tests/ui_with_jinja.rs
-+++ b/crates/cli/tests/ui_with_jinja.rs
-@@ -4,6 +4,10 @@ use std::path::PathBuf;
- use assert_cmd::Command;
- use expect_test::expect_file;
- 
-+#[cfg(not(feature = "python"))]
-+fn main() {}
-+
-+#[cfg(feature = "python")]
- fn main() {
-     let mut test_dir = PathBuf::from(env!("CARGO_MANIFEST_DIR"));
-     test_dir.push("tests/jinja");
diff --git a/pkgs/by-name/sq/sqruff/disable-ui_with_python-test.diff b/pkgs/by-name/sq/sqruff/disable-ui_with_python-test.diff
deleted file mode 100644
index bcf1b957fca5..000000000000
--- a/pkgs/by-name/sq/sqruff/disable-ui_with_python-test.diff
+++ /dev/null
@@ -1,15 +0,0 @@
-diff --git a/crates/cli/tests/ui_with_python.rs b/crates/cli/tests/ui_with_python.rs
-index 826f399c..0fa5ae33 100644
---- a/crates/cli/tests/ui_with_python.rs
-+++ b/crates/cli/tests/ui_with_python.rs
-@@ -4,6 +4,10 @@ use std::path::PathBuf;
- use assert_cmd::Command;
- use expect_test::expect_file;
- 
-+#[cfg(not(feature = "python"))]
-+fn main() {}
-+
-+#[cfg(feature = "python")]
- fn main() {
-     let mut test_dir = PathBuf::from(env!("CARGO_MANIFEST_DIR"));
-     test_dir.push("tests/python");
diff --git a/pkgs/by-name/sq/sqruff/package.nix b/pkgs/by-name/sq/sqruff/package.nix
index c42dad56e3fb..954e095ef2ab 100644
--- a/pkgs/by-name/sq/sqruff/package.nix
+++ b/pkgs/by-name/sq/sqruff/package.nix
@@ -3,36 +3,25 @@
   rustPlatform,
   fetchFromGitHub,
   stdenv,
-  rust-jemalloc-sys,
   nix-update-script,
   versionCheckHook,
 }:
 rustPlatform.buildRustPackage rec {
   pname = "sqruff";
-  version = "0.25.28";
+  version = "0.29.3";
 
   src = fetchFromGitHub {
     owner = "quarylabs";
     repo = "sqruff";
     tag = "v${version}";
-    hash = "sha256-Xea6jXQos5gyF1FeGF7B5YaQszqfsKhGw1k8j0m7J6c=";
+    hash = "sha256-bJmkHOACjdSXHE56okrIFERs1wK00XeyipdIFbRjIFI=";
   };
 
-  cargoHash = "sha256-agB//UDTsEje9pgig07dUy8/Fr+zx7/MC3AdLjqoKJY=";
-
-  buildInputs = [
-    rust-jemalloc-sys
-  ];
+  cargoHash = "sha256-TxADMtapo6Pc4Z0MUkzkzUIrLnGa1DdZFzfTq4buF4g=";
 
   # Disable the `python` feature which doesn't work on Nix yet
   buildNoDefaultFeatures = true;
-  # The jinja and dbt template engines require the `python` feature which we disabled, so we disable these tests
-  patches = [
-    ./disable-templaters-test.diff
-    ./disable-ui_with_dbt-test.diff
-    ./disable-ui_with_jinja-test.diff
-    ./disable-ui_with_python-test.diff
-  ];
+  buildAndTestSubdir = "crates/cli";
 
   # Patch the tests to find the sqruff binary
   postPatch = ''
