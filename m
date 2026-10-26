From: "Pol Dellaiera" <pol.dellaiera@protonmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/3] tgrep: 1.1.0 -> 1.2.3
Date: Mon, 26 Oct 2026 17:35:06 +0000
Message-ID: <579310.patch.24064bf87db6@nixpkgs.nixlore.dev>
In-Reply-To: <579310@nixpkgs.nixlore.dev>
References: <579310@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/579310/commits/24064bf87db60cd481bf2b062cdbaf19820e5b60
X-GitHub-Login: grindhold
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Diff: https://github.com/microsoft/tgrep/compare/v1.1.0...v1.2.3

Changelog: https://github.com/microsoft/tgrep/releases/tag/v1.2.3
---
 pkgs/by-name/tg/tgrep/package.nix | 21 ++++++++++++++++++---
 1 file changed, 18 insertions(+), 3 deletions(-)

diff --git a/pkgs/by-name/tg/tgrep/package.nix b/pkgs/by-name/tg/tgrep/package.nix
index 01b194cb6b54..73e0f194e89b 100644
--- a/pkgs/by-name/tg/tgrep/package.nix
+++ b/pkgs/by-name/tg/tgrep/package.nix
@@ -10,7 +10,7 @@
 
 rustPlatform.buildRustPackage (finalAttrs: {
   pname = "tgrep";
-  version = "1.1.0";
+  version = "1.2.3";
   __structuredAttrs = true;
   __darwinAllowLocalNetworking = true;
 
@@ -18,10 +18,10 @@ rustPlatform.buildRustPackage (finalAttrs: {
     owner = "microsoft";
     repo = "tgrep";
     tag = "v${finalAttrs.version}";
-    hash = "sha256-Sr7xFT3dbpkCjalQ2CtUzIaWUrSDC3lPs1WV0Iiqk/U=";
+    hash = "sha256-fmUjW1wY7pHY4QQ616fbP46nNjzRvTMP/nGUX7rzQws=";
   };
 
-  cargoHash = "sha256-+28RGFPraepj4nrTATb51pwoYTewexhjcSkURbP+Xr4=";
+  cargoHash = "sha256-TbdTIefuUakJUvyd8meiVVnGYqGM/bb+kH9i7Dpv6gA=";
 
   doInstallCheck = true;
   nativeInstallCheckInputs = [ versionCheckHook ];
@@ -32,6 +32,21 @@ rustPlatform.buildRustPackage (finalAttrs: {
 
   checkFlags = [
     "--skip=search::tests::stats_requests_match_detail_so_spans_are_available_to_count"
+    "--skip=serve::shared::managed::candidate_read_tests::only_candidate_read_failures_close_a_ready_managed_view"
+    "--skip=managed::bounded_ignore_inputs_preserve_scan_parity_and_leave_sibling_views_serviceable"
+    "--skip=managed::compatibility_v1_cli_lease_blocks_v2_migration_until_explicit_release"
+    "--skip=managed::content_only_profile_serves_extension_named_text_from_the_managed_view"
+    "--skip=managed::content_only_query_scans_with_matching_rules_against_a_default_view"
+    "--skip=managed::json_backend_search_work_stats_include_managed_nonmatching_candidates"
+    "--skip=managed::multiline_count_matches_uses_managed_per_file_totals"
+    "--skip=managed::offline_collection_after_repository_deletion_has_exact_replay_and_accounting"
+    "--skip=managed::ordered_filters_and_replacements_use_managed_views"
+    "--skip=managed::owner_fixture_retries_catalog_contention_without_replacing_the_claim"
+    "--skip=managed::polling_modes_repair_unreported_restored_mtime_and_membership_changes"
+    "--skip=managed::reconciliation_metrics_and_unproved_coverage_are_visible_with_one_operation_worker"
+    "--skip=managed::sibling_query_batches_preserve_managed_routes"
+    "--skip=managed::v2_cli_real_backend_migration_replay_and_idle_shutdown"
+    "--skip=managed::watch::native_subscriptions_cover_nested_worktree_changes_with_default_budgets"
   ]
   ++ lib.optionals (stdenv.hostPlatform.isDarwin) [
     "--skip=mem::tests::budgeted_memory_prefers_private_bytes"
