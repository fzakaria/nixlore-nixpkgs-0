From: "Gaetan Lepage" <gaetan@glepage.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] python3Packages.lerobot: 0.6.1 -> 0.7.0
Date: Wed, 11 Nov 2026 18:39:06 +0000
Message-ID: <586849.patch.3c1ddf7f0491@nixpkgs.nixlore.dev>
In-Reply-To: <586849@nixpkgs.nixlore.dev>
References: <586849@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/586849/commits/3c1ddf7f049187dc24ec2626997ed3bf5d328462
X-GitHub-Login: GaetanLepage
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Diff: https://github.com/huggingface/lerobot/compare/v0.6.1...v0.7.0

Changelog: https://github.com/huggingface/lerobot/releases/tag/v0.7.0
---
 .../python-modules/lerobot/default.nix        | 43 ++++++-------------
 1 file changed, 13 insertions(+), 30 deletions(-)

diff --git a/pkgs/development/python-modules/lerobot/default.nix b/pkgs/development/python-modules/lerobot/default.nix
index 4654231c0417..f5925c247703 100644
--- a/pkgs/development/python-modules/lerobot/default.nix
+++ b/pkgs/development/python-modules/lerobot/default.nix
@@ -11,6 +11,8 @@
   # dependencies
   draccus,
   einops,
+  filelock,
+  fsspec,
   gymnasium,
   huggingface-hub,
   numpy,
@@ -34,14 +36,14 @@
 
 buildPythonPackage (finalAttrs: {
   pname = "lerobot";
-  version = "0.6.1";
+  version = "0.7.0";
   pyproject = true;
 
   src = fetchFromGitHub {
     owner = "huggingface";
     repo = "lerobot";
     tag = "v${finalAttrs.version}";
-    hash = "sha256-ajgEEV0RUp4sxlCz17lrdWNQ08kFmPEnk0VzSKEZ2uk=";
+    hash = "sha256-2NUijbKINcC1p+lSnLHMiKYl+0DZKxFHX5vFr25vlS4=";
   };
 
   patches = [
@@ -50,27 +52,6 @@ buildPythonPackage (finalAttrs: {
     ./pyav-0-18-compat.patch
   ];
 
-  postPatch =
-    # PyAV>=19 returns AVRational (no __int__) instead of Fraction
-    ''
-      substituteInPlace src/lerobot/datasets/video_utils.py \
-        --replace-fail \
-          "int(video_stream.base_rate)" \
-          "int(float(video_stream.base_rate))"
-    ''
-    # huggingface-hub 2.x compatibility, pending upstream inclusion:
-    # https://github.com/huggingface/lerobot/pull/5145
-    + ''
-      substituteInPlace src/lerobot/datasets/lerobot_dataset.py \
-        --replace-fail \
-          "hub_api.upload_large_folder(" \
-          "hub_api.upload_folder("
-      substituteInPlace src/lerobot/jobs/hf.py tests/jobs/test_hf.py \
-        --replace-fail \
-          "import httpx" \
-          "from huggingface_hub.utils import httpx"
-    '';
-
   build-system = [
     cmake
     setuptools
@@ -79,18 +60,14 @@ buildPythonPackage (finalAttrs: {
 
   pythonRelaxDeps = [
     "cmake"
-    "datasets"
-    "huggingface-hub"
     "numpy"
-    "packaging"
-    "setuptools"
-    "torch"
-    "torchvision"
   ];
   dependencies = [
     cmake
     draccus
     einops
+    filelock
+    fsspec
     gymnasium
     huggingface-hub
     numpy
@@ -127,7 +104,7 @@ buildPythonPackage (finalAttrs: {
     "test_make_env_from_hub_with_trust"
     "test_policy_defaults"
     "test_save_and_load_pretrained"
-    "test_save_pretrained_with_state_dict"
+    "test_save_pretrained_single_file_artifact"
 
     # Hang indefinitely
     "test_aggregate_datasets"
@@ -147,6 +124,7 @@ buildPythonPackage (finalAttrs: {
     "test_reencode_video"
     "test_reencode_video_trim_window"
     "test_returns_all_stream_fields"
+    "test_stream_copy_declines_open_gop_keyframes"
     "test_stream_derived_keys_take_precedence_over_config"
     "test_three_clips_frame_count"
     "test_two_clips_frame_count"
@@ -164,6 +142,11 @@ buildPythonPackage (finalAttrs: {
     "test_numeric_string_out_of_range_raises"
     "test_validate_is_rerunnable"
 
+    # RuntimeError: --docker=true builds simulator images from a LeRobot source checkout
+    "test_docker_launch_builds_a_local_envhub_directory"
+    "test_docker_launch_selects_backend_from_overridden_config"
+    "test_docker_launch_serves_an_envhub_repository"
+
     # RuntimeError: OpenCVCamera(/build/source/tests/artifacts/cameras/image_480x270.png) read failed
     "test_async_read"
     "test_color_mode_conversion"
