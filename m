From: =?utf-8?q?Sandro_J=C3=A4ckel?= <sandro.jaeckel@gmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/2] esphome: 2026.9.1 -> 2026.10.1
Date: Sat, 31 Oct 2026 02:50:00 +0000
Message-ID: <581242.patch.d4df9a030282@nixpkgs.nixlore.dev>
In-Reply-To: <581242@nixpkgs.nixlore.dev>
References: <581242@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/581242/commits/d4df9a03028249ad04bd5f52ca86e81e2a5fca6c
X-GitHub-Login: SuperSandro2000
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Diff: https://github.com/esphome/esphome/compare/2026.9.1...2026.10.1

Changelog: https://github.com/esphome/esphome/releases/tag/2026.10.1
---
 pkgs/by-name/es/esphome/package.nix | 61 ++++++++++++-----------------
 1 file changed, 26 insertions(+), 35 deletions(-)

diff --git a/pkgs/by-name/es/esphome/package.nix b/pkgs/by-name/es/esphome/package.nix
index df59253a10b2..0f89b7533778 100644
--- a/pkgs/by-name/es/esphome/package.nix
+++ b/pkgs/by-name/es/esphome/package.nix
@@ -24,14 +24,14 @@ let
 in
 python.pkgs.buildPythonApplication (finalAttrs: {
   pname = "esphome";
-  version = "2026.9.1";
+  version = "2026.10.1";
   pyproject = true;
 
   src = fetchFromGitHub {
     owner = "esphome";
     repo = "esphome";
     tag = finalAttrs.version;
-    hash = "sha256-EqjmwBppfxh5+2edF94ZzptQveVekehZ6dBDj96Ddeg=";
+    hash = "sha256-JsPHa3aKHfSSdn31xGSn/+cKynQR8urmegDzCpZTjv0=";
   };
 
   patches = [
@@ -159,15 +159,6 @@ python.pkgs.buildPythonApplication (finalAttrs: {
       writableTmpDirAsHomeHook
     ];
 
-  disabledTestPaths = [
-    # platformio builds; requires networking for dependency resolution
-    "tests/integration"
-
-    # tries to dynamically patch platformio module
-    "tests/unit_tests/test_writer.py"
-    "tests/unit_tests/test_espidf_component.py"
-  ];
-
   postInstall =
     let
       argcomplete = lib.getExe' python.pkgs.argcomplete "register-python-argcomplete";
@@ -179,33 +170,33 @@ python.pkgs.buildPythonApplication (finalAttrs: {
         --fish <(${argcomplete} --shell fish esphome)
     '';
 
-  disabledTests = [
-    # tries to import platformio, which is wrapped in an fhsenv
-    "test_clean_build"
-    "test_clean_build_empty_cache_dir"
-    "test_clean_all"
-    "test_clean_all_partial_exists"
-    "test_get_platformio_config_returns_project_config"
-    "test_resolve_registry_version_raises_without_pkg_file"
+  disabledTestPaths = [
     # tries to use esptool, which is wrapped in an fhsenv
-    "test_upload_using_esptool_passes_crystal_callback"
-    "test_upload_using_esptool_path_conversion"
-    "test_upload_using_esptool_skips_missing_extra_flash_images"
-    "test_upload_using_esptool_with_file_path"
-    # AssertionError: Expected 'run_external_command' to have been called once. Called 0 times.
-    "test_run_platformio_cli_sets_environment_variables"
-    # Expects a full git clone
-    "test_clang_tidy_mode_full_scan"
-    "test_clang_tidy_mode_targeted_scan"
+    "tests/unit_tests/test_main.py::test_upload_using_esptool_passes_crystal_callback"
+    "tests/unit_tests/test_main.py::test_upload_using_esptool_path_conversion"
+    "tests/unit_tests/test_main.py::test_upload_using_esptool_skips_missing_extra_flash_images"
+    "tests/unit_tests/test_main.py::test_upload_using_esptool_with_file_path"
     # Patched to run platformio without the esphome wrapper
-    "test_run_platformio_cli_strips_win_long_path_prefix"
-    "test_run_platformio_cli_does_not_set_pythonexepath_without_strip"
-    "test_patch_file_downloader_recovers_against_real_server"
-    # 20261010: tests fail due to `AttributeError: 'NoneType' object has no attribute 'items'`
+    "tests/unit_tests/test_platformio_toolchain.py::test_run_platformio_cli_does_not_set_pythonexepath_without_strip"
+    "tests/unit_tests/test_platformio_toolchain.py::test_run_platformio_cli_sets_environment_variables"
+    "tests/unit_tests/test_platformio_toolchain.py::test_run_platformio_cli_strips_win_long_path_prefix"
     #  attempts to download a remote asset from github
-    "test_dynamic_widget_creates_correctly"
-    "test_dynamic_widget_type_use_define_is_registered"
-    "test_dynamic_widget_style_use_defines_are_registered"
+    "tests/component_tests/lvgl/test_list_outside_block.py::test_dynamic_widget_creates_correctly"
+    "tests/component_tests/lvgl/test_list_outside_block.py::test_dynamic_widget_type_use_define_is_registered"
+    "tests/component_tests/lvgl/test_list_outside_block.py::test_dynamic_widget_style_use_defines_are_registered"
+    # platformio builds; requires networking for dependency resolution
+    "tests/integration"
+    # tries to dynamically patch platformio module
+    "tests/unit_tests/test_writer.py"
+    "tests/unit_tests/test_espidf_component.py"
+    # depends on yamlrocks, which is not packaged in nixpkgs
+    "tests/script/test_sync_dependency_versions.py"
+    # expects PYTHONPATH to be set up in a very specific way
+    "tests/unit_tests/test_espidf_framework.py::test_install_tool_archives_extracts_pending_in_parallel"
+    # wants to access /dev/ttyUSB0
+    "tests/unit_tests/test_main.py::test_upload_using_esptool_arduino_toolchain"
+    # we are not always on apple silicon
+    "tests/unit_tests/test_platformio_pch_script.py::test_pch_script_gcc10_wrapper_on_apple_silicon"
   ];
 
   passthru = {
