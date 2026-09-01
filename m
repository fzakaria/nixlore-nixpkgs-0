From: "Gaetan Lepage" <gaetan@glepage.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] rerun: 0.36.3 -> 0.37.0
Date: Tue, 01 Sep 2026 10:53:02 +0000
Message-ID: <558756.patch.055665af0a62@nixpkgs.nixlore.dev>
In-Reply-To: <558756@nixpkgs.nixlore.dev>
References: <558756@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/558756/commits/055665af0a628fb3bb9d7844d252cb766a82df23
X-GitHub-Login: GaetanLepage
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Diff: https://github.com/rerun-io/rerun/compare/0.36.3...0.37.0

Changelog: https://github.com/rerun-io/rerun/blob/0.37.0/CHANGELOG.md
---
 pkgs/by-name/re/rerun/package.nix                   |  6 +++---
 .../python-modules/rerun-notebook/default.nix       |  2 +-
 .../python-modules/rerun-sdk/default.nix            | 13 ++++++++-----
 3 files changed, 12 insertions(+), 9 deletions(-)

diff --git a/pkgs/by-name/re/rerun/package.nix b/pkgs/by-name/re/rerun/package.nix
index 29fc17a3d361..9692e58bca3e 100644
--- a/pkgs/by-name/re/rerun/package.nix
+++ b/pkgs/by-name/re/rerun/package.nix
@@ -40,7 +40,7 @@
 }:
 rustPlatform.buildRustPackage (finalAttrs: {
   pname = "rerun";
-  version = "0.36.3";
+  version = "0.37.0";
 
   __structuredAttrs = true;
 
@@ -53,7 +53,7 @@ rustPlatform.buildRustPackage (finalAttrs: {
     owner = "rerun-io";
     repo = "rerun";
     tag = finalAttrs.version;
-    hash = "sha256-oJduGAL+fqnQKEWIcpgH/X8F0+sW3BTF9x0nBco4Do4=";
+    hash = "sha256-KVKIUVKZlmDaD/U5u4wVg+uykhxE1olXNMl3O2pedWY=";
   };
 
   # The path in `build.rs` is wrong for some reason, so we patch it to make the passthru tests work
@@ -62,7 +62,7 @@ rustPlatform.buildRustPackage (finalAttrs: {
       --replace-fail '"rerun_sdk/rerun_cli/rerun"' '"rerun_sdk/rerun"'
   '';
 
-  cargoHash = "sha256-8rNIf6Rl7MYo+nk1qxOdmY8BmTKvjBb47Hk6xBeMIVE=";
+  cargoHash = "sha256-ivcvlypKgfYenS1Y4J39w7rtOCd0Btb8kyoflPz5vLw=";
 
   cargoBuildFlags = [
     "--package"
diff --git a/pkgs/development/python-modules/rerun-notebook/default.nix b/pkgs/development/python-modules/rerun-notebook/default.nix
index 83cbf23c84a5..283c91c4e589 100644
--- a/pkgs/development/python-modules/rerun-notebook/default.nix
+++ b/pkgs/development/python-modules/rerun-notebook/default.nix
@@ -22,7 +22,7 @@ buildPythonPackage (finalAttrs: {
     inherit (finalAttrs) version;
     format = "wheel";
     python = "py2.py3";
-    hash = "sha256-QYOfTf2PCEjLA0YI6G/HDtA3UlUkhV5t7fCdw9QU584=";
+    hash = "sha256-O5e4oxNZo6fI4x+0+4vl3saLATObRDL9Zx/+JKXJGCQ=";
   };
 
   pythonRelaxDeps = [
diff --git a/pkgs/development/python-modules/rerun-sdk/default.nix b/pkgs/development/python-modules/rerun-sdk/default.nix
index c09a4905d7ea..9763c5bcc8c7 100644
--- a/pkgs/development/python-modules/rerun-sdk/default.nix
+++ b/pkgs/development/python-modules/rerun-sdk/default.nix
@@ -137,6 +137,7 @@ buildPythonPackage {
     "test_asset_mode_timeline_type_timestamp_applies_to_index_chunk"
     "test_custom_entity_path_applies_to_every_chunk"
     "test_default_mode_produces_video_stream_chunks"
+    "test_optimize_only_coarsens_the_readers_gop_partition"
     "test_output_codec_same_as_source_stays_on_the_direct_path"
     "test_stream_mode_chunk_by_gop_false_emits_one_sample_per_chunk"
     "test_stream_mode_chunk_by_gop_true_packs_multiple_samples"
@@ -144,10 +145,7 @@ buildPythonPackage {
 
     # ConnectionError: Connection: connecting to server: transport error
     "test_batch_shape"
-    "test_decode_matrix"
-    "test_fixed_rate_sampling_duplicates_decode_correctly"
     "test_isolated_streams"
-    "test_off_grid_capture_rate_decodes_correctly"
     "test_roundtrip_parity"
     "test_save_screenshot"
     "test_send_dataframe_roundtrip"
@@ -163,9 +161,7 @@ buildPythonPackage {
 
     # av.InvalidDataError: the mp4 asset is a Git LFS pointer, not the real
     # video (rerun.src is fetched without fetchLFS).
-    "test_anchor_path_decodes_mid_gop_target"
     "test_collect_optimize_video_stream_summary"
-    "test_heuristic_fallback_when_is_keyframe_column_absent"
 
     # AssertionError: the Git LFS pointer mp4 asset fails to demux before the
     # expected "FFmpeg executable not found" error can be raised, so the
@@ -174,6 +170,13 @@ buildPythonPackage {
   ];
 
   disabledTestPaths = [
+    # av.InvalidDataError: every test builds its recording from the mp4 asset, which is a Git LFS
+    # pointer, not the real video (rerun.src is fetched without fetchLFS).
+    "rerun_py/tests/integration/test_dataloader_video.py"
+
+    # ConnectionError: Connection: connecting to server: transport error
+    "rerun_py/tests/integration/test_dataloader_video_codecs.py"
+
     # RuntimeError: MCAP error: Bad magic number. The .mcap test assets are
     # Git LFS pointer files, not real binaries (rerun.src is fetched without
     # fetchLFS).
