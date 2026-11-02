From: "Gaetan Lepage" <gaetan@glepage.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] seagoat: 1.2.0 -> 1.6.1
Date: Mon, 02 Nov 2026 18:30:17 +0000
Message-ID: <582346.patch.dbc559a53057@nixpkgs.nixlore.dev>
In-Reply-To: <582346@nixpkgs.nixlore.dev>
References: <582346@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/582346/commits/dbc559a530571e3c2a992a9fb2afb95f8ebb512a
X-GitHub-Login: GaetanLepage
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Diff: https://github.com/kantord/SeaGOAT/compare/v1.2.0...v1.6.1

Changelog: https://github.com/kantord/SeaGOAT/blob/v1.6.1/CHANGELOG.md
---
 pkgs/by-name/se/seagoat/failing_tests.nix | 74 +++++++++--------------
 pkgs/by-name/se/seagoat/package.nix       | 64 ++++++++++++++------
 2 files changed, 74 insertions(+), 64 deletions(-)

diff --git a/pkgs/by-name/se/seagoat/failing_tests.nix b/pkgs/by-name/se/seagoat/failing_tests.nix
index 303fe33955f5..80e30ed1b5e4 100644
--- a/pkgs/by-name/se/seagoat/failing_tests.nix
+++ b/pkgs/by-name/se/seagoat/failing_tests.nix
@@ -1,59 +1,41 @@
 [
-  # network access
-  "test_connecting_to_remote_server"
-  "test_does_not_crash_with_slash_in_request"
-  "test_query_codebase"
-  "test_status_endpoint_with_all_files_analyzed"
-  "test_status_endpoint_with_some_files_not_analyzed"
-  "test_status_2"
-  "test_stop"
-  "test_status_with_json_when_server_running"
-  "test_server_status_not_running_if_process_does_not_exist"
-  "test_query_codebase_no_results"
-  "test_servers_info_includes_version_and_server_details"
-  "test_query_files_endpoint"
-  "test_snapshot_results_with_real_repo"
-  "test_ignores_certain_branches"
+  # Require network access
+  "test_allows_limiting_how_many_files_are_automatically_analized"
   "test_analysis_results_are_persisted_between_runs"
+  "test_commit_messages_with_three_or_more_colons"
+  "test_connecting_to_remote_server"
   "test_damaged_cache_doesnt_crash_app_1"
   "test_damaged_cache_doesnt_crash_app_2"
-  "test_only_returns_supported_file_types"
-  "test_file_score_is_recalculated_when_needed"
   "test_does_not_crash_because_of_non_existent_files"
+  "test_does_not_crash_because_of_untracked_files_that_used_to_be_tracked"
+  "test_does_not_crash_with_slash_in_request"
+  "test_does_not_filter_stop_words_if_that_is_all_whats_in_the_query"
+  "test_file_change_many_times_is_first_result"
+  "test_file_score_is_recalculated_when_needed"
+  "test_filters_stop_words"
+  "test_finds_files_with_unusual_names"
   "test_ignored_files_is_really_ignored"
-  "test_allows_limiting_how_many_files_are_automatically_analized"
+  "test_ignores_certain_branches"
   "test_includes_all_matching_lines_from_line"
-  "test_search_is_case_insensitive"
-  "test_respects_file_extension_restrictions"
   "test_includes_context_lines_properly"
-  "test_ripgrep_respects_custom_ignore_patterns"
-  "test_filters_stop_words"
-  "test_does_not_filter_stop_words_if_that_is_all_whats_in_the_query"
-  "test_integration_test_without_color"
-  "test_integration_test_vimgrep_mode"
   "test_integration_test_no_results"
-  "test_server_is_not_running_error"
-  "test_reverse_ordering"
-  "test_file_returns_global_metadata_1"
-  "test_file_returns_global_metadata_2"
-  "test_important_files_are_analyzed_first"
-  "test_simple_regexp"
+  "test_integration_test_vimgrep_mode"
+  "test_integration_test_without_color"
+  "test_newer_change_can_beat_frequent_change_in_past"
+  "test_only_returns_supported_file_types"
+  "test_queries_that_look_like_options_are_patterns"
+  "test_query_codebase"
+  "test_query_codebase_no_results"
+  "test_query_files_endpoint"
   "test_regexp_combined_with_chroma"
+  "test_respects_file_extension_restrictions"
   "test_returns_file_list_1"
   "test_returns_file_list_2"
-  "test_file_change_many_times_is_first_result"
-  "test_newer_change_can_beat_frequent_change_in_past"
-  "test_commit_messages_with_three_or_more_colons"
-
-  # Compatibility issue with click 8.2
-  # https://github.com/kantord/SeaGOAT/issues/1021
-  "test_seagoat_warns_on_incomplete_accuracy"
-  "test_server_error_handling"
-  "test_server_does_not_exist_error"
-  "test_no_network_to_update"
-  "test_server_shows_error_when_folder_is_not_a_git_repo"
-
-  # These only assert that chardet mis-detects the given UTF-8 sequences,
-  # which it no longer does since chardet 6
-  "test_file_reader_does_not_crash_because_of_misdetected_utf8"
+  "test_ripgrep_respects_custom_ignore_patterns"
+  "test_searches_files_that_are_not_valid_utf8"
+  "test_search_is_case_insensitive"
+  "test_simple_regexp"
+  "test_snapshot_results_with_real_repo"
+  "test_status_endpoint_with_some_files_not_analyzed"
+  "test_uses_committed_version_of_files_with_uncommitted_changes"
 ]
diff --git a/pkgs/by-name/se/seagoat/package.nix b/pkgs/by-name/se/seagoat/package.nix
index 0b64bd03d2f6..e8d88aa53398 100644
--- a/pkgs/by-name/se/seagoat/package.nix
+++ b/pkgs/by-name/se/seagoat/package.nix
@@ -2,6 +2,9 @@
   lib,
   fetchFromGitHub,
   python3Packages,
+  rustPlatform,
+  cargo,
+  rustc,
 
   # tests
   gitMinimal,
@@ -14,7 +17,7 @@
 
 python3Packages.buildPythonApplication (finalAttrs: {
   pname = "seagoat";
-  version = "1.2.0";
+  version = "1.6.1";
   pyproject = true;
   __structuredAttrs = true;
 
@@ -22,50 +25,65 @@ python3Packages.buildPythonApplication (finalAttrs: {
     owner = "kantord";
     repo = "SeaGOAT";
     tag = "v${finalAttrs.version}";
-    hash = "sha256-ps+pwFOpCQWyI2SrOZSysq1kUeo53I2cfW2WC+SwccE=";
+    hash = "sha256-lsEu58GWdVdunip0n3fdrqjEABnpZDQ4iWtaIBb4M/U=";
   };
 
-  build-system = [ python3Packages.poetry-core ];
+  cargoDeps = rustPlatform.fetchCargoVendor {
+    inherit (finalAttrs) pname version src;
+    hash = "sha256-HYlUKQSUPcQknd+ie8OAyOfFHXifYS/TcuxLlhWYhLE=";
+  };
+
+  nativeBuildInputs = [
+    rustPlatform.cargoSetupHook
+    rustPlatform.maturinBuildHook
+    cargo
+    rustc
+  ];
 
   pythonRelaxDeps = [
+    "certifi"
     "chardet"
-    "chromadb"
-    "deepmerge"
-    "ollama"
-    "psutil"
-    "setuptools"
+    "openai"
+    "platformdirs"
     "stop-words"
   ];
 
   dependencies = with python3Packages; [
-    appdirs
-    blessed
+    certifi
     chardet
     chromadb
+    click
     deepmerge
     flask
-    gitpython
-    halo
     jsonschema
     mcp
-    nest-asyncio
     ollama
+    openai
+    orjson
+    packaging
+    platformdirs
     psutil
     pygments
-    python-dotenv
+    pyyaml
     requests
     stop-words
+    tqdm
     waitress
+    yaspin
   ];
 
+  pythonImportsCheck = [ "seagoat" ];
+
   nativeCheckInputs =
     with python3Packages;
     [
       pytestCheckHook
       freezegun
+      gitpython
       pytest-asyncio
       pytest-mock
-      pytest-snapshot
+      pytest-timeout
+      syrupy
     ]
     ++ [
       gitMinimal
@@ -74,6 +92,11 @@ python3Packages.buildPythonApplication (finalAttrs: {
       writableTmpDirAsHomeHook
     ];
 
+  pytestFlags = [
+    # The snapshot of the (disabled) test_snapshot_results_with_real_repo is unused
+    "--snapshot-warn-unused"
+  ];
+
   disabledTests = import ./failing_tests.nix;
 
   # require network access
@@ -81,9 +104,14 @@ python3Packages.buildPythonApplication (finalAttrs: {
     "tests/test_chroma.py"
   ];
 
-  preCheck = ''
-    git init
-  '';
+  preCheck =
+    # Prevent the source tree (without the compiled _native module) from shadowing the installed package
+    ''
+      rm -rf seagoat
+    ''
+    + ''
+      git init
+    '';
 
   __darwinAllowLocalNetworking = true;
 
