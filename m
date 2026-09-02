From: "lucasew" <lucas59356@gmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/2] tirith: 0.3.3 -> 0.4.1
Date: Wed, 02 Sep 2026 19:02:24 +0000
Message-ID: <559243.patch.aaae716536d6@nixpkgs.nixlore.dev>
In-Reply-To: <559243@nixpkgs.nixlore.dev>
References: <559243@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/559243/commits/aaae716536d68ab35dfffc9312b8f20d2ac8390e
X-GitHub-Login: lucasew
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Diff: https://github.com/sheeki03/tirith/compare/v0.3.3...v0.4.1

Changelog: https://github.com/sheeki03/tirith/blob/v0.4.1/CHANGELOG.md

Skip crate tests that need a real /bin/sh owner, POSIX ACLs,
ptrace, or a git checkout. Do not run crates/tirith/tests.

Assisted-by: Grok Build (xAI Grok 4.6)
---
 pkgs/by-name/ti/tirith/package.nix | 27 ++++++++++++++++++++++++---
 1 file changed, 24 insertions(+), 3 deletions(-)

diff --git a/pkgs/by-name/ti/tirith/package.nix b/pkgs/by-name/ti/tirith/package.nix
index 3cdb6e678b53..7969d296cfb3 100644
--- a/pkgs/by-name/ti/tirith/package.nix
+++ b/pkgs/by-name/ti/tirith/package.nix
@@ -8,21 +8,26 @@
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
 
+  # crates/tirith/tests/* needs git, a PTY, network, or a writable home
+  cargoTestFlags = [
+    "--bins"
+  ];
+
   postPatch = ''
     # The bash_preexec_enforce tests require a shell with job control
     rm crates/tirith/tests/bash_preexec_enforce.rs
@@ -42,6 +47,22 @@ rustPlatform.buildRustPackage (final: {
     "--skip=init_zsh_output"
     # fails with: no such file or directory
     "--skip=cli::checkpoint::tests::restore_checkpoint_nonzero_on_partial_failure"
+    "--skip=cli::checkpoint::tests::run_command_preserves_multiple_argv_boundaries"
+    # nix sandbox: /bin/sh is not root-owned, no POSIX ACLs, HOME=/homeless-shelter, no ptrace
+    "--skip=cli::capsule::"
+    "--skip=cli::capsule_child::"
+    "--skip=cli::install::tests::"
+    "--skip=cli::selfupdate::tests::extract_tirith_binary"
+    "--skip=cli::selfupdate::tests::hermes_install_proof"
+    "--skip=cli::selfupdate::tests::lost_hermes_reproof"
+    "--skip=cli::setup::fs_helpers::tests::cli_runner"
+    "--skip=cli::setup::run_impl::tests::generated_tirith_bin"
+    "--skip=cli::setup::tools::tests::"
+    "--skip=cli::task_receipt_keys::"
+    "--skip=cli::fetch::tests::human_renderer_neutralizes_untrusted_terminal_controls"
+    "--skip=cli::gateway::tests::exact_launch_"
+    # tirith-threatdb-compile: needs a git checkout
+    "--skip=git_source_revision_and_tracked_cleanliness_are_enforced"
   ];
 
   nativeBuildInputs = lib.optionals (stdenv.buildPlatform.canExecute stdenv.hostPlatform) [
