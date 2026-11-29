From: "Gaetan Lepage" <gaetan@glepage.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] rerun: 0.43.2 -> 0.44.0
Date: Sun, 29 Nov 2026 23:16:44 +0000
Message-ID: <595285.patch.e791514bbaaf@nixpkgs.nixlore.dev>
In-Reply-To: <595285@nixpkgs.nixlore.dev>
References: <595285@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/595285/commits/e791514bbaaf6ffd6e55fcb70e1a8658bb08eaae
X-GitHub-Login: GaetanLepage
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Diff: https://github.com/rerun-io/rerun/compare/0.43.2...0.44.0

Changelog: https://github.com/rerun-io/rerun/blob/0.44.0/CHANGELOG.md
---
 pkgs/by-name/re/rerun/package.nix              |  6 +++---
 .../python-modules/rerun-notebook/default.nix  |  2 +-
 .../python-modules/rerun-sdk/default.nix       | 18 +++++++++++++++---
 3 files changed, 19 insertions(+), 7 deletions(-)

diff --git a/pkgs/by-name/re/rerun/package.nix b/pkgs/by-name/re/rerun/package.nix
index 93793938cc87..7e04ea5e0eca 100644
--- a/pkgs/by-name/re/rerun/package.nix
+++ b/pkgs/by-name/re/rerun/package.nix
@@ -42,7 +42,7 @@
 }:
 rustPlatform.buildRustPackage (finalAttrs: {
   pname = "rerun";
-  version = "0.43.2";
+  version = "0.44.0";
 
   __structuredAttrs = true;
 
@@ -55,7 +55,7 @@ rustPlatform.buildRustPackage (finalAttrs: {
     owner = "rerun-io";
     repo = "rerun";
     tag = finalAttrs.version;
-    hash = "sha256-8rxmqpOZm8VS8sky71sh2eoUMrnlN8Ck/+g4PKJBGf4=";
+    hash = "sha256-AatIMTUjIUaZTD7MGMchnI0hE8XX9bw2Zsg3Z7hNaEs=";
   };
 
   postPatch =
@@ -75,7 +75,7 @@ rustPlatform.buildRustPackage (finalAttrs: {
           'f"--config={WORKSPACE_ROOT / '"'"'.cargo/config.toml'"'"'}",'
     '';
 
-  cargoHash = "sha256-qRBf5F5cse4s+Hd4uh+A2AEoQ11tQArpgcvRwkeRdmw=";
+  cargoHash = "sha256-hk2mt2jx3qBVfyQRmJoWYPM9a/OMSh6YNO2xLwMRNRo=";
 
   cargoBuildFlags = [
     "--package"
diff --git a/pkgs/development/python-modules/rerun-notebook/default.nix b/pkgs/development/python-modules/rerun-notebook/default.nix
index cdc98e3a231b..20daf6aa851c 100644
--- a/pkgs/development/python-modules/rerun-notebook/default.nix
+++ b/pkgs/development/python-modules/rerun-notebook/default.nix
@@ -21,7 +21,7 @@ buildPythonPackage (finalAttrs: {
     inherit (finalAttrs) version;
     format = "wheel";
     python = "py2.py3";
-    hash = "sha256-kUrM+FCbd4xzXgT8JIHbRwnOgwYYPhepKix9hatdhb4=";
+    hash = "sha256-wOkaCS7ileDEBnzqNyQYUzUelK1Ku5nfxkVDAjD84Hs=";
   };
 
   pythonRelaxDeps = [
diff --git a/pkgs/development/python-modules/rerun-sdk/default.nix b/pkgs/development/python-modules/rerun-sdk/default.nix
index de32cdcdb4fb..913136e58340 100644
--- a/pkgs/development/python-modules/rerun-sdk/default.nix
+++ b/pkgs/development/python-modules/rerun-sdk/default.nix
@@ -19,6 +19,7 @@
   # tests
   av,
   datafusion,
+  gitMinimal,
   inline-snapshot,
   polars,
   pytestCheckHook,
@@ -106,6 +107,7 @@ buildPythonPackage {
   nativeCheckInputs = [
     av
     datafusion
+    gitMinimal
     inline-snapshot
     polars
     pytestCheckHook
@@ -151,6 +153,7 @@ buildPythonPackage {
     "test_server_with_dataset_files"
     "test_server_with_dataset_prefix"
     "test_server_with_multiple_datasets"
+    "test_span_table_to_curation_loads_images_and_skips_missing_values"
 
     # AttributeError: 'datetime.datetime' object has no attribute 'value'
     "test_lenses_time_extraction"
@@ -163,6 +166,14 @@ buildPythonPackage {
     # expected "FFmpeg executable not found" error can be raised, so the
     # pytest.raises regex does not match (rerun.src is fetched without fetchLFS).
     "test_b_frames_without_ffmpeg_reports_missing_ffmpeg"
+
+    # RuntimeError: MP4 error: MP4 demux: MP4 error: ftyp not found. The mp4 asset is a Git LFS
+    # pointer, not the real video (rerun.src is fetched without fetchLFS).
+    "test_info_counts_gops"
+    "test_info_describes_the_source_file"
+    "test_info_ignores_the_reader_configuration"
+    "test_info_keyframes_match_the_stream"
+    "test_info_of_a_b_frame_source_needs_no_ffmpeg"
   ];
 
   disabledTestPaths = [
@@ -191,8 +202,9 @@ buildPythonPackage {
     # real binaries (rerun.src is fetched without fetchLFS).
     "rerun_py/tests/integration/test_hdf5_reader.py"
 
-    # ModuleNotFoundError: No module named 'mdlint'. It sits next to the test file, which is
+    # ModuleNotFoundError: No module named '...'. The module sits next to the test file, which is
     # not on `sys.path` as `scripts/ci` has no `__init__.py`.
+    "scripts/ci/check_test_targets_test.py"
     "scripts/ci/mdlint_test.py"
 
     # "fixture 'benchmark' not found"
@@ -202,8 +214,8 @@ buildPythonPackage {
     # ValueError: Failed to start Rerun server: Error loading RRD: couldn't decode "/build/source/tests/assets/rrd/dataset/file4.rrd"
     "rerun_py/tests/e2e_redap_tests"
 
-    # ConnectionError: Connection: connecting to server: transport error
-    "rerun_py/tests/api_sandbox/"
+    # ConnectionError: connecting to server: transport error (Connection)
+    "rerun_py/tests/unit/test_dataloader_source.py"
 
     # RuntimeError: Failed to load URDF file: No elements found. `so100.urdf` is a Git LFS
     # pointer file, not the real model (rerun.src is fetched without fetchLFS).
