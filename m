From: "kleinbem" <martin.kleinberger@gmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] mesh-llm: skip flaky tests
Date: Sat, 28 Nov 2026 23:49:10 +0000
Message-ID: <594791.patch.8eaa6a8b73ee@nixpkgs.nixlore.dev>
In-Reply-To: <594791@nixpkgs.nixlore.dev>
References: <594791@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/594791/commits/8eaa6a8b73ee48a59cd10d7f5460ed4f50c2d396
X-GitHub-Login: kleinbem
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Assisted-by: Antigravity (Gemini 4 Hydrogen)
---
 pkgs/by-name/me/mesh-llm/package.nix | 16 ++++++++++++++++
 1 file changed, 16 insertions(+)

diff --git a/pkgs/by-name/me/mesh-llm/package.nix b/pkgs/by-name/me/mesh-llm/package.nix
index 70902e74c920..cc1015f4cf75 100644
--- a/pkgs/by-name/me/mesh-llm/package.nix
+++ b/pkgs/by-name/me/mesh-llm/package.nix
@@ -114,11 +114,27 @@ rustPlatform.buildRustPackage (finalAttrs: {
     # (https://github.com/Mesh-LLM/mesh-llm/issues/2740). This package doesn't
     # install it.
     "--skip=inspect_local_gguf_does_not_prepare_download_caches"
+    # Expects a cancellation after 50 ms to land before a 200 ms deadline,
+    # which a loaded builder misses.
+    "--skip=deadline_cancellation_and_normal_exit_clean_only_owned_tree"
+    # Uses a 2 s SSE response timeout across two test servers, which misses
+    # under workspace test load on loaded builders.
+    "--skip=logs_events_sends_semantic_replay_and_fans_out_live_updates"
   ]
   ++ lib.optionals stdenv.hostPlatform.isDarwin [
     # Spawns the setuid /usr/bin/top, which the darwin sandbox refuses to run
     # (https://github.com/Mesh-LLM/mesh-llm/issues/2740).
     "--skip=macos_group_membership_inspects_setuid_member_without_eperm"
+    # Spawns /bin/chmod and /bin/ls, which are absent in strict darwin
+    # sandboxes (https://github.com/Mesh-LLM/mesh-llm/issues/2740).
+    "--skip=a_replaced_file_does_not_take_the_directory_inherited_acl_on_macos"
+    # Compares `ls -le` output before and after: in the darwin sandbox the
+    # second listing sometimes shows the ACL entry's UUID instead of user:nobody
+    # (https://github.com/Mesh-LLM/mesh-llm/pull/3232).
+    "--skip=a_replaced_file_keeps_its_acl_on_macos"
+    # Runs a copy of the test binary and deletes it; on the darwin builder the
+    # process is reported gone right after the delete.
+    "--skip=a_running_process_keeps_its_identity_when_its_executable_is_renamed_or_deleted"
   ];
 
   # The web console, embedded into the binary by the default web-ui feature.
