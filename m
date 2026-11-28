From: "Gaetan Lepage" <gaetan@glepage.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] mistral-vibe: 3.1.4 -> 3.1.5
Date: Sat, 28 Nov 2026 13:10:16 +0000
Message-ID: <594565.patch.86b1cbd27956@nixpkgs.nixlore.dev>
In-Reply-To: <594565@nixpkgs.nixlore.dev>
References: <594565@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/594565/commits/86b1cbd27956e9a5afb21e025b7f547b816c20ec
X-GitHub-Login: GaetanLepage
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Diff: https://github.com/mistralai/mistral-vibe/compare/v3.1.4...v3.1.5

Changelog: https://github.com/mistralai/mistral-vibe/blob/refs/tags/v3.1.5/CHANGELOG.md
---
 pkgs/by-name/mi/mistral-vibe/package.nix | 77 ++----------------------
 pkgs/by-name/mi/mistral-vibe/vibe-rs.nix |  2 +-
 2 files changed, 7 insertions(+), 72 deletions(-)

diff --git a/pkgs/by-name/mi/mistral-vibe/package.nix b/pkgs/by-name/mi/mistral-vibe/package.nix
index 7386ed82e93f..025a1dae877e 100644
--- a/pkgs/by-name/mi/mistral-vibe/package.nix
+++ b/pkgs/by-name/mi/mistral-vibe/package.nix
@@ -15,14 +15,14 @@
 
 python3Packages.buildPythonApplication (finalAttrs: {
   pname = "mistral-vibe";
-  version = "3.1.4";
+  version = "3.1.5";
   pyproject = true;
 
   src = fetchFromGitHub {
     owner = "mistralai";
     repo = "mistral-vibe";
     tag = "v${finalAttrs.version}";
-    hash = "sha256-+mwC5GLZIAlKM5Ar6AtbXFAeTGeyLLbjDmza04tFJn8=";
+    hash = "sha256-yGJHCg4R9zOiY+tfxyOSCUOtqr7dBna59zcGSwp0WkI=";
   };
 
   patches = [
@@ -44,7 +44,7 @@ python3Packages.buildPythonApplication (finalAttrs: {
   cargoDeps = rustPlatform.fetchCargoVendor {
     inherit (finalAttrs) pname version src;
     sourceRoot = "${finalAttrs.src.name}/${finalAttrs.cargoRoot}";
-    hash = "sha256-AzZBYZrusBynp0HFJZyAgcRXjPXey+d8gMFR/4/3IO4=";
+    hash = "sha256-HGYTsDY9XOprkaJfPM7ECzyeugBGiGCwyYXr1UFvVxc=";
   };
 
   nativeBuildInputs = [
@@ -201,29 +201,9 @@ python3Packages.buildPythonApplication (finalAttrs: {
   '';
 
   disabledTests = [
-    # AssertionError: assert <MCPSourceStatus.UNAVAILABLE: 'unavailable'> is <MCPSourceStatus.ENABLED: 'enabled'>
-    "test_mcp_catalog_read_refresh_toggle_remove_and_compatibility_aliases"
-    "test_local_mcp_servers_stay_usable_when_connectors_reject_the_key"
-
     # TypeError: cannot pickle 'itertools.count' object (Python 3.14 compatibility)
     "test_orchestrator_deepcopies_and_stays_functional"
 
-    # The sandbox helper runs `python3 -I`, which cannot import the harness runtime
-    # assert 3 == 1
-    "test_a_sandbox_without_skills_of_its_own_needs_no_upload"
-
-    # An extra notification is emitted because connectors fail to load (no network)
-    "test_opening_a_unified_session_notifies_invalid_managed_config"
-
-    # Flaky: TimeoutError
-    "test_unified_host_reads_the_live_public_event_cursor"
-
-    # Flaky: RuntimeError: A turn is already running
-    "test_a_forked_child_can_be_forked_again_onto_an_inherited_turn"
-
-    # Flaky: session references are not yet garbage-collected
-    "test_closed_sessions_release_their_servers_and_background_tasks"
-
     # Both writes land in the same coarse filesystem timestamp tick, so the
     # (device, inode, mtime, size) fingerprint does not change
     "test_changes_when_file_changes"
@@ -231,58 +211,16 @@ python3Packages.buildPythonApplication (finalAttrs: {
     # TypeError: OTLPSpanExporter.__init__() got an unexpected keyword argument '_transport'
     # (requires opentelemetry-exporter-otlp-proto-http>=1.45.0)
     "test_trace_export_swaps_each_batch_and_keeps_tenant_headers"
-
-    # Disk usage is measured from allocated blocks, which depends on the build filesystem
-    # e.g. assert 512 >= 80000
-    "test_a_bucket_folder_that_is_no_worktree_goes_to_other_vibe_data"
-    "test_an_entry_with_an_unknown_device_is_still_counted"
-    "test_an_orphan_child_goes_to_other_vibe_data"
-    "test_a_subagent_child_folds_into_its_root_session"
-    "test_a_worktree_of_archived_sessions_only_is_a_leftover"
-    "test_a_write_during_the_last_turn_triggers_a_re_measure"
-    "test_legacy_folders_and_other_session_data_go_to_other_vibe_data"
-    "test_worktree_layout_bucket_unclaimed_and_not_a_bucket"
-    "test_a_home_behind_a_symlink_counts_each_history_once"
-    "test_measuring_around_excluded_folders_never_enters_a_junction"
-    "test_the_portable_walk_never_enters_a_junction"
-
-    # Failed: DID NOT RAISE WorkspaceTrustError
-    "test_a_name_longer_than_the_system_allows_is_an_error"
-    "test_a_path_inside_an_unreadable_folder_is_an_error"
-
-    # The fake stdio MCP server cannot be reached through the harness in the sandbox
-    # LocalToolFailure: `fake` is configured on this computer but could not be reached
-    "test_a_call_retunes_only_its_own_server"
-    "test_a_call_to_one_server_keeps_the_others_connected"
-    "test_an_allow_that_rests_on_read_only_is_checked_on_the_route_that_runs"
-    "test_a_real_server_that_outlasts_the_deadline_times_out"
-    "test_a_real_stdio_server_is_listed_and_called_through_the_harness"
-    "test_the_list_leaves_out_tools_the_user_turned_off"
   ]
   ++ lib.optionals stdenv.hostPlatform.isDarwin [
-    # AssertionError: assert 'alive' == 'gone'
-    "test_background_processes_answer_the_model_alike_on_the_host_and_in_a_sandbox"
-
-    # RuntimeError: Session lease file watcher did not start
-    "test_unified_lease_subscription_ends_with_its_connection"
-    "test_unified_lease_subscription_reports_held_sessions_then_changes"
-
-    # The skill file watcher never reports changes in the sandbox (TimeoutError)
-    "test_a_configured_skill_path_created_later_is_picked_up"
-    "test_a_new_skill_file_yields_one_change"
-    "test_a_skill_written_after_the_session_opened_is_picked_up_without_reload"
-    "test_a_watch_with_nothing_to_watch_waits_for_a_folder"
-
-    # The file watch never sees the other process's write in the sandbox (TimeoutError)
-    "test_a_read_by_another_process_reaches_the_owners"
-
     # The killed shell's stdout does not close in time (TimeoutError)
     "test_killing_a_shell_right_after_its_first_output_kills_its_next_command"
   ];
 
   disabledTestPaths = [
-    # ModuleNotFoundError: No module named 'mistralai.vibe' (mistralai-vibe-harness is not packaged)
-    "tests/app_server/test_session_api_rename.py"
+    # The app-server suite makes up ~96% of the test time, and many of its tests hang
+    # retrying model calls to the (unreachable) Mistral API in the sandbox
+    "tests/app_server"
 
     # These tests invoke uv run and fail to import the packaged pydantic extension.
     "tests/e2e/agent_loop_characterization/test_resume.py"
@@ -296,9 +234,6 @@ python3Packages.buildPythonApplication (finalAttrs: {
     "tests/e2e/test_cli_tui_streaming.py"
     "tests/e2e/test_cli_tui_tool_approval.py"
 
-    # Flaky: telemetry events are not received in the expected order
-    "tests/app_server/test_setup_oidc_telemetry.py"
-
     # ACP tests require network access
     "tests/acp/test_acp_entrypoint_smoke.py"
 
diff --git a/pkgs/by-name/mi/mistral-vibe/vibe-rs.nix b/pkgs/by-name/mi/mistral-vibe/vibe-rs.nix
index 36608c4c1a88..d2d79240f7f4 100644
--- a/pkgs/by-name/mi/mistral-vibe/vibe-rs.nix
+++ b/pkgs/by-name/mi/mistral-vibe/vibe-rs.nix
@@ -21,7 +21,7 @@ rustPlatform.buildRustPackage (finalAttrs: {
 
   sourceRoot = "${finalAttrs.src.name}/vibe/cli-rust";
 
-  cargoHash = "sha256-oKtjHXlWSnA/RHqWCmiy5ZOapX5J4LFYQEMqJN52Mr4=";
+  cargoHash = "sha256-DQIkrj/grVTh/4K5iSgqGd9gcWfcPhRKFqigmdlHv4s=";
 
   nativeBuildInputs = [
     pkg-config
