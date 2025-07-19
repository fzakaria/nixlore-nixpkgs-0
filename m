From: "Franz Pletz" <fpletz@fnordicwalking.de>
To: nixpkgs@nixlore.dev
Subject: [PATCH 2/2] sudo-rs: add version and manpage check, update skips
Date: Sat, 19 Jul 2025 06:35:11 +0000
Message-ID: <426590.patch.48f4ea43f243@nixpkgs.nixlore.dev>
In-Reply-To: <426590@nixpkgs.nixlore.dev>
References: <426590@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/426590/commits/48f4ea43f243ae6da65277405fed586009351d90
X-GitHub-Login: nixpkgs-ci
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

(cherry picked from commit 039a503e7f65649a5f7290be64df9f273c35344b)
---
 pkgs/by-name/su/sudo-rs/package.nix | 17 +++++++++++++----
 1 file changed, 13 insertions(+), 4 deletions(-)

diff --git a/pkgs/by-name/su/sudo-rs/package.nix b/pkgs/by-name/su/sudo-rs/package.nix
index 0335c1e11804..e4a141ea1c99 100644
--- a/pkgs/by-name/su/sudo-rs/package.nix
+++ b/pkgs/by-name/su/sudo-rs/package.nix
@@ -4,6 +4,7 @@
   installShellFiles,
   nix-update-script,
   nixosTests,
+  versionCheckHook,
   pam,
   rustPlatform,
   tzdata,
@@ -42,7 +43,6 @@ rustPlatform.buildRustPackage (finalAttrs: {
   checkFlags = map (t: "--skip=${t}") [
     # Those tests make path assumptions
     "common::command::test::test_build_command_and_args"
-    "common::context::tests::test_build_context"
     "common::context::tests::test_build_run_context"
     "common::resolve::test::canonicalization"
     "common::resolve::tests::test_resolve_path"
@@ -59,14 +59,23 @@ rustPlatform.buildRustPackage (finalAttrs: {
     "system::interface::test::test_unix_user"
     "system::tests::test_get_user_and_group_by_id"
 
-    # This expects some PATH_TZINFO environment var
-    "env::environment::tests::test_tzinfo"
-
     # Unsure why those are failing
     "env::tests::test_environment_variable_filtering"
     "su::context::tests::invalid_shell"
   ];
 
+  nativeInstallCheckInputs = [ versionCheckHook ];
+
+  doInstallCheck = true;
+  # sudo binary fails because it checks if it is suid 0
+  versionCheckProgram = "${placeholder "out"}/bin/su";
+  versionCheckProgramArg = "--version";
+
+  postInstallCheck = ''
+    [ -e ${placeholder "out"}/share/man/man8/sudo.8.gz ] || \
+      ( echo "Error: Some manpages might be missing!"; exit 1 )
+  '';
+
   passthru = {
     updateScript = nix-update-script { };
     tests = nixosTests.sudo-rs;
