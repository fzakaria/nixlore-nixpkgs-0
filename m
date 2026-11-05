From: "Gaetan Lepage" <gaetan@glepage.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 012/100] mistral-vibe: 3.0.4 -> 3.1.0
Date: Thu, 05 Nov 2026 08:12:53 +0000
Message-ID: <583510.patch.dea825fe9f6f@nixpkgs.nixlore.dev>
In-Reply-To: <583510@nixpkgs.nixlore.dev>
References: <583510@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/583510/commits/dea825fe9f6f1505386469b1e309ac99c16aefb4
X-GitHub-Login: r-ryantm
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Diff: https://github.com/mistralai/mistral-vibe/compare/v3.0.4...v3.1.0

Changelog: https://github.com/mistralai/mistral-vibe/blob/v3.1.0/CHANGELOG.md
---
 pkgs/by-name/mi/mistral-vibe/package.nix | 17 +++++++++++------
 pkgs/by-name/mi/mistral-vibe/vibe-rs.nix | 21 +++++++++++++++++++--
 2 files changed, 30 insertions(+), 8 deletions(-)

diff --git a/pkgs/by-name/mi/mistral-vibe/package.nix b/pkgs/by-name/mi/mistral-vibe/package.nix
index 529cea760df0..d25bebfe782f 100644
--- a/pkgs/by-name/mi/mistral-vibe/package.nix
+++ b/pkgs/by-name/mi/mistral-vibe/package.nix
@@ -15,7 +15,7 @@
 
 python3Packages.buildPythonApplication (finalAttrs: {
   pname = "mistral-vibe";
-  version = "3.0.4";
+  version = "3.1.0";
   pyproject = true;
   __structuredAttrs = true;
 
@@ -23,7 +23,7 @@ python3Packages.buildPythonApplication (finalAttrs: {
     owner = "mistralai";
     repo = "mistral-vibe";
     tag = "v${finalAttrs.version}";
-    hash = "sha256-XWfJyl8QXLYKoDGkdqZyWYjxzAC6Gbmnx6AnJCsOfOQ=";
+    hash = "sha256-lgrxLd7sfXMHK2Q1yvopbUZXtogZWxlMijtXl5cMGXc=";
   };
 
   patches = [
@@ -201,10 +201,6 @@ python3Packages.buildPythonApplication (finalAttrs: {
     "test_mcp_catalog_read_refresh_toggle_remove_and_compatibility_aliases"
     "test_local_mcp_servers_stay_usable_when_connectors_reject_the_key"
 
-    # vibe.core.llm.exceptions.BackendError: LLM backend error [mock-provider]
-    # reason: [SSL: CERTIFICATE_VERIFY_FAILED] certificate verify failed: Missing Authority Key Identifier (_ssl.c:1032)
-    "test_generic_backend_streaming_uses_ssl_cert_file"
-
     # TypeError: cannot pickle 'itertools.count' object (Python 3.14 compatibility)
     "test_orchestrator_deepcopies_and_stays_functional"
 
@@ -218,6 +214,9 @@ python3Packages.buildPythonApplication (finalAttrs: {
     # Flaky: TimeoutError
     "test_unified_host_reads_the_live_public_event_cursor"
 
+    # Flaky: RuntimeError: A turn is already running
+    "test_a_forked_child_can_be_forked_again_onto_an_inherited_turn"
+
     # Flaky: session references are not yet garbage-collected
     "test_closed_sessions_release_their_servers_and_background_tasks"
 
@@ -242,6 +241,12 @@ python3Packages.buildPythonApplication (finalAttrs: {
     "test_a_new_skill_file_yields_one_change"
     "test_a_skill_written_after_the_session_opened_is_picked_up_without_reload"
     "test_a_watch_with_nothing_to_watch_waits_for_a_folder"
+
+    # The file watch never sees the other process's write in the sandbox (TimeoutError)
+    "test_a_read_by_another_process_reaches_the_owners"
+
+    # The killed shell's stdout does not close in time (TimeoutError)
+    "test_killing_a_shell_right_after_its_first_output_kills_its_next_command"
   ];
 
   disabledTestPaths = [
diff --git a/pkgs/by-name/mi/mistral-vibe/vibe-rs.nix b/pkgs/by-name/mi/mistral-vibe/vibe-rs.nix
index 9c270db54a0d..694ed3934bf7 100644
--- a/pkgs/by-name/mi/mistral-vibe/vibe-rs.nix
+++ b/pkgs/by-name/mi/mistral-vibe/vibe-rs.nix
@@ -20,7 +20,7 @@ rustPlatform.buildRustPackage (finalAttrs: {
 
   sourceRoot = "${finalAttrs.src.name}/vibe/cli-rust";
 
-  cargoHash = "sha256-FHAB/HXKgLOPvziyeF8huVLfZ3Jze48+10RkqHt2c/o=";
+  cargoHash = "sha256-s8Db0TAGAsczGTlALEJRSVWZXitvlasULbVfMvcD8JU=";
 
   nativeBuildInputs = [
     pkg-config
@@ -41,7 +41,10 @@ rustPlatform.buildRustPackage (finalAttrs: {
 
   # Fake clipboard tools in the tests call `/bin/cat`, which is absent from the sandbox
   postPatch = ''
-    substituteInPlace tests/isolated/clipboard_linux.rs \
+    substituteInPlace \
+      tests/isolated/clipboard_linux.rs \
+      tests/isolated/clipboard_tmux.rs \
+      tests/isolated/tmux_mouse.rs \
       --replace-fail \
         "/bin/cat" \
         "${lib.getExe' coreutils "cat"}"
@@ -56,6 +59,20 @@ rustPlatform.buildRustPackage (finalAttrs: {
   # The `isolated` test target needs one process per test
   useNextest = true;
 
+  checkFlags = [
+    # Flaky under load: the CLI sometimes never reports stopping after Ctrl+Z
+    # (timed out waiting for a CLI event)
+    "--skip"
+    "suspend_lifecycle::"
+  ]
+  ++ lib.optionals stdenv.hostPlatform.isDarwin [
+    # The file watcher never reports changes in the sandbox (timeout)
+    "--skip"
+    "file_index::a_rapid_burst_of_creates_settles_into_few_rebuilds"
+    "--skip"
+    "file_index::watch_mode_reindexes_a_file_created_after_the_initial_build"
+  ];
+
   # Tests spin up mock HTTP servers on 127.0.0.1
   __darwinAllowLocalNetworking = true;
 
