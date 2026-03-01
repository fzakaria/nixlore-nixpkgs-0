From: "Defelo" <mail@defelo.de>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/2] radicle-tui: fix tests
Date: Sun, 01 Mar 2026 19:04:53 +0000
Message-ID: <495583.patch.b09d28bcbeba@nixpkgs.nixlore.dev>
In-Reply-To: <495583@nixpkgs.nixlore.dev>
References: <495583@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/495583/commits/b09d28bcbeba41438f5a52afdae714e004a682ea
X-GitHub-Login: nixpkgs-ci
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

(cherry picked from commit f8efbb7d52d23f60804ca0f3ca487c081885a142)
---
 pkgs/by-name/ra/radicle-tui/package.nix | 37 +++----------------------
 1 file changed, 4 insertions(+), 33 deletions(-)

diff --git a/pkgs/by-name/ra/radicle-tui/package.nix b/pkgs/by-name/ra/radicle-tui/package.nix
index 8e16edbd5adc..abce58f12e98 100644
--- a/pkgs/by-name/ra/radicle-tui/package.nix
+++ b/pkgs/by-name/ra/radicle-tui/package.nix
@@ -5,6 +5,7 @@
   stdenv,
   libiconv,
   zlib,
+  gitMinimal,
   radicle-node,
   makeBinaryWrapper,
 }:
@@ -35,39 +36,9 @@ rustPlatform.buildRustPackage (finalAttrs: {
       --replace-fail "GIT_COMMIT_TIME={commit_time}" "GIT_COMMIT_TIME=$(<.git_time)"
   '';
 
-  nativeCheckInputs = [ radicle-node ];
-
-  checkFlags = [
-    "--skip=cli::can_be_executed"
-    "--skip=cli::empty_command_is_forwarded"
-    "--skip=cli::help_command_is_forwarded"
-    "--skip=cli::version_command_is_forwarded"
-    "--skip=commands::tui_inbox::cli::empty_operation"
-    "--skip=commands::tui_inbox::cli::empty_operation_is_not_forwarded"
-    "--skip=commands::tui_inbox::cli::empty_operation_is_not_forwarded_explicitly"
-    "--skip=commands::tui_inbox::cli::empty_operation_with_help_is_forwarded"
-    "--skip=commands::tui_inbox::cli::list_operation_is_not_forwarded"
-    "--skip=commands::tui_inbox::cli::list_operation_is_not_forwarded_explicitly"
-    "--skip=commands::tui_inbox::cli::list_operation_with_help_is_forwarded"
-    "--skip=commands::tui_inbox::cli::unknown_operation_show_is_forwarded"
-    "--skip=commands::tui_patch::cli::empty_operation"
-    "--skip=commands::tui_patch::cli::empty_operation_is_not_forwarded"
-    "--skip=commands::tui_patch::cli::empty_operation_is_not_forwarded_explicitly"
-    "--skip=commands::tui_patch::cli::empty_operation_with_help_is_forwarded"
-    "--skip=commands::tui_patch::cli::list_operation_is_not_forwarded"
-    "--skip=commands::tui_patch::cli::list_operation_is_not_forwarded_explicitly"
-    "--skip=commands::tui_patch::cli::list_operation_with_help_is_forwarded"
-    "--skip=commands::tui_patch::cli::unknown_operation_edit_is_forwarded"
-    "--skip=commands::tui_patch::cli::unknown_operation_is_not_forwarded"
-    "--skip=commands::tui_patch::cli::unknown_operation_show_is_forwarded"
-    "--skip=commands::tui_patch::review::test::app_with_single_file_multiple_hunks_can_be_constructed"
-    "--skip=commands::tui_patch::review::test::app_with_single_hunk_can_be_constructed"
-    "--skip=commands::tui_patch::review::test::first_hunk_is_selected_by_default"
-    "--skip=commands::tui_patch::review::test::hunk_can_be_selected"
-    "--skip=commands::tui_patch::review::test::hunks_are_rejected_by_default"
-    "--skip=commands::tui_patch::review::test::multiple_files_single_hunk_can_be_accepted"
-    "--skip=commands::tui_patch::review::test::single_file_multiple_hunks_only_last_can_be_accepted"
-    "--skip=commands::tui_patch::review::test::single_file_single_hunk_can_be_accepted"
+  nativeCheckInputs = [
+    gitMinimal
+    radicle-node
   ];
 
   nativeBuildInputs = [ makeBinaryWrapper ];
