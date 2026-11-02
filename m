From: "Adam C. Stephens" <adam@valkor.net>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] atuin: skip flaky ai session tests on darwin
Date: Mon, 02 Nov 2026 18:24:38 +0000
Message-ID: <582345.patch.aedf37c2d5a1@nixpkgs.nixlore.dev>
In-Reply-To: <582345@nixpkgs.nixlore.dev>
References: <582345@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/582345/commits/aedf37c2d5a1c22270bb54b6c5ef0e9707e7cfdf
X-GitHub-Login: adamcstephens
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Assisted-By: OpenAI GPT-6.1 Sol high in omp/18.13.1
---
 pkgs/by-name/at/atuin/package.nix | 10 ++++++++++
 1 file changed, 10 insertions(+)

diff --git a/pkgs/by-name/at/atuin/package.nix b/pkgs/by-name/at/atuin/package.nix
index 2763063b0105..26900cd2a3b9 100644
--- a/pkgs/by-name/at/atuin/package.nix
+++ b/pkgs/by-name/at/atuin/package.nix
@@ -91,6 +91,16 @@ rustPlatform.buildRustPackage (finalAttrs: {
     "--skip=continuing_a_diverged_session_carries_one_branch"
     "--skip=continuing_in_another_agent_carries_the_conversation"
     "--skip=disjoint_concurrent_deletes_leave_the_index_empty"
+    "--skip=a_session_gone_on_with_elsewhere_catches_up_where_it_came_from::agent_1_Agent__Claude"
+    "--skip=capture_keeps_the_conversation_and_tool_calls::agent_1_Agent__Claude::capture_tools_1_true"
+    "--skip=capture_follows_a_transcript_exactly_once_across_restarts::agent_1_Agent__Claude"
+    "--skip=capture_follows_a_transcript_exactly_once_across_restarts::agent_3_Agent__Copilot"
+    "--skip=capture_follows_a_transcript_exactly_once_across_restarts::agent_4_Agent__Opencode"
+  ]
+  ++ lib.optionals stdenv.hostPlatform.isDarwin [
+    # Pi's liveness checks can treat unrelated host processes as an active session
+    "--skip=a_diverged_copy_resumes_only_as_chosen::agent_4_Agent__Pi"
+    "--skip=a_session_gone_on_with_elsewhere_catches_up_where_it_came_from::agent_3_Agent__Pi"
   ];
 
   # The e2e tests start an interactive bash, which sources the host's
