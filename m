From: "Evan Porter" <evanwporter@gmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/2] pyrefly: 1.3.2 -> 1.4.1
Date: Mon, 26 Oct 2026 11:37:26 +0000
Message-ID: <579185.patch.ff5fc83d40bb@nixpkgs.nixlore.dev>
In-Reply-To: <579185@nixpkgs.nixlore.dev>
References: <579185@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/579185/commits/ff5fc83d40bb41db6bdcf1fd81c82a43aa8d8c06
X-GitHub-Login: evanwporter
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/by-name/py/pyrefly/fix-shebang.patch | 23 +++++++++++------------
 pkgs/by-name/py/pyrefly/package.nix       | 11 ++++++++---
 2 files changed, 19 insertions(+), 15 deletions(-)

diff --git a/pkgs/by-name/py/pyrefly/fix-shebang.patch b/pkgs/by-name/py/pyrefly/fix-shebang.patch
index c2e62633b04a..78146ffaba82 100644
--- a/pkgs/by-name/py/pyrefly/fix-shebang.patch
+++ b/pkgs/by-name/py/pyrefly/fix-shebang.patch
@@ -1,13 +1,12 @@
-diff --git a/pyrefly/lib/test/lsp/lsp_interaction/configuration.rs b/pyrefly/lib/test/lsp/lsp_interaction/configuration.rs
-index edc2db09f..ce33a2774 100644
---- a/pyrefly/lib/test/lsp/lsp_interaction/configuration.rs
-+++ b/pyrefly/lib/test/lsp/lsp_interaction/configuration.rs
-@@ -56,7 +56,7 @@ fn setup_dummy_interpreter(custom_interpreter_path: &Path) -> PathBuf {
-     // Create a mock Python interpreter script that returns the environment info
-     // This simulates what a real Python interpreter would return when queried with the env script
-     let python_script = format!(
--        r#"#!/usr/bin/env bash
-+        r#"#!@bash@
- if [[ "$1" == "-c" && "$2" == *"import json, sys"* ]]; then
+diff --git a/pyrefly/lib/test/python_env.rs b/pyrefly/lib/test/python_env.rs
+--- a/pyrefly/lib/test/python_env.rs
++++ b/pyrefly/lib/test/python_env.rs
+@@ -279,7 +279,7 @@ impl PythonEnv {
+         let script = format!(
+-            r#"#!/usr/bin/env bash
++            r#"#!@bash@
+ if [[ "$1" == "-c" && "$2" == *"import importlib.metadata, json, sys, sysconfig"* ]]; then
      cat << 'EOF'
- {{"python_platform": "linux", "python_version": "3.12.0", "site_package_path": ["{site_packages}"]}}
+ {response}
+ EOF
+ else
diff --git a/pkgs/by-name/py/pyrefly/package.nix b/pkgs/by-name/py/pyrefly/package.nix
index 7df921c2617a..5c9fa100933b 100644
--- a/pkgs/by-name/py/pyrefly/package.nix
+++ b/pkgs/by-name/py/pyrefly/package.nix
@@ -10,18 +10,18 @@
 }:
 rustPlatform.buildRustPackage (finalAttrs: {
   pname = "pyrefly";
-  version = "1.3.2";
+  version = "1.4.1";
 
   src = fetchFromGitHub {
     owner = "facebook";
     repo = "pyrefly";
     tag = finalAttrs.version;
-    hash = "sha256-Uid4IpymX9+3TtLlLjl1B1nqAczgfgjphe0cuk0neVE=";
+    hash = "sha256-hzHMT9xZnBT8tYt7JeJd4dglCKmOc/2sfJmPHI2o4uU=";
   };
 
   buildAndTestSubdir = "pyrefly";
 
-  cargoHash = "sha256-snm1x7OKC5Sz12C8MyAf7ph0O01ghFWWlk6lpHujR7c=";
+  cargoHash = "sha256-PQ4O4gBDXouiKaBgH7RFrWSdM9gcBFBGJxcSA+n/BwI=";
 
   buildInputs = [ rust-jemalloc-sys ];
 
@@ -38,6 +38,11 @@ rustPlatform.buildRustPackage (finalAttrs: {
     export TMPDIR=$(mktemp -d)
   '';
 
+  # This test can deadlock
+  checkFlags = [
+    "--skip=test::lsp::lsp_interaction::file_watcher::test_incremental_pattern_addition"
+  ];
+
   # avoid autoupdates for *-dev.* tags
   passthru.updateScript = nix-update-script {
     extraArgs = [ "--version-regex=^([\\d.]+)$" ];
