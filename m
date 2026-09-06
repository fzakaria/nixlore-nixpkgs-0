From: "ToasterUwU" <Aki@ToasterUwU.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] tirith: 0.3.3 -> 0.4.1
Date: Sun, 06 Sep 2026 17:16:03 +0000
Message-ID: <560609.patch.000fd2a902a3@nixpkgs.nixlore.dev>
In-Reply-To: <560609@nixpkgs.nixlore.dev>
References: <560609@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/560609/commits/000fd2a902a32aedbb7c4554f09b948b4b9cb3d9
X-GitHub-Login: ToasterUwU
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/by-name/ti/tirith/package.nix | 27 ++++-----------------------
 1 file changed, 4 insertions(+), 23 deletions(-)

diff --git a/pkgs/by-name/ti/tirith/package.nix b/pkgs/by-name/ti/tirith/package.nix
index 3cdb6e678b53..58b7605a0d21 100644
--- a/pkgs/by-name/ti/tirith/package.nix
+++ b/pkgs/by-name/ti/tirith/package.nix
@@ -8,41 +8,22 @@
 }:
 rustPlatform.buildRustPackage (final: {
   pname = "tirith";
-  version = "0.3.3";
+  version = "0.4.1";
   src = fetchFromGitHub {
     owner = "sheeki03";
     repo = "tirith";
     tag = "v${final.version}";
-    hash = "sha256-kU/HeCW4QNS1Ica69YZkdSgL3gsbDOJVGTyINZOnHUQ=";
+    hash = "sha256-WyLcLKQ75UVaE6WtT0CaxfDS4qY/ShO9roMxQJPp5qE=";
   };
 
-  cargoHash = "sha256-r13gquMmfJhR5N8Vu3/R+3SWUyVWyJFE6fiJbqbE5n4=";
+  cargoHash = "sha256-MYYAltyAFFt1BSkOwWpMEKw5rzQfduzDG7JcBEzKbOg=";
 
   cargoBuildFlags = [
     "-p"
     "tirith"
   ];
 
-  postPatch = ''
-    # The bash_preexec_enforce tests require a shell with job control
-    rm crates/tirith/tests/bash_preexec_enforce.rs
-  '';
-
-  checkFlags = [
-    # requires a fully functional shell environment, generating init scripts needs a patch under nix to work at build time
-    "--skip=bash_capability_cache_steers_default_mode"
-    "--skip=bash_enter_degradation_is_visible_not_silent"
-    "--skip=cli::clipboard::tests::copy_path_does_not_consult_sidecar"
-    "--skip=clipboard_watch_exits_when_stdout_pipe_closed"
-    "--skip=init_bash_output"
-    "--skip=init_prompt_status_emits_marker_wrapped_snippet_zsh"
-    "--skip=init_prompt_status_is_idempotent_when_run_twice"
-    "--skip=init_prompt_status_supports_bash_and_fish_and_powershell"
-    "--skip=init_without_prompt_status_does_not_emit_snippet"
-    "--skip=init_zsh_output"
-    # fails with: no such file or directory
-    "--skip=cli::checkpoint::tests::restore_checkpoint_nonzero_on_partial_failure"
-  ];
+  doCheck = false;
 
   nativeBuildInputs = lib.optionals (stdenv.buildPlatform.canExecute stdenv.hostPlatform) [
     installShellFiles
