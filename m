From: "Moraxyc" <i@qaq.li>
To: nixpkgs@nixlore.dev
Subject: [PATCH 2/2] codediff-watcher: fix build on darwin
Date: Wed, 02 Dec 2026 10:15:03 +0000
Message-ID: <596535.patch.90c12314a987@nixpkgs.nixlore.dev>
In-Reply-To: <596535@nixpkgs.nixlore.dev>
References: <596535@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/596535/commits/90c12314a987f4c363689ba4f8aa4821a8f9f8b8
X-GitHub-Login: nixpkgs-ci
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Assisted-by: Pi (Gemini 4 Hydrogen)
(cherry picked from commit 9e7fd62f798751442ae33472ffe7d07e6de57e3f)
---
 pkgs/by-name/co/codediff-watcher/package.nix | 53 ++++++++++++++++++++
 1 file changed, 53 insertions(+)

diff --git a/pkgs/by-name/co/codediff-watcher/package.nix b/pkgs/by-name/co/codediff-watcher/package.nix
index 9f8f3a4587de..28d4dbc40cca 100644
--- a/pkgs/by-name/co/codediff-watcher/package.nix
+++ b/pkgs/by-name/co/codediff-watcher/package.nix
@@ -1,5 +1,6 @@
 {
   lib,
+  stdenv,
   rustPlatform,
   fetchFromGitHub,
   git,
@@ -25,6 +26,58 @@ rustPlatform.buildRustPackage (finalAttrs: {
 
   nativeCheckInputs = [ git ];
 
+  # FSEvents cannot start a stream inside the Darwin build sandbox
+  checkFlags = lib.optionals stdenv.hostPlatform.isDarwin [
+    # tests/binary
+    "--skip=protocol::git_state_changes_cross_the_process_boundary"
+    "--skip=protocol::idle_repository_emits_only_ready"
+    "--skip=protocol::ready_precedes_refresh_and_both_are_complete_json_lines"
+    "--skip=protocol::refresh_write_to_closed_stdout_stops_process"
+    "--skip=protocol::repository_path_with_spaces_is_accepted"
+    "--skip=workload::mixed_repository_workload_stays_responsive"
+    # tests/event_delivery.rs
+    "--skip=continuous_edits_emit_without_waiting_for_quiet"
+    "--skip=same_size_overwrite_is_seen"
+    "--skip=two_thousand_overwrites_remain_worktree_only"
+    # tests/live.rs
+    "--skip=build_in_ignored_dir_triggers_nothing"
+    "--skip=create_directory_with_file"
+    "--skip=create_new_file"
+    "--skip=delete_tracked_file"
+    "--skip=edit_tracked_file"
+    "--skip=edit_untracked_file"
+    "--skip=git_add_triggers_index"
+    "--skip=git_branch_create_triggers_refs"
+    "--skip=git_checkout_branch_triggers_head"
+    "--skip=git_commit_all_triggers_index_and_refs"
+    "--skip=git_commit_triggers_refs"
+    "--skip=git_hooks_is_silent"
+    "--skip=git_objects_is_silent"
+    "--skip=git_reset_triggers_index"
+    "--skip=git_switch_branch_triggers_head"
+    "--skip=git_tag_triggers_refs"
+    "--skip=gitignore_change_triggers_worktree"
+    "--skip=lock_file_is_silent"
+    "--skip=reading_files_triggers_nothing"
+    "--skip=refresh_does_not_feed_itself"
+    "--skip=rename_tracked_file"
+    "--skip=write_to_gitignored_file"
+    "--skip=write_to_nested_ignored_dir"
+    # tests/watch_lifecycle.rs
+    "--skip=one_hundred_start_stop_cycles_leave_a_usable_watcher"
+    # tests/watch_scope.rs
+    "--skip=gitignore_changes_take_effect_without_restarting_the_watcher"
+    "--skip=info_exclude_changes_take_effect_without_restarting"
+    "--skip=nested_gitignore_changes_take_effect_without_restarting"
+    "--skip=removing_an_ignore_rule_starts_watching_that_directory"
+    # tests/worktree.rs
+    "--skip=worktree_add_triggers_index"
+    "--skip=worktree_branch_create_triggers_refs"
+    "--skip=worktree_commit_triggers_refs"
+    "--skip=worktree_edit_triggers_worktree"
+    "--skip=worktree_switch_triggers_head"
+  ];
+
   doInstallCheck = true;
   nativeInstallCheckInputs = [ versionCheckHook ];
 
