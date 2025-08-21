From: "Thierry Delafontaine" <delafthi@pm.me>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] codex: 0.22.0 -> 0.23.0
Date: Thu, 21 Aug 2025 13:29:33 +0000
Message-ID: <435576.patch.8ffe606188d6@nixpkgs.nixlore.dev>
In-Reply-To: <435576@nixpkgs.nixlore.dev>
References: <435576@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/435576/commits/8ffe606188d68603fd6ac6d4a341c640832e99f5
X-GitHub-Login: delafthi
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

- Remove python3 dependency as the login process is implemented in rust
- Move test environment setup to preCheck
- Add TERM=dumb for UI snapshot tests
- Reorganize checkFlags to separate Darwin-specific skips
---
 pkgs/by-name/co/codex/package.nix | 55 ++++++++++++++++---------------
 1 file changed, 28 insertions(+), 27 deletions(-)

diff --git a/pkgs/by-name/co/codex/package.nix b/pkgs/by-name/co/codex/package.nix
index 5486ff753c0b..fc5247c3dfed 100644
--- a/pkgs/by-name/co/codex/package.nix
+++ b/pkgs/by-name/co/codex/package.nix
@@ -7,70 +7,71 @@
   installShellFiles,
   nix-update-script,
   pkg-config,
-  python3,
   openssl,
   versionCheckHook,
   installShellCompletions ? stdenv.buildPlatform.canExecute stdenv.hostPlatform,
 }:
 rustPlatform.buildRustPackage (finalAttrs: {
   pname = "codex";
-  version = "0.22.0";
+  version = "0.23.0";
 
   src = fetchFromGitHub {
     owner = "openai";
     repo = "codex";
     tag = "rust-v${finalAttrs.version}";
-    hash = "sha256-JTwtydW8LLBH/55+8a/BbqlZtkXsFKbT8dGoDEAjk1c=";
+    hash = "sha256-JS2nRh3/MNQ0mfdr2/Q10sAB38yWBLpw2zFf0dJORuM=";
   };
 
   sourceRoot = "${finalAttrs.src.name}/codex-rs";
 
-  cargoHash = "sha256-3PljlyPfDsnjGmR/0iM7Fu1TnyDj31pKVcOU/izsL30=";
+  cargoHash = "sha256-HbhOiTO7qFp64v+Bb62V1LxPH7qeTnWwkJKPEN4Vx6c=";
 
   nativeBuildInputs = [
     installShellFiles
     pkg-config
   ];
 
-  buildInputs = [
-    openssl
-    # Required because of codex-rs/login/src/login_with_chatgpt.py
-    python3
-  ];
+  buildInputs = [ openssl ];
 
   nativeCheckInputs = [ gitMinimal ];
 
   __darwinAllowLocalNetworking = true;
-  env = {
+  preCheck = ''
     # Disables sandbox tests which want to access /usr/bin/touch
-    CODEX_SANDBOX = "seatbelt";
+    export CODEX_SANDBOX=seatbelt
     # Skips tests that require networking
-    CODEX_SANDBOX_NETWORK_DISABLED = 1;
-  };
+    export CODEX_SANDBOX_NETWORK_DISABLED=1
+    # Required by ui_snapshot_add_details and ui_snapshot_update_details_with_rename
+    export TERM=dumb
+    # Required by azure_overrides_assign_properties_used_for_responses_url and env_var_overrides_loaded_auth
+    export USER=test
+  '';
   checkFlags = [
-    # Wants to access /bin/zsh
-    "--skip=shell::tests::test_run_with_profile_escaping_and_execution"
     # Wants to access unix sockets
     "--skip=allow_unix_socketpair_recvfrom"
-    # Fails with 'stream ended unexpectedly: InternalAgentDied'
-    "--skip=includes_base_instructions_override_in_request"
-    "--skip=includes_user_instructions_message_in_request"
-    "--skip=originator_config_override_is_used"
-    "--skip=prefixes_context_and_instructions_once_and_consistently_across_requests"
-    # Fails with 'called `Result::unwrap()` on an `Err` value: NotPresent'
-    "--skip=azure_overrides_assign_properties_used_for_responses_url"
-    "--skip=env_var_overrides_loaded_auth"
+    # Needs access to python3. However, adding python3 to nativeCheckInputs doesn't resolve the issue
+    "--skip=python_multiprocessing_lock_works_under_sandbox"
     # Version 0.0.0 hardcoded
     "--skip=test_conversation_create_and_send_message_ok"
     "--skip=test_send_message_session_not_found"
     "--skip=test_send_message_success"
-    # Assertion fails
+    # Tests fail
     "--skip=diff_render::tests::ui_snapshot_add_details"
     "--skip=diff_render::tests::ui_snapshot_update_details_with_rename"
-    # Attempted to creat a NULL object
+  ]
+  ++ lib.optionals stdenv.hostPlatform.isDarwin [
+    # Wants to access /bin/zsh
+    "--skip=shell::tests::test_run_with_profile_escaping_and_execution"
+    # Requires access to the Apple system configuration
+    "--skip=azure_overrides_assign_properties_used_for_responses_url"
+    "--skip=env_var_overrides_loaded_auth"
+    "--skip=includes_base_instructions_override_in_request"
+    "--skip=includes_user_instructions_message_in_request"
+    "--skip=originator_config_override_is_used"
+    "--skip=per_turn_overrides_keep_cached_prefix_and_key_constant"
+    "--skip=overrides_turn_context_but_keeps_cached_prefix_and_key_constant"
+    "--skip=prefixes_context_and_instructions_once_and_consistently_across_requests"
     "--skip=test_apply_patch_tool"
-    # Needs access to python3. However, adding python3 to nativeCHeckInputs doesn't resolve the issue
-    "--skip=python_multiprocessing_lock_works_under_sandbox"
   ];
 
   postInstall = lib.optionalString installShellCompletions ''
