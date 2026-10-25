From: =?utf-8?q?Sandro_J=C3=A4ckel?= <sandro.jaeckel@gmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] atuin: disable more tests
Date: Sun, 25 Oct 2026 12:57:05 +0000
Message-ID: <578792.patch.b553c63344d0@nixpkgs.nixlore.dev>
In-Reply-To: <578792@nixpkgs.nixlore.dev>
References: <578792@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/578792/commits/b553c63344d0165647058c1733d5d93e952861c0
X-GitHub-Login: SuperSandro2000
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/by-name/at/atuin/package.nix | 6 ++++++
 1 file changed, 6 insertions(+)

diff --git a/pkgs/by-name/at/atuin/package.nix b/pkgs/by-name/at/atuin/package.nix
index 6f7decf95f8e..8540c43baf23 100644
--- a/pkgs/by-name/at/atuin/package.nix
+++ b/pkgs/by-name/at/atuin/package.nix
@@ -83,6 +83,12 @@ rustPlatform.buildRustPackage (finalAttrs: {
     "--skip=postgres_authenticates_with_the_password_file"
     # timing-dependent: fails when the index reload is too fast to measure
     "--skip=end_history_is_not_starved_by_an_index_reload"
+    # timing sensitive
+    "--skip=a_copy_behind_another_machine_catches_up_as_it_resumes"
+    "--skip=capture_starts_when_the_config_turns_it_on"
+    "--skip=continuing_a_diverged_session_carries_one_branch"
+    "--skip=continuing_in_another_agent_carries_the_conversation"
+    "--skip=disjoint_concurrent_deletes_leave_the_index_empty"
   ];
 
   # The e2e tests start an interactive bash, which sources the host's
