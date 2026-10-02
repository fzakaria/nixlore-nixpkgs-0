From: "Mrmaxmeier" <Mrmaxmeier@gmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] gitbutler: 0.19.9 -> 0.22.3
Date: Fri, 02 Oct 2026 08:16:50 +0000
Message-ID: <569348.patch.b285c27ac334@nixpkgs.nixlore.dev>
In-Reply-To: <569348@nixpkgs.nixlore.dev>
References: <569348@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/569348/commits/b285c27ac3342494bd4fe54efeed36336c5d64a3
X-GitHub-Login: Mrmaxmeier
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Assisted-by: Claude Code (Claude Opus 5.5)
---
 pkgs/by-name/gi/gitbutler/package.nix | 36 ++++++++++++++++++++-------
 1 file changed, 27 insertions(+), 9 deletions(-)

diff --git a/pkgs/by-name/gi/gitbutler/package.nix b/pkgs/by-name/gi/gitbutler/package.nix
index d7a8c8951054..f60e2e0f0c29 100644
--- a/pkgs/by-name/gi/gitbutler/package.nix
+++ b/pkgs/by-name/gi/gitbutler/package.nix
@@ -1,6 +1,7 @@
 {
   lib,
   stdenv,
+  aws-lc,
   cacert,
   cargo-tauri,
   cmake,
@@ -15,6 +16,7 @@
   moreutils,
   nix-update-script,
   nodejs,
+  oniguruma,
   openssl,
   pkg-config,
   fetchPnpmDeps,
@@ -22,6 +24,7 @@
   pnpm_10,
   rust,
   rustPlatform,
+  sqlite,
   turbo,
   webkitgtk_4_1,
   wrapGAppsHook4,
@@ -32,13 +35,13 @@ let
 in
 rustPlatform.buildRustPackage (finalAttrs: {
   pname = "gitbutler";
-  version = "0.19.9";
+  version = "0.22.3";
 
   src = fetchFromGitHub {
     owner = "gitbutlerapp";
     repo = "gitbutler";
     tag = "release/${finalAttrs.version}";
-    hash = "sha256-hUxtvCxLB++33gKc+UNOAns3UFozWTETYJvEr+HcOgU=";
+    hash = "sha256-nW3yCbpbIhawLQVV+DptzGYiFBSKcyAP89NtDWHJM+0=";
   };
 
   # Let Tauri know what version we're building and deactivate the built-in updater
@@ -49,20 +52,29 @@ rustPlatform.buildRustPackage (finalAttrs: {
     jq '.
         | (.version = "${finalAttrs.version}")
         | (.bundle.createUpdaterArtifacts = false)
-        | (.bundle.externalBin = ["gitbutler-git-setsid", "gitbutler-git-askpass"])
+        | (.bundle.externalBin = ["gitbutler-git-askpass"])
       ' "$tauriConfRelease" | sponge "$tauriConfRelease"
 
     substituteInPlace apps/desktop/src/lib/backend/tauri.ts \
       --replace-fail 'checkUpdate = tauriCheck;' 'checkUpdate = () => null;'
+
+    # Test-generated installers keep a portable /usr/bin/env shebang, but
+    # the Nix build sandbox has no /usr/bin/env. Invoke them through bash.
+    substituteInPlace crates/but-debug/tests/debug/dump.rs \
+      --replace-fail 'Command::new(&installer)' 'Command::new("bash").arg(&installer)'
+
+    # gix-testtools executes these fixtures directly in the build sandbox.
+    mapfile -d "" fixtureScripts < <(find crates -path '*/tests/fixtures/*' -name '*.sh' -print0)
+    patchShebangs "''${fixtureScripts[@]}"
   '';
 
-  cargoHash = "sha256-7dF865YPcVp/g6PUs5QRaU3wZ0UmlAgaPGhHsIjIZPY=";
+  cargoHash = "sha256-XRc2yok9K7f/vRAqgO78JUq/U36XSiUeOINupfOOSjw=";
 
   pnpmDeps = fetchPnpmDeps {
     inherit (finalAttrs) pname version src;
     inherit pnpm;
     fetcherVersion = 4;
-    hash = "sha256-SqIf61KryWEvrw9rqA4UXTS+DCe08o+LqT4s1o9cPVE=";
+    hash = "sha256-aqz9IbpvG0zOz7cQWpRzEtqLAgI250dN2bBTp1wBhkE=";
   };
 
   nativeBuildInputs = [
@@ -83,8 +95,11 @@ rustPlatform.buildRustPackage (finalAttrs: {
   ++ lib.optional stdenv.hostPlatform.isDarwin makeBinaryWrapper;
 
   buildInputs = [
-    libgit2
+    aws-lc
+    (libgit2.override { withExperimentalSha256 = true; })
+    oniguruma
     openssl
+    sqlite
   ]
   ++ lib.optional stdenv.hostPlatform.isDarwin curl
   ++ lib.optionals stdenv.hostPlatform.isLinux [
@@ -113,12 +128,9 @@ rustPlatform.buildRustPackage (finalAttrs: {
     # `Expecting driver to be located at "../../target/debug/gitbutler-cli" - we also assume a certain crate location`
     # We're not (usually) building in debug mode and always have a different target directory, so...
     "gitbutler-branch-actions"
-    "gitbutler-stack"
     "gitbutler-edit-mode"
     "gitbutler-operating-modes"
     "gitbutler-project"
-    "but-cherry-apply"
-    "but-worktrees"
   ]
   ++ [
     "--"
@@ -146,6 +158,12 @@ rustPlatform.buildRustPackage (finalAttrs: {
     "new_from_project_handle_keeps_repo_cached"
     # darwin: Error: timeout waiting for matching event
     "track_directory_changes_after_rename"
+    # Git's graph rendering differs from the expected snapshot.
+    "init::with_workspace::remote_trailing_local_stack"
+    # TUI snapshots depend on the system's desktop file associations.
+    "command::legacy::status::tui::tests::open_tests::"
+    # These tests require builtin programs gated on debug_assertions.
+    "command::open::"
   ];
 
   env = {
