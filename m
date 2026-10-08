From: "kleinbem" <martin.kleinberger@gmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/8] buzz-cli: 0.1.0-unstable-2026-09-02 -> 0.5.28
Date: Thu, 08 Oct 2026 13:10:46 +0000
Message-ID: <571723.patch.9ec5187fd3d6@nixpkgs.nixlore.dev>
In-Reply-To: <571723@nixpkgs.nixlore.dev>
References: <571723@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/571723/commits/9ec5187fd3d60ea67754d0684e624570e2d9a2c1
X-GitHub-Login: kleinbem
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

https://github.com/block/buzz/compare/47d068e2109d077414cbf2f4f1c927f6d051037a...desktop-v0.5.28

The CLI crates have no releases of their own (their crate version stays
0.1.0); Buzz releases ship them with the desktop app. Build the workspace at
Buzz Desktop releases (desktop-v* tags) instead of main, and name the version
after the release.

update.sh lists the releases through the GitHub API: mobile releases tag the
same repository far more often, so the release feed nix-update reads rarely
shows a desktop release.

Add a persona-pack test (buzz pack runs without a relay) and the changelog.

Assisted-by: Claude Code (claude-opus-5-5)
---
 pkgs/by-name/bu/buzz-cli/package.nix | 43 ++++++++++++++++++++++++----
 pkgs/by-name/bu/buzz-cli/update.sh   | 18 ++++++++++++
 2 files changed, 55 insertions(+), 6 deletions(-)
 create mode 100755 pkgs/by-name/bu/buzz-cli/update.sh

diff --git a/pkgs/by-name/bu/buzz-cli/package.nix b/pkgs/by-name/bu/buzz-cli/package.nix
index 88349638da3f..cba8ed7b4822 100644
--- a/pkgs/by-name/bu/buzz-cli/package.nix
+++ b/pkgs/by-name/bu/buzz-cli/package.nix
@@ -2,24 +2,28 @@
   cacert,
   fetchFromGitHub,
   lib,
+  runCommand,
   rustPlatform,
   stdenv,
 }:
 
-rustPlatform.buildRustPackage {
+rustPlatform.buildRustPackage (finalAttrs: {
   pname = "buzz-cli";
-  version = "0.1.0-unstable-2026-09-02";
+  # The CLI crates have no releases of their own (their crate version stays
+  # 0.1.0, https://github.com/block/buzz/issues/8553): Buzz releases ship them
+  # with the desktop app, so this follows Buzz Desktop releases (desktop-v* tags).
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
 
@@ -39,9 +43,36 @@ rustPlatform.buildRustPackage {
     export NIX_CFLAGS_COMPILE="-ffile-prefix-map=$NIX_BUILD_TOP=/build ''${NIX_CFLAGS_COMPILE:-}"
   '';
 
+  passthru = {
+    updateScript = ./update.sh;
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
+      $buzz pack validate pack | grep -qx Valid.
+      $buzz pack inspect pack | grep -q 'Display: Tester'
+      sed -i s/tester.persona/missing.persona/ pack/.plugin/plugin.json
+      ! $buzz pack validate pack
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
@@ -50,4 +81,4 @@ rustPlatform.buildRustPackage {
     ];
     platforms = lib.platforms.linux ++ lib.platforms.darwin;
   };
-}
+})
diff --git a/pkgs/by-name/bu/buzz-cli/update.sh b/pkgs/by-name/bu/buzz-cli/update.sh
new file mode 100755
index 000000000000..5406c012ad00
--- /dev/null
+++ b/pkgs/by-name/bu/buzz-cli/update.sh
@@ -0,0 +1,18 @@
+#!/usr/bin/env nix-shell
+#!nix-shell -i bash -p curl jq common-updater-scripts nix-update
+# shellcheck shell=bash
+
+# Buzz Desktop releases (desktop-v* tags) ship the CLI, which has no releases of
+# its own (https://github.com/block/buzz/issues/8553). Mobile releases tag the
+# same repository far more often, so GitHub's release feed, which nix-update
+# reads, rarely shows a desktop release: list the releases through the API.
+
+set -euo pipefail
+
+cd "$(git rev-parse --show-toplevel)"
+
+tag="$(curl -sSfL ${GITHUB_TOKEN:+-u ":$GITHUB_TOKEN"} "https://api.github.com/repos/block/buzz/releases?per_page=100" |
+  jq -r '[.[] | select((.draft or .prerelease) | not) | .tag_name | select(test("^desktop-v[0-9.]+$"))][0]')"
+
+update-source-version buzz-cli "${tag#desktop-v}"
+nix-update buzz-cli --version skip
