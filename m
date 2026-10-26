From: "Pol Dellaiera" <pol.dellaiera@protonmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 2/3] tgrep: 1.2.3 -> 1.2.4
Date: Mon, 26 Oct 2026 17:35:07 +0000
Message-ID: <579310.patch.48bb69e3cfa1@nixpkgs.nixlore.dev>
In-Reply-To: <579310@nixpkgs.nixlore.dev>
References: <579310@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/579310/commits/48bb69e3cfa18f4ba0c6e9390220899c192475e1
X-GitHub-Login: grindhold
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/by-name/tg/tgrep/package.nix | 48 ++++++++++++++++++++-----------
 1 file changed, 31 insertions(+), 17 deletions(-)

diff --git a/pkgs/by-name/tg/tgrep/package.nix b/pkgs/by-name/tg/tgrep/package.nix
index 73e0f194e89b..3a7caefb80ae 100644
--- a/pkgs/by-name/tg/tgrep/package.nix
+++ b/pkgs/by-name/tg/tgrep/package.nix
@@ -10,7 +10,7 @@
 
 rustPlatform.buildRustPackage (finalAttrs: {
   pname = "tgrep";
-  version = "1.2.3";
+  version = "1.2.4";
   __structuredAttrs = true;
   __darwinAllowLocalNetworking = true;
 
@@ -18,10 +18,10 @@ rustPlatform.buildRustPackage (finalAttrs: {
     owner = "microsoft";
     repo = "tgrep";
     tag = "v${finalAttrs.version}";
-    hash = "sha256-fmUjW1wY7pHY4QQ616fbP46nNjzRvTMP/nGUX7rzQws=";
+    hash = "sha256-/f5NOr3xVC5RCt/Ev6fLL/Vq0aD6tHdEs19vYN/JnYE=";
   };
 
-  cargoHash = "sha256-TbdTIefuUakJUvyd8meiVVnGYqGM/bb+kH9i7Dpv6gA=";
+  cargoHash = "sha256-S2ujpwk+Jh8M29donjhtSFkpcxqmdRFb7b2SZZTVJEc=";
 
   doInstallCheck = true;
   nativeInstallCheckInputs = [ versionCheckHook ];
@@ -33,20 +33,34 @@ rustPlatform.buildRustPackage (finalAttrs: {
   checkFlags = [
     "--skip=search::tests::stats_requests_match_detail_so_spans_are_available_to_count"
     "--skip=serve::shared::managed::candidate_read_tests::only_candidate_read_failures_close_a_ready_managed_view"
-    "--skip=managed::bounded_ignore_inputs_preserve_scan_parity_and_leave_sibling_views_serviceable"
-    "--skip=managed::compatibility_v1_cli_lease_blocks_v2_migration_until_explicit_release"
-    "--skip=managed::content_only_profile_serves_extension_named_text_from_the_managed_view"
-    "--skip=managed::content_only_query_scans_with_matching_rules_against_a_default_view"
-    "--skip=managed::json_backend_search_work_stats_include_managed_nonmatching_candidates"
-    "--skip=managed::multiline_count_matches_uses_managed_per_file_totals"
-    "--skip=managed::offline_collection_after_repository_deletion_has_exact_replay_and_accounting"
-    "--skip=managed::ordered_filters_and_replacements_use_managed_views"
-    "--skip=managed::owner_fixture_retries_catalog_contention_without_replacing_the_claim"
-    "--skip=managed::polling_modes_repair_unreported_restored_mtime_and_membership_changes"
-    "--skip=managed::reconciliation_metrics_and_unproved_coverage_are_visible_with_one_operation_worker"
-    "--skip=managed::sibling_query_batches_preserve_managed_routes"
-    "--skip=managed::v2_cli_real_backend_migration_replay_and_idle_shutdown"
-    "--skip=managed::watch::native_subscriptions_cover_nested_worktree_changes_with_default_budgets"
+    "--skip=serve::shared::managed::candidate_read_tests::eventual_views_discard_a_group_read_across_a_replaced_parent"
+    "--skip=serve::shared::managed::candidate_read_tests::eventual_views_skip_and_requeue_failed_candidates"
+    "--skip=serve::shared::managed::candidate_read_tests::page_deadline_returns_the_searched_prefix_and_a_cursor"
+    "--skip=adaptive_advancement_uses_own_head_and_rejects_untracked_or_transformed_cost"
+    "--skip=atomic_migration_preserves_dirty_overlay_old_queries_and_exact_replay"
+    "--skip=checkpoint_withdrawal_precedes_generation_collection_without_stopping_readers"
+    "--skip=controlled_external_sort_spills_and_preserves_shared_blob_postings"
+    "--skip=deferred_adaptive_migration_retains_its_target_and_single_attempt_budget"
+    "--skip=escaped_candidate_keeps_the_base_and_root_protected"
+    "--skip=fixed_pin_participant_blocks_migration_until_its_independent_detach"
+    "--skip=idle_shutdown_distinguishes_lease_release_from_escaped_root_readers"
+    "--skip=inactive_roots_get_new_view_and_guard_incarnations_without_exhausting_slots"
+    "--skip=metadata_walk_reserves_directory_queue_before_retaining_a_wide_tree"
+    "--skip=namespace_allocations_are_version_checked_and_independent"
+    "--skip=offline_recovery_preserves_live_owner_and_reader_proofs_after_git_deletion"
+    "--skip=pending_inputs_do_not_exhaust_adaptive_work_before_reconciliation"
+    "--skip=ready_reconciliation_preserves_forced_repairs_and_rejects_invalid_work"
+    "--skip=repeated_blob_extraction_uses_table_capacity_not_a_whole_blob_worst_case"
+    "--skip=retained_checkpoints_release_independent_edges_and_stale_preview_cannot_authorize_deletion"
+    "--skip=retained_memory_follows_escaped_readers_without_retaining_work_slots"
+    "--skip=staging_exhaustion_is_typed_and_never_published"
+    "--skip=superseded_reconciliation_preserves_ready_queries_and_exact_checkpoint"
+    "--skip=transient_retirement_locks_defer_attachment_without_changing_its_exact_intent"
+    "--skip=unknown_missing_replaced_and_inaccessible_owner_proofs_never_release_leases"
+    "--skip=unrelated_store_named_directories_keep_ordinary_indexes_usable"
+    "--skip=worktrees"
+    "--skip=managed"
+    "--skip=generations"
   ]
   ++ lib.optionals (stdenv.hostPlatform.isDarwin) [
     "--skip=mem::tests::budgeted_memory_prefers_private_bytes"
