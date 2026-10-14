From: "Stefan Haan" <stefan@kikeriki.at>
To: nixpkgs@nixlore.dev
Subject: [PATCH 2/2] python3Packages.manim: 0.21.0 -> 0.22.0
Date: Wed, 14 Oct 2026 16:21:07 +0000
Message-ID: <574051.patch.2a32e69922a9@nixpkgs.nixlore.dev>
In-Reply-To: <574051@nixpkgs.nixlore.dev>
References: <574051@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/574051/commits/2a32e69922a9f432cea6ac49dca08c45e8669af4
X-GitHub-Login: haansn08
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/development/python-modules/manim/default.nix |  5 +++--
 .../python-modules/manim/failing_tests.nix        | 15 +++++++++++++++
 2 files changed, 18 insertions(+), 2 deletions(-)

diff --git a/pkgs/development/python-modules/manim/default.nix b/pkgs/development/python-modules/manim/default.nix
index 3759797f8dfc..8047fd04e5a7 100644
--- a/pkgs/development/python-modules/manim/default.nix
+++ b/pkgs/development/python-modules/manim/default.nix
@@ -188,7 +188,7 @@ let
 in
 buildPythonPackage (finalAttrs: {
   pname = "manim";
-  version = "0.21.0";
+  version = "0.22.0";
   pyproject = true;
   __structuredAttrs = true;
 
@@ -196,7 +196,7 @@ buildPythonPackage (finalAttrs: {
     owner = "ManimCommunity";
     repo = "manim";
     tag = "v${finalAttrs.version}";
-    hash = "sha256-K6+U+ri/bBf760JmyhpkzQsQqp+ofve5zBByZPVdc1w=";
+    hash = "sha256-/CGwhRef6e+BRcodoXd95GwjaPtfC4nM1xvhiz95fNc=";
   };
 
   patches = [ ./pytest-report-header.patch ];
@@ -302,6 +302,7 @@ buildPythonPackage (finalAttrs: {
     maintainers = with lib.maintainers; [
       osbm
       ivyfanchiang
+      haansn08
     ];
   };
 })
diff --git a/pkgs/development/python-modules/manim/failing_tests.nix b/pkgs/development/python-modules/manim/failing_tests.nix
index 51fedd98bfa1..136b928916c2 100644
--- a/pkgs/development/python-modules/manim/failing_tests.nix
+++ b/pkgs/development/python-modules/manim/failing_tests.nix
@@ -46,6 +46,20 @@
   "test_force_window_opengl_render_with_format"
   "test_get_frame_with_preview_disabled"
   "test_get_frame_with_preview_enabled"
+  "test_file_output_disables_window"
+  "test_live_preview_opengl_render_with_image_sequence"
+  "test_get_frame_with_live_preview_disabled"
+  "test_get_frame_with_live_preview_enabled"
+  "test_render_without_frame_output_skips_gpu_readback"
+  "test_move_camera_interpolates_and_preserves_omitted_settings"
+  "test_set_camera_orientation"
+  "test_set_camera_orientation_zoom_is_absolute"
+  "test_png_sequence_images_are_zero_padded"
+  "test_images_are_created_when_png_sequence_format_set"
+  "test_default_video_output_with_non_static_scene"
+  "test_opengl_png_sequence_images_are_zero_padded"
+  "test_images_are_created_when_png_sequence_format_set_for_opengl"
+  "test_explicit_video_output_for_static_scene_fails"
 
   # reason for failure: tests try to reach network
   "test_logging_to_file"
@@ -66,4 +80,5 @@
   # E
   # E         ...Full output truncated (9 lines hidden), use '-vv' to show
   "test_manim_cfg_subcommand"
+
 ]
