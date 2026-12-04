From: "Gaetan Lepage" <gaetan@glepage.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] rerun: 0.44.0 -> 0.45.0
Date: Fri, 04 Dec 2026 08:15:21 +0000
Message-ID: <597404.patch.806f874a7e49@nixpkgs.nixlore.dev>
In-Reply-To: <597404@nixpkgs.nixlore.dev>
References: <597404@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/597404/commits/806f874a7e49970e65c148ba924e9e391b5ed72c
X-GitHub-Login: GaetanLepage
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Diff: https://github.com/rerun-io/rerun/compare/0.44.0...0.45.0

Changelog: https://github.com/rerun-io/rerun/blob/0.45.0/CHANGELOG.md

Assisted-by: Claude Code (claude-opus-5-5)
---
 pkgs/by-name/re/rerun/package.nix                      | 10 +++++-----
 .../python-modules/rerun-notebook/default.nix          |  2 +-
 pkgs/development/python-modules/rerun-sdk/default.nix  |  2 ++
 3 files changed, 8 insertions(+), 6 deletions(-)

diff --git a/pkgs/by-name/re/rerun/package.nix b/pkgs/by-name/re/rerun/package.nix
index 7e04ea5e0eca..9925f720e9cb 100644
--- a/pkgs/by-name/re/rerun/package.nix
+++ b/pkgs/by-name/re/rerun/package.nix
@@ -13,7 +13,7 @@
   python3,
   rustfmt,
   nasm,
-  wasm-bindgen-cli_0_2_129,
+  wasm-bindgen-cli_0_2_130,
 
   # buildInputs
   freetype,
@@ -42,7 +42,7 @@
 }:
 rustPlatform.buildRustPackage (finalAttrs: {
   pname = "rerun";
-  version = "0.44.0";
+  version = "0.45.0";
 
   __structuredAttrs = true;
 
@@ -55,7 +55,7 @@ rustPlatform.buildRustPackage (finalAttrs: {
     owner = "rerun-io";
     repo = "rerun";
     tag = finalAttrs.version;
-    hash = "sha256-AatIMTUjIUaZTD7MGMchnI0hE8XX9bw2Zsg3Z7hNaEs=";
+    hash = "sha256-3bOyKw0vo4G6yEnfhIYxI+G6Gyhz1EpcjstuBzpEoiw=";
   };
 
   postPatch =
@@ -75,7 +75,7 @@ rustPlatform.buildRustPackage (finalAttrs: {
           'f"--config={WORKSPACE_ROOT / '"'"'.cargo/config.toml'"'"'}",'
     '';
 
-  cargoHash = "sha256-hk2mt2jx3qBVfyQRmJoWYPM9a/OMSh6YNO2xLwMRNRo=";
+  cargoHash = "sha256-xEgsFnhyCKn3h29Enu9bjShXS3e0+WOmOfhJNYfFY/E=";
 
   cargoBuildFlags = [
     "--package"
@@ -128,7 +128,7 @@ rustPlatform.buildRustPackage (finalAttrs: {
     python3
     rustfmt
     nasm
-    wasm-bindgen-cli_0_2_129
+    wasm-bindgen-cli_0_2_130
   ];
 
   # NOTE: Without setting these environment variables the web-viewer
diff --git a/pkgs/development/python-modules/rerun-notebook/default.nix b/pkgs/development/python-modules/rerun-notebook/default.nix
index 20daf6aa851c..148d3786615b 100644
--- a/pkgs/development/python-modules/rerun-notebook/default.nix
+++ b/pkgs/development/python-modules/rerun-notebook/default.nix
@@ -21,7 +21,7 @@ buildPythonPackage (finalAttrs: {
     inherit (finalAttrs) version;
     format = "wheel";
     python = "py2.py3";
-    hash = "sha256-wOkaCS7ileDEBnzqNyQYUzUelK1Ku5nfxkVDAjD84Hs=";
+    hash = "sha256-xVXk322VMEPthmSr1me2q2HxJc2esfXgclt9jz6KDFU=";
   };
 
   pythonRelaxDeps = [
diff --git a/pkgs/development/python-modules/rerun-sdk/default.nix b/pkgs/development/python-modules/rerun-sdk/default.nix
index 913136e58340..b2ed98420f41 100644
--- a/pkgs/development/python-modules/rerun-sdk/default.nix
+++ b/pkgs/development/python-modules/rerun-sdk/default.nix
@@ -144,6 +144,7 @@ buildPythonPackage {
     # ConnectionError: Connection: connecting to server: transport error
     "test_batch_shape"
     "test_catalog_client_accepts_http_url"
+    "test_default_storage_directory"
     "test_isolated_streams"
     "test_roundtrip_parity"
     "test_send_dataframe_roundtrip"
@@ -206,6 +207,7 @@ buildPythonPackage {
     # not on `sys.path` as `scripts/ci` has no `__init__.py`.
     "scripts/ci/check_test_targets_test.py"
     "scripts/ci/mdlint_test.py"
+    "scripts/ci/test_numpy1.py"
 
     # "fixture 'benchmark' not found"
     "tests/python/log_benchmark/test_log_benchmark.py"
