From: "Gaetan Lepage" <gaetan@glepage.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/2] rerun: 0.38.1 -> 0.39.0
Date: Mon, 12 Oct 2026 19:47:01 +0000
Message-ID: <573335.patch.50ebece3c611@nixpkgs.nixlore.dev>
In-Reply-To: <573335@nixpkgs.nixlore.dev>
References: <573335@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/573335/commits/50ebece3c61133ab2705853d62c7d2e55a1eab8d
X-GitHub-Login: GaetanLepage
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Diff: https://github.com/rerun-io/rerun/compare/0.38.1...0.39.0

Changelog: https://github.com/rerun-io/rerun/blob/0.39.0/CHANGELOG.md
---
 pkgs/by-name/re/rerun/package.nix             | 20 ++++++++-----------
 .../python-modules/rerun-notebook/default.nix |  2 +-
 .../python-modules/rerun-sdk/default.nix      | 16 +++------------
 3 files changed, 12 insertions(+), 26 deletions(-)

diff --git a/pkgs/by-name/re/rerun/package.nix b/pkgs/by-name/re/rerun/package.nix
index 05fbe5b3411e..0b92a343e0a0 100644
--- a/pkgs/by-name/re/rerun/package.nix
+++ b/pkgs/by-name/re/rerun/package.nix
@@ -35,12 +35,13 @@
   # More information can be found in there README:
   # https://raw.githubusercontent.com/rerun-io/rerun/5a9794990c4903c088ad77174e65eb2573162d97/crates/utils/re_analytics/README.md
   buildWebViewerFeatures ? [
+    "audio"
     "map_view"
   ],
 }:
 rustPlatform.buildRustPackage (finalAttrs: {
   pname = "rerun";
-  version = "0.38.1";
+  version = "0.39.0";
 
   __structuredAttrs = true;
 
@@ -53,7 +54,7 @@ rustPlatform.buildRustPackage (finalAttrs: {
     owner = "rerun-io";
     repo = "rerun";
     tag = finalAttrs.version;
-    hash = "sha256-PfF6GNNqwR0NOb5KA+8Fi3Cw4cknj9KgAIxf6YpAiVw=";
+    hash = "sha256-P3v+GhCBZfaym/yWnm9WP2y/0LSoW7wLYT6W5G4ZKF4=";
   };
 
   # The path in `build.rs` is wrong for some reason, so we patch it to make the passthru tests work
@@ -62,7 +63,7 @@ rustPlatform.buildRustPackage (finalAttrs: {
       --replace-fail '"rerun_sdk/rerun_cli/rerun"' '"rerun_sdk/rerun"'
   '';
 
-  cargoHash = "sha256-VlcaeETfNFQc3J+NKIkizUrC4CXsQbTOTHA1cpS2kv8=";
+  cargoHash = "sha256-18fYxWQA68e1LNxtpT0HwsQ3pNykxk5nemHYvne71OQ=";
 
   cargoBuildFlags = [
     "--package"
@@ -93,16 +94,11 @@ rustPlatform.buildRustPackage (finalAttrs: {
     if [[ " ''${cargoBuildFeatures[*]} " == *" web_viewer "* ]]; then
       # join the bash array into a comma-separated list for cargo's --features flag
       buildWebViewerFeaturesJoined=$(IFS=,; echo "''${buildWebViewerFeatures[*]}")
-      # Create the features option only if there are features to pass
-      buildWebViewerFeaturesCargoOption=()
-      if [[ -n "$buildWebViewerFeaturesJoined" ]]; then
-        buildWebViewerFeaturesCargoOption=("--features" "$buildWebViewerFeaturesJoined")
-        echo "Features passed to the web viewer build: $buildWebViewerFeaturesJoined"
-      else
-        echo "No features will be passed to the web viewer build"
-      fi
+      echo "Features passed to the web viewer build: '$buildWebViewerFeaturesJoined'"
       echo "Building the wasm web viewer for rerun's web_viewer feature"
-      cargo run -p re_dev_tools -- build-web-viewer --no-default-features "''${buildWebViewerFeaturesCargoOption[@]}" --release -g
+      # `--features` replaces re_viewer's default web features (`analytics,default_web`).
+      # Always pass it (even empty) so that analytics does not get enabled.
+      cargo run -p re_dev_tools -- build-web-viewer --features "$buildWebViewerFeaturesJoined" --release -g
     else
       echo "web_viewer feature not enabled, skipping web viewer build."
     fi
diff --git a/pkgs/development/python-modules/rerun-notebook/default.nix b/pkgs/development/python-modules/rerun-notebook/default.nix
index 3f4778b544e5..5f7b703d2191 100644
--- a/pkgs/development/python-modules/rerun-notebook/default.nix
+++ b/pkgs/development/python-modules/rerun-notebook/default.nix
@@ -22,7 +22,7 @@ buildPythonPackage (finalAttrs: {
     inherit (finalAttrs) version;
     format = "wheel";
     python = "py2.py3";
-    hash = "sha256-jLCIZJ9o8lRSJ3CYSHaDNwhRt2P1UJfTrFbaZ15AIXc=";
+    hash = "sha256-o21Ws8nP4BW7dF6w/lhDJKvdlMsvSMmfVyyK86Ccazc=";
   };
 
   pythonRelaxDeps = [
diff --git a/pkgs/development/python-modules/rerun-sdk/default.nix b/pkgs/development/python-modules/rerun-sdk/default.nix
index 83a03469f8ae..6f1ddc4f2c4b 100644
--- a/pkgs/development/python-modules/rerun-sdk/default.nix
+++ b/pkgs/development/python-modules/rerun-sdk/default.nix
@@ -4,7 +4,6 @@
   pkgs,
   buildPythonPackage,
   rerun,
-  python,
 
   # nativeBuildInputs
   rustPlatform,
@@ -97,16 +96,6 @@ buildPythonPackage {
 
   buildAndTestSubdir = "rerun_py";
 
-  # https://github.com/NixOS/nixpkgs/issues/289340
-  #
-  # Alternatively, one could
-  # dontUsePythonImportsCheck = true;
-  # dontUsePytestCheck = true;
-  postInstall = ''
-    rm $out/${python.sitePackages}/rerun_sdk.pth
-    ln -s rerun_sdk/rerun $out/${python.sitePackages}/rerun
-  '';
-
   pythonImportsCheck = [ "rerun" ];
 
   nativeCheckInputs = [
@@ -149,7 +138,6 @@ buildPythonPackage {
     "test_batch_shape"
     "test_isolated_streams"
     "test_roundtrip_parity"
-    "test_save_screenshot"
     "test_send_dataframe_roundtrip"
     "test_server_ephemeral_port"
     "test_server_failed_table_creation_does_not_leak_entry"
@@ -157,7 +145,6 @@ buildPythonPackage {
     "test_server_with_dataset_files"
     "test_server_with_dataset_prefix"
     "test_server_with_multiple_datasets"
-    "test_viewer_dies_on_client_close"
 
     # AttributeError: 'datetime.datetime' object has no attribute 'value'
     "test_lenses_time_extraction"
@@ -180,6 +167,9 @@ buildPythonPackage {
     # ConnectionError: Connection: connecting to server: transport error
     "rerun_py/tests/integration/test_dataloader_video_codecs.py"
 
+    # The headless viewer panics: "No graphics adapter was found for the enabled graphics backends"
+    "rerun_py/tests/integration/test_headless_viewer.py"
+
     # ValueError: Failed to read a metadata table: Parquet error: Invalid Parquet file. The
     # LeRobot fixture's .parquet files are Git LFS pointer files, not real binaries (rerun.src is
     # fetched without fetchLFS).
