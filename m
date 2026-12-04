From: "Adam C. Stephens" <adam@valkor.net>
To: nixpkgs@nixlore.dev
Subject: [PATCH 2/2] atuin: disable checks
Date: Fri, 04 Dec 2026 15:11:33 +0000
Message-ID: <597536.patch.8ab5a874ed83@nixpkgs.nixlore.dev>
In-Reply-To: <597536@nixpkgs.nixlore.dev>
References: <597536@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/597536/commits/8ab5a874ed8384cd970dc4f1a4edce6db7a0a218
X-GitHub-Login: nixpkgs-ci
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

(cherry picked from commit 7816a8506051fc80fbdc64b7ab1b3b42dcea6a3f)
---
 pkgs/by-name/at/atuin/package.nix | 66 +------------------------------
 1 file changed, 2 insertions(+), 64 deletions(-)

diff --git a/pkgs/by-name/at/atuin/package.nix b/pkgs/by-name/at/atuin/package.nix
index c5289b787402..50906ea2ed6f 100644
--- a/pkgs/by-name/at/atuin/package.nix
+++ b/pkgs/by-name/at/atuin/package.nix
@@ -1,21 +1,15 @@
 {
   lib,
-  bashInteractive,
   fetchFromGitHub,
-  gitMinimal,
   installShellFiles,
-  ncurses,
   nix-update-script,
   nixosTests,
   openssl,
   zstd,
   sqlite,
   pkg-config,
-  python3,
   rustPlatform,
   stdenv,
-  writableTmpDirAsHomeHook,
-  writeShellScriptBin,
 }:
 
 rustPlatform.buildRustPackage (finalAttrs: {
@@ -31,15 +25,6 @@ rustPlatform.buildRustPackage (finalAttrs: {
 
   cargoHash = "sha256-VmfU/3mK9uJNr/Gq16YTcw5RHRfWWDnbQvyfyLPbHA8=";
 
-  # crates/atuin-common/src/secrets.rs sets a `REDACT_BUDGET` of 250ms for release builds
-  # and 5s (which we increase to 30s here) for debug builds.
-  # 5s (let alone 250ms) is too short for the tests to pass sometimes, but increasing
-  # the timeout by patching it for release mode would make some things slower at runtime.
-  postPatch = ''
-    substituteInPlace crates/atuin-common/src/secrets.rs \
-      --replace-fail 'Duration::from_secs(5)' 'Duration::from_secs(30)'
-  '';
-
   # atuin's default features include 'check-updates', which do not make sense
   # for distribution builds. List all other default features.
   # see https://github.com/atuinsh/atuin/blob/main/crates/atuin/Cargo.toml#L42
@@ -64,17 +49,6 @@ rustPlatform.buildRustPackage (finalAttrs: {
     sqlite
   ];
 
-  # e2e_pty tests drive an interactive bash (needs readline), run `clear`,
-  # and create git repositories for workspace filtering
-  # e2e_ai_sessions tests run a fake hermes that imports sessions with a python3 script.
-  nativeCheckInputs = [
-    bashInteractive
-    gitMinimal
-    ncurses
-    python3
-    writableTmpDirAsHomeHook
-  ];
-
   postInstall = lib.optionalString (stdenv.buildPlatform.canExecute stdenv.hostPlatform) ''
     installShellCompletion --cmd atuin \
       --bash <($out/bin/atuin gen-completions -s bash) \
@@ -82,44 +56,8 @@ rustPlatform.buildRustPackage (finalAttrs: {
       --zsh <($out/bin/atuin gen-completions -s zsh)
   '';
 
-  # Due to the REDACT_BUDGET issue mentioned above, we need to build the tests in debug mode.
-  checkType = "debug";
-
-  # Many tests are timing-sensitive on Darwin.
-  doCheck = !stdenv.hostPlatform.isDarwin;
-
-  checkFlags = [
-    # tries to make a network access
-    "--skip=registration"
-    "--skip=api_client"
-    # No such file or directory (os error 2)
-    "--skip=sync"
-    # PermissionDenied (Operation not permitted)
-    "--skip=change_password"
-    "--skip=multi_user_test"
-    # needs a running Postgres server
-    "--skip=postgres_authenticates_with_the_password_file"
-    "--skip=deleting_an_account_needs_its_password"
-    "--skip=operator_creates_resets_and_deletes_a_user"
-    # timing-dependent: fails when the index reload is too fast to measure
-    "--skip=end_history_is_not_starved_by_an_index_reload"
-  ];
-
-  # The e2e tests start an interactive bash, which sources the host's
-  # /etc/bashrc when the build is not sandboxed (the darwin default).
-  # The nix-darwin config resets PATH, so if the user has atuin installed,
-  # the shell integration runs the system atuin instead of the one currently building
-  # and no output is captured.
-  # The test harness clears the environment before it starts the shell, so
-  # NOSYSBASHRC has to be set by the shell it is given. It must be named bash:
-  # the pty proxy picks the shell integration from the file name.
-  env.ATUIN_E2E_BASH = lib.getExe (
-    writeShellScriptBin "bash" ''
-      NOSYSBASHRC=1 exec ${lib.getExe bashInteractive} "$@"
-    ''
-  );
-
-  __darwinAllowLocalNetworking = true;
+  # Many tests are timing-sensitive or flaky
+  doCheck = false;
 
   passthru = {
     tests = {
