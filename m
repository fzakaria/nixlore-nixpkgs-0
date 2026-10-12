From: "Gaetan Lepage" <gaetan@glepage.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 2/2] python3Packages.lerobot: 0.6.0 -> 0.6.1
Date: Mon, 12 Oct 2026 18:27:09 +0000
Message-ID: <573305.patch.20d19d0a9d0b@nixpkgs.nixlore.dev>
In-Reply-To: <573305@nixpkgs.nixlore.dev>
References: <573305@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/573305/commits/20d19d0a9d0b40bdcab70bd8077e205418ebacab
X-GitHub-Login: GaetanLepage
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Diff: https://github.com/huggingface/lerobot/compare/v0.6.0...v0.6.1

Changelog: https://github.com/huggingface/lerobot/releases/tag/v0.6.1

Co-Assisted-By: Claude Opus 5.5 <noreply@anthropic.com>
---
 .../python-modules/lerobot/default.nix        | 40 ++++++++++++++-----
 .../lerobot/pyav-0-18-compat.patch            | 38 ++++++++++++++++++
 2 files changed, 69 insertions(+), 9 deletions(-)
 create mode 100644 pkgs/development/python-modules/lerobot/pyav-0-18-compat.patch

diff --git a/pkgs/development/python-modules/lerobot/default.nix b/pkgs/development/python-modules/lerobot/default.nix
index 1a1d6504b577..8f99973b4293 100644
--- a/pkgs/development/python-modules/lerobot/default.nix
+++ b/pkgs/development/python-modules/lerobot/default.nix
@@ -34,7 +34,7 @@
 
 buildPythonPackage (finalAttrs: {
   pname = "lerobot";
-  version = "0.6.0";
+  version = "0.6.1";
   pyproject = true;
   __structuredAttrs = true;
 
@@ -42,9 +42,24 @@ buildPythonPackage (finalAttrs: {
     owner = "huggingface";
     repo = "lerobot";
     tag = "v${finalAttrs.version}";
-    hash = "sha256-glTeELaebo5C6RethwYIHF4gB7CgKZlPr4wf45ih9cs=";
+    hash = "sha256-ajgEEV0RUp4sxlCz17lrdWNQ08kFmPEnk0VzSKEZ2uk=";
   };
 
+  patches = [
+    # PyAV>=18 removed the option/descriptor API (https://github.com/PyAV-Org/PyAV/commit/08d9f504d4)
+    # Codec option validation becomes a no-op, and codec availability is checked with get_codec().
+    ./pyav-0-18-compat.patch
+  ];
+
+  postPatch =
+    # PyAV>=19 returns AVRational (no __int__) instead of Fraction
+    ''
+      substituteInPlace src/lerobot/datasets/video_utils.py \
+        --replace-fail \
+          "int(video_stream.base_rate)" \
+          "int(float(video_stream.base_rate))"
+    '';
+
   build-system = [
     cmake
     setuptools
@@ -53,7 +68,6 @@ buildPythonPackage (finalAttrs: {
 
   pythonRelaxDeps = [
     "cmake"
-    "draccus"
     "numpy"
     "packaging"
     "setuptools"
@@ -113,12 +127,6 @@ buildPythonPackage (finalAttrs: {
     # ValueError: pix_fmt='yuv420p' is not supported by codec 'h264_vaapi'; supported pixel formats: ['vaapi']
     "test_vaapi_options"
 
-    # draccus.utils.ParsingError: Expected a dict with a 'type' key for ...
-    "test_reward_model_config_from_pretrained_roundtrip"
-
-    # TypeError: cannot create weak reference to 'str' object
-    "test_save_pretrained_round_trip_via_disk"
-
     # [Errno 1094995529] Invalid data found when processing input: '/build/source/tests/artifacts/encoded_videos/clip_4frames.mp4'
     "test_depth_encoder_config_sets_is_depth_map_true"
     "test_geometry_preserved"
@@ -130,8 +138,22 @@ buildPythonPackage (finalAttrs: {
     "test_three_clips_frame_count"
     "test_two_clips_frame_count"
 
+    # Codec option validation is a no-op without PyAV's descriptor API (see postPatch)
+    # Failed: DID NOT RAISE ValueError
+    "test_bool_on_numeric_option_raises"
+    "test_libsvtav1_crf_out_of_range_raises"
+    "test_libsvtav1_crf_rejects_python_float"
+    "test_libsvtav1_extra_crf_rejects_float"
+    "test_libsvtav1_extra_crf_rejects_fractional_string"
+    "test_libsvtav1_preset_out_of_range_raises"
+    "test_non_numeric_string_on_numeric_option_raises"
+    "test_numeric_out_of_range_raises"
+    "test_numeric_string_out_of_range_raises"
+    "test_validate_is_rerunnable"
+
     # RuntimeError: OpenCVCamera(/build/source/tests/artifacts/cameras/image_480x270.png) read failed
     "test_async_read"
+    "test_color_mode_conversion"
     "test_fourcc_with_camer"
     "test_read"
     "test_rotation"
diff --git a/pkgs/development/python-modules/lerobot/pyav-0-18-compat.patch b/pkgs/development/python-modules/lerobot/pyav-0-18-compat.patch
new file mode 100644
index 000000000000..e2b6d931ab00
--- /dev/null
+++ b/pkgs/development/python-modules/lerobot/pyav-0-18-compat.patch
@@ -0,0 +1,38 @@
+diff --git a/src/lerobot/datasets/pyav_utils.py b/src/lerobot/datasets/pyav_utils.py
+index 7b7d1e5d..c638c1fe 100644
+--- a/src/lerobot/datasets/pyav_utils.py
++++ b/src/lerobot/datasets/pyav_utils.py
+@@ -70,12 +70,12 @@ def get_codec(vcodec: str) -> av.codec.Codec | None:
+ 
+ 
+ @functools.cache
+-def _get_codec_options_by_name(vcodec: str) -> dict[str, av.option.Option]:
++def _get_codec_options_by_name(vcodec: str) -> dict[str, Any]:
+     """Private-option name → PyAV ``Option`` for *vcodec* (empty if unavailable)."""
+     codec = get_codec(vcodec)
+     if codec is None:
+         return {}
+-    return {opt.name: opt for opt in codec.descriptor.options}
++    return {opt.name: opt for opt in getattr(getattr(codec, "descriptor", None), "options", ())}
+ 
+ 
+ @functools.cache
+@@ -105,7 +105,7 @@ def detect_available_encoders_pyav(encoders: list[str] | str) -> list[str]:
+     return available
+ 
+ 
+-def _check_option_value(vcodec: str, label: str, value: Any, opt: av.option.Option) -> None:
++def _check_option_value(vcodec: str, label: str, value: Any, opt: Any) -> None:
+     """Range-check numeric *value* and choice-check string *value* against *opt*."""
+     type_name = opt.type.name
+     if type_name in FFMPEG_NUMERIC_OPTION_TYPES:
+@@ -212,8 +212,7 @@ def check_video_encoder_parameters_pyav(
+     Raises:
+         ValueError: on the first incompatibility encountered.
+     """
+-    options = _get_codec_options_by_name(vcodec)
+-    if not options:
++    if get_codec(vcodec) is None:
+         raise ValueError(f"Codec {vcodec!r} is not available in the bundled FFmpeg build")
+     _check_pixel_format(vcodec, pix_fmt)
+     if channels is not None:
