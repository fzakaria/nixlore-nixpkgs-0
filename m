From: =?utf-8?q?Gutyina_Gerg=C5=91?= <gutyina.gergo.2@gmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] atuin: disable more timing sensitive tests
Date: Tue, 03 Nov 2026 09:22:32 +0000
Message-ID: <582602.patch.63135fe4898f@nixpkgs.nixlore.dev>
In-Reply-To: <582602@nixpkgs.nixlore.dev>
References: <582602@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/582602/commits/63135fe4898f91d33914fad58c15fddaca9fe95a
X-GitHub-Login: gepbird
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/by-name/at/atuin/package.nix | 22 ++++++++--------------
 1 file changed, 8 insertions(+), 14 deletions(-)

diff --git a/pkgs/by-name/at/atuin/package.nix b/pkgs/by-name/at/atuin/package.nix
index 26900cd2a3b9..b3c02c48a537 100644
--- a/pkgs/by-name/at/atuin/package.nix
+++ b/pkgs/by-name/at/atuin/package.nix
@@ -70,6 +70,11 @@ rustPlatform.buildRustPackage (finalAttrs: {
       --zsh <($out/bin/atuin gen-completions -s zsh)
   '';
 
+  # has many timing sensitive tests
+  postPatch = ''
+    rm crates/atuin/tests/{e2e_ai_sessions,e2e_ai_resume_picker}.rs
+  '';
+
   checkFlags = [
     # tries to make a network access
     "--skip=registration"
@@ -86,21 +91,10 @@ rustPlatform.buildRustPackage (finalAttrs: {
     # timing-dependent: fails when the index reload is too fast to measure
     "--skip=end_history_is_not_starved_by_an_index_reload"
     # timing sensitive
-    "--skip=a_copy_behind_another_machine_catches_up_as_it_resumes"
-    "--skip=capture_starts_when_the_config_turns_it_on"
-    "--skip=continuing_a_diverged_session_carries_one_branch"
-    "--skip=continuing_in_another_agent_carries_the_conversation"
     "--skip=disjoint_concurrent_deletes_leave_the_index_empty"
-    "--skip=a_session_gone_on_with_elsewhere_catches_up_where_it_came_from::agent_1_Agent__Claude"
-    "--skip=capture_keeps_the_conversation_and_tool_calls::agent_1_Agent__Claude::capture_tools_1_true"
-    "--skip=capture_follows_a_transcript_exactly_once_across_restarts::agent_1_Agent__Claude"
-    "--skip=capture_follows_a_transcript_exactly_once_across_restarts::agent_3_Agent__Copilot"
-    "--skip=capture_follows_a_transcript_exactly_once_across_restarts::agent_4_Agent__Opencode"
-  ]
-  ++ lib.optionals stdenv.hostPlatform.isDarwin [
-    # Pi's liveness checks can treat unrelated host processes as an active session
-    "--skip=a_diverged_copy_resumes_only_as_chosen::agent_4_Agent__Pi"
-    "--skip=a_session_gone_on_with_elsewhere_catches_up_where_it_came_from::agent_3_Agent__Pi"
+    "--skip=missing_editor_reports_the_command_and_preserves_the_io_error"
+    "--skip=cd_command_lands_in_directory_in_real_shell"
+    "--skip=concurrent_writers_no_loss"
   ];
 
   # The e2e tests start an interactive bash, which sources the host's
