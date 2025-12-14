From: "Michael Daniels" <mdaniels5757@gmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 021/100] python3Packages.gradio: 5.49.1 -> 6.1.0
Date: Sun, 14 Dec 2025 03:00:53 +0000
Message-ID: <470595.patch.9c931abdf4a5@nixpkgs.nixlore.dev>
In-Reply-To: <470595@nixpkgs.nixlore.dev>
References: <470595@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/470595/commits/9c931abdf4a53bdd22b1eab3f30176f9be6c6a5e
X-GitHub-Login: StarryReverie
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Changelog: https://github.com/gradio-app/gradio/blob/gradio%406.1.0/CHANGELOG.md
---
 doc/release-notes/rl-2605.section.md          |  2 +
 .../gradio/conftest-skip-network-errors.py    |  2 +
 .../python-modules/gradio/default.nix         | 90 ++++++++++++++-----
 3 files changed, 71 insertions(+), 23 deletions(-)

diff --git a/doc/release-notes/rl-2605.section.md b/doc/release-notes/rl-2605.section.md
index 2314f939b856..71c9c8e66f22 100644
--- a/doc/release-notes/rl-2605.section.md
+++ b/doc/release-notes/rl-2605.section.md
@@ -20,6 +20,8 @@
 
 - `iroh` has been removed and split up into `iroh-dns-server` and `iroh-relay`.
 
+- `python3Packages.gradio` has been updated to version 6. See upstream's migration guide at https://www.gradio.app/main/guides/gradio-6-migration-guide.
+
 - All Log4Shell vulnerability scanners were removed, as they were all unmaintained upstream and are no longer relevant given that the vulnerability has been fixed upstream for several years.
 
 - `asio` (standalone version of `boost::asio`) has been updated from 1.24.0 to 1.36.0. Some breaking changes were introduced between these
diff --git a/pkgs/development/python-modules/gradio/conftest-skip-network-errors.py b/pkgs/development/python-modules/gradio/conftest-skip-network-errors.py
index a34ee1bbcd87..a11c461d2edb 100644
--- a/pkgs/development/python-modules/gradio/conftest-skip-network-errors.py
+++ b/pkgs/development/python-modules/gradio/conftest-skip-network-errors.py
@@ -43,6 +43,7 @@ def deny_network_access(*a, **kw):
 
 import httpx
 import requests
+import safehttpx
 import socket
 import urllib
 import urllib3
@@ -54,6 +55,7 @@ httpx.Request = deny_network_access
 requests.get = deny_network_access
 requests.head = deny_network_access
 requests.post = deny_network_access
+safehttpx.get = deny_network_access
 socket.socket.connect = deny_network_access
 urllib.request.Request = deny_network_access
 urllib.request.urlopen = deny_network_access
diff --git a/pkgs/development/python-modules/gradio/default.nix b/pkgs/development/python-modules/gradio/default.nix
index 1f250fa23a23..db5816d5c512 100644
--- a/pkgs/development/python-modules/gradio/default.nix
+++ b/pkgs/development/python-modules/gradio/default.nix
@@ -14,8 +14,8 @@
 
   # web assets
   zip,
-  nodejs,
-  pnpm_9,
+  nodejs_24,
+  pnpm_10,
   fetchPnpmDeps,
   pnpmConfigHook,
 
@@ -75,34 +75,38 @@
   vega-datasets,
   writableTmpDirAsHomeHook,
 }:
+let
+  nodejs = nodejs_24;
+  pnpm = pnpm_10.override { inherit nodejs; };
+in
 buildPythonPackage rec {
   pname = "gradio";
-  version = "5.49.1";
+  version = "6.1.0";
   pyproject = true;
 
   src = fetchFromGitHub {
     owner = "gradio-app";
     repo = "gradio";
     tag = "gradio@${version}";
-    hash = "sha256-tfjyu2yl+2ndPZWrsSrVf8qv2eqpU5ZJHVqM9saJVt4=";
+    hash = "sha256-CvlMZlZ0aN/oreCiSL7RCVz8hq9Q9EGPrnQMIxCTVUs=";
   };
 
   pnpmDeps = fetchPnpmDeps {
     inherit
       pname
+      pnpm
       version
       src
       ;
-    pnpm = pnpm_9;
-    fetcherVersion = 1;
-    hash = "sha256-XnCx34nbX+essVfXJlxvYB9/lnolAkF81Jp6dAOqr8E=";
+    fetcherVersion = 3;
+    hash = "sha256-Lk8B2nQsKHs7JP3tjZufghXI7VL7GYfC30e/gpSSd4M=";
   };
 
   pythonRelaxDeps = [
     "aiofiles"
     "gradio-client"
     "markupsafe"
-    "pillow"
+    "pydantic" # Requests >=2.11.10,<=2.12.4. Staging has it, master doesn't.
   ];
 
   pythonRemoveDeps = [
@@ -113,8 +117,9 @@ buildPythonPackage rec {
   nativeBuildInputs = [
     zip
     nodejs
+    pnpm
     pnpmConfigHook
-    pnpm_9
+    writableTmpDirAsHomeHook
   ];
 
   build-system = [
@@ -184,7 +189,6 @@ buildPythonPackage rec {
 
     # mock calls to `shutil.which(...)`
     (writeShellScriptBin "npm" "false")
-    writableTmpDirAsHomeHook
   ]
   ++ optional-dependencies.oauth
   ++ pydantic.optional-dependencies.email;
@@ -256,32 +260,55 @@ buildPythonPackage rec {
     # Flaky test (AssertionError when comparing to a fixed array)
     # https://github.com/gradio-app/gradio/issues/11620
     "test_auto_datatype"
-  ]
-  ++ lib.optionals stdenv.hostPlatform.isDarwin [
-    # TypeError: argument should be a str or an os.PathLike object where __fspath__ returns a str, not 'NoneType'
-    "test_component_example_values"
-    "test_component_functions"
-    "test_public_request_pass"
 
     # Failed: DID NOT RAISE <class 'ValueError'>
-    # test.conftest.NixNetworkAccessDeniedError
+    # (because it raises our NixNetworkAccessDeniedError)
     "test_private_request_fail"
-    "test_theme_builder_launches"
 
+    # TypeError: argument should be a str or an os.PathLike object where __fspath__ returns a str, not 'NoneType'
+    "test_component_example_values"
+    "test_public_request_pass"
+    "test_theme_builder_launches"
+  ]
+  ++ lib.optionals stdenv.hostPlatform.isDarwin [
     # flaky on darwin (depend on port availability)
     "test_all_status_messages"
+    "test_analytics_summary"
     "test_async_generators"
     "test_async_generators_interface"
     "test_async_iterator_update_with_new_component"
-    "test_concurrency_limits"
+    "test_blocks_close_closes_thread_properly"
+    "test_caching"
+    "test_caching_audio_with_progress"
+    "test_caching_image"
+    "test_caching_with_async_generators"
+    "test_caching_with_batch"
+    "test_caching_with_batch_multiple_outputs"
+    "test_caching_with_dict"
+    "test_caching_with_float_numbers"
+    "test_caching_with_generators"
+    "test_caching_with_generators_and_streamed_output"
+    "test_caching_with_mix_update"
+    "test_caching_with_non_io_component"
+    "test_caching_with_update"
+    "test_chat_interface_api_name"
+    "test_chat_interface_api_names_with_additional_inputs"
+    "test_component_returned"
+    "test_css_and_css_paths_parameters"
+    "test_custom_css"
     "test_default_concurrency_limits"
     "test_default_flagging_callback"
     "test_end_to_end"
     "test_end_to_end_cache_examples"
     "test_event_data"
     "test_every_does_not_block_queue"
+    "test_example_caching"
+    "test_example_caching_async"
     "test_example_caching_relaunch"
-    "test_example_caching_relaunch"
+    "test_example_caching_with_additional_inputs"
+    "test_example_caching_with_additional_inputs_already_rendered"
+    "test_example_caching_with_streaming"
+    "test_example_caching_with_streaming_async"
     "test_exit_called_at_launch"
     "test_file_component_uploads"
     "test_files_saved_as_file_paths"
@@ -290,17 +317,25 @@ buildPythonPackage rec {
     "test_info_and_warning_alerts"
     "test_info_isolation"
     "test_launch_analytics_does_not_error_with_invalid_blocks"
+    "test_mcp_streamable_http_client"
+    "test_mcp_streamable_http_client_with_progress_callback"
+    "test_multiple_file_flagging"
+    "test_multiple_messages"
     "test_no_empty_audio_files"
     "test_no_empty_image_files"
     "test_no_empty_video_files"
     "test_non_streaming_api"
     "test_non_streaming_api_async"
+    "test_no_postprocessing"
+    "test_no_preprocessing"
     "test_pil_images_hashed"
+    "test_post_process_file_blocked"
     "test_progress_bar"
     "test_progress_bar_track_tqdm"
     "test_queue_when_using_auth"
     "test_restart_after_close"
     "test_set_share_in_colab"
+    "test_setting_cache_dir_env_variable"
     "test_show_error"
     "test_simple_csv_flagging_callback"
     "test_single_request"
@@ -315,6 +350,7 @@ buildPythonPackage rec {
     "test_sync_generators"
     "test_time_to_live_and_delete_callback_for_state"
     "test_updates_stored_up_to_capacity"
+    "test_use_default_theme_as_fallback"
     "test_varying_output_forms_with_generators"
   ];
 
@@ -340,7 +376,10 @@ buildPythonPackage rec {
 
   pytestFlags = [
     "-x" # abort on first failure
-    #"-Wignore" # uncomment for debugging help
+    # "-Wignore" # uncomment for debugging help
+    # Requires writable media assets in /nix/store
+    "--deselect"
+    "test/components/test_video.py::TestVideo::test_component_functions"
   ];
 
   # check the binary works outside the build env
@@ -354,16 +393,21 @@ buildPythonPackage rec {
   # This is gradio without gradio-client and gradio-pdf
   passthru = {
     sans-reverse-dependencies =
-      (gradio.override (old: {
+      (gradio.override {
         gradio-client = null;
         gradio-pdf = null;
-      })).overridePythonAttrs
+      }).overridePythonAttrs
         (old: {
           pname = old.pname + "-sans-reverse-dependencies";
           pythonRemoveDeps = (old.pythonRemoveDeps or [ ]) ++ [ "gradio-client" ];
           doInstallCheck = false;
           doCheck = false;
+          postPatch = "";
           preCheck = "";
+          disabledTests = [ ];
+          disabledTestPaths = [ ];
+          disabledTestMarks = [ ];
+          pytestFlags = [ ];
           postInstall = ''
             shopt -s globstar
             for f in $out/**/*.py; do
