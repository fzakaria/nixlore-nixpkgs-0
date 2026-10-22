From: "kleinbem" <martin.kleinberger@gmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] buzz-cli: 0.1.0-unstable-2026-09-02 -> 0.5.28
Date: Thu, 22 Oct 2026 21:26:01 +0000
Message-ID: <577535.patch.34bc25a8ef17@nixpkgs.nixlore.dev>
In-Reply-To: <577535@nixpkgs.nixlore.dev>
References: <577535@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/577535/commits/34bc25a8ef17830f6958a68921267eb9f934ef1f
X-GitHub-Login: kleinbem
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Release notes: https://github.com/block/buzz/releases/tag/desktop-v0.5.28
Changes: https://github.com/block/buzz/compare/47d068e2109d077414cbf2f4f1c927f6d051037a...desktop-v0.5.28

The CLI crates have no releases of their own (their crate version stays
0.1.0); Buzz releases ship them with the desktop app. Build the workspace at
Buzz Desktop releases (desktop-v* tags) instead of main, and name the version
after the release.

The update script reads the releases through the GitHub API
(--use-github-releases): mobile releases tag the same repository far more
often, so the release feed nix-update reads by default rarely shows a desktop
release.

Add a persona-pack test (buzz pack runs without a relay) and the changelog.

Assisted-by: Claude Code (claude-opus-5-5)
Assisted-by: Claude Code (claude-fable-5-1)
---
 pkgs/by-name/bu/buzz-cli/package.nix | 58 +++++++++++++++++++++++++---
 1 file changed, 52 insertions(+), 6 deletions(-)

diff --git a/pkgs/by-name/bu/buzz-cli/package.nix b/pkgs/by-name/bu/buzz-cli/package.nix
index 88349638da3f..0f4596c6d5b1 100644
--- a/pkgs/by-name/bu/buzz-cli/package.nix
+++ b/pkgs/by-name/bu/buzz-cli/package.nix
@@ -2,24 +2,29 @@
   cacert,
   fetchFromGitHub,
   lib,
+  nix-update-script,
+  runCommand,
   rustPlatform,
   stdenv,
 }:
 
-rustPlatform.buildRustPackage {
+rustPlatform.buildRustPackage (finalAttrs: {
   pname = "buzz-cli";
-  version = "0.1.0-unstable-2026-09-02";
+  # The CLI crates have no releases of their own (their crate version stays
+  # 0.1.0 in every release): Buzz releases ship them with the desktop app, so
+  # this follows Buzz Desktop releases (desktop-v* tags).
+  version = "0.5.28";
   __structuredAttrs = true;
   __darwinAllowLocalNetworking = true;
 
   src = fetchFromGitHub {
     owner = "block";
     repo = "buzz";
-    rev = "47d068e2109d077414cbf2f4f1c927f6d051037a";
-    hash = "sha256-sLIyStOy330KzzVF9QnIn27loT5QXCRz0U4NN9bxU40=";
+    tag = "desktop-v${finalAttrs.version}";
+    hash = "sha256-NEsLQwcoQ2zTgznFgGFGNgYPnoclicNVycSEjl7I0Wo=";
   };
 
-  cargoHash = "sha256-q8FUmTHnPfy/Ub+TNs3UK3exOoX1GdZGwHkH5pDteKE=";
+  cargoHash = "sha256-UQ8qNqoeDwkwhmVZebi++gb2GP61dr1Zv2QU9mJ6KJ8=";
   cargoBuildFlags = [ "--package=buzz-cli" ];
   cargoTestFlags = [ "--package=buzz-cli" ];
 
@@ -39,9 +44,50 @@ rustPlatform.buildRustPackage {
     export NIX_CFLAGS_COMPILE="-ffile-prefix-map=$NIX_BUILD_TOP=/build ''${NIX_CFLAGS_COMPILE:-}"
   '';
 
+  # No versionCheckHook: `buzz` has no --version flag.
+
+  passthru = {
+    # Mobile releases tag the same repository far more often, so the release
+    # feed nix-update reads by default rarely shows a desktop release.
+    updateScript = nix-update-script {
+      extraArgs = [
+        "--use-github-releases"
+        "--version-regex"
+        "^desktop-v(\\d+\\.\\d+\\.\\d+)$"
+      ];
+    };
+    # `buzz pack` works without a relay: a minimal persona pack validates and
+    # inspects, and one that points at a missing persona file is rejected.
+    tests.persona-pack = runCommand "buzz-cli-persona-pack" { } ''
+      mkdir -p pack/.plugin pack/agents
+      cat > pack/.plugin/plugin.json <<'EOF'
+      {"id": "org.nixos.test", "name": "Test", "version": "1.0.0", "personas": ["agents/tester.persona.md"]}
+      EOF
+      cat > pack/agents/tester.persona.md <<'EOF'
+      ---
+      name: tester
+      display_name: Tester
+      description: Checks the package.
+      ---
+      You test the nixpkgs package.
+      EOF
+      buzz=${lib.getExe finalAttrs.finalPackage}
+      grep -qxF Valid. <<<"$($buzz pack validate pack)"
+      grep -q 'Display: Tester' <<<"$($buzz pack inspect pack)"
+      sed -i s/tester.persona/missing.persona/ pack/.plugin/plugin.json
+      # `! cmd` never fails a script under `set -e`; check the exit status directly.
+      if $buzz pack validate pack; then
+        echo "a pack whose persona file is missing must not validate" >&2
+        exit 1
+      fi
+      touch $out
+    '';
+  };
+
   meta = {
     description = "Agent-first CLI for Buzz relay";
     homepage = "https://github.com/block/buzz";
+    changelog = "https://github.com/block/buzz/blob/${finalAttrs.src.tag}/CHANGELOG.md";
     license = lib.licenses.asl20;
     mainProgram = "buzz";
     maintainers = with lib.maintainers; [
@@ -50,4 +96,4 @@ rustPlatform.buildRustPackage {
     ];
     platforms = lib.platforms.linux ++ lib.platforms.darwin;
   };
-}
+})
