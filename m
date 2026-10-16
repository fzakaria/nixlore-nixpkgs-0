From: "LuoChen" <luochen1990@gmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 2/2] rea: build from release tag, install skill and completions, use nix-update-script
Date: Fri, 16 Oct 2026 00:50:22 +0000
Message-ID: <574658.patch.1705388b713c@nixpkgs.nixlore.dev>
In-Reply-To: <574658@nixpkgs.nixlore.dev>
References: <574658@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/574658/commits/1705388b713ca987bbbb9a5d34e99194fc4f90a1
X-GitHub-Login: luochen1990
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/by-name/re/rea/package.nix | 126 ++++++++++++++++----------------
 pkgs/by-name/re/rea/update.sh   |  45 ------------
 2 files changed, 64 insertions(+), 107 deletions(-)
 delete mode 100755 pkgs/by-name/re/rea/update.sh

diff --git a/pkgs/by-name/re/rea/package.nix b/pkgs/by-name/re/rea/package.nix
index a380c8845f88..8813520ed5b5 100644
--- a/pkgs/by-name/re/rea/package.nix
+++ b/pkgs/by-name/re/rea/package.nix
@@ -1,83 +1,85 @@
 {
   lib,
+  stdenv,
   buildNpmPackage,
-  fetchurl,
+  fetchFromGitHub,
+  installAgentSkills,
+  installShellFiles,
   makeWrapper,
+  nix-update-script,
   nodejs_24,
   procps,
   versionCheckHook,
 }:
 
-buildNpmPackage (
-  finalAttrs:
-  let
-    # Anchors rewritten by update.sh
-    version = "6.5.0";
-    srcHash = "sha256-UxcXoG6SymUaq1JpEZD5FvrARCcsAfh14ixeKTIY5pk=";
-    lockfileHash = "sha256-BIIIU3LFY8mbMlGfUTOesoCtwr2D79umqO/XzUpJ6fA=";
+buildNpmPackage (finalAttrs: {
+  pname = "rea";
+  version = "6.5.0";
+  __structuredAttrs = true;
 
-    # The npm tarball ships prebuilt dist/ (building from source would require
-    # the upstream turbo monorepo toolchain) but no lockfile; take the lockfile
-    # from the matching release tag instead of vendoring it into the tree.
-    # Tag names have no "v" prefix.
-    lockfile = fetchurl {
-      name = "rea-agents-${version}-package-lock.json";
-      url = "https://raw.githubusercontent.com/morluto/rea/rea-agents-${version}/package-lock.json";
-      hash = lockfileHash;
-    };
-  in
-  {
-    pname = "rea";
-    inherit version;
-    __structuredAttrs = true;
+  src = fetchFromGitHub {
+    owner = "morluto";
+    repo = "rea";
+    tag = "rea-agents-${finalAttrs.version}";
+    hash = "sha256-fPe+tqkSRR5K+zSVWb6kjI6/HbQSJ8DHjLJwSWu8NzI=";
+  };
 
-    src = fetchurl {
-      url = "https://registry.npmjs.org/rea-agents/-/rea-agents-${version}.tgz";
-      hash = srcHash;
-    };
+  npmDepsHash = "sha256-EQKhS1S7Hsfjbo5GikMeAFc2HFtALsDcw6XnJATUryw=";
 
-    postPatch = ''
-      cp ${lockfile} package-lock.json
-    '';
+  # frida (optional dependency) installs a platform binary via
+  # prebuild-install, which cannot work in the sandbox. None of the other
+  # dependencies have install scripts.
+  npmFlags = [ "--ignore-scripts" ];
 
-    npmDepsHash = "sha256-EQKhS1S7Hsfjbo5GikMeAFc2HFtALsDcw6XnJATUryw=";
+  npmBuildScript = "compile";
+  postBuild = "node scripts/generate-skill-metadata.mjs";
 
-    # frida (optional dependency) installs a platform binary via
-    # prebuild-install, which cannot work in the sandbox. None of the other
-    # dependencies have install scripts.
-    npmFlags = [ "--ignore-scripts" ];
+  # engines: ^22.19.0 || ^24.11.0 || >=26.0.0
+  nodejs = nodejs_24;
 
-    # dist/ in the npm tarball is already built
-    dontNpmBuild = true;
+  nativeBuildInputs = [
+    installAgentSkills
+    installShellFiles
+  ]
+  ++ lib.optional stdenv.hostPlatform.isLinux makeWrapper;
 
-    # engines: ^22.19.0 || ^24.11.0 || >=26.0.0
-    nodejs = nodejs_24;
+  # The repo ships dev-facing skills under .agents/skills; only the bundled
+  # user-facing one belongs in $out/share/skills.
+  dontInstallAgentSkills = true;
 
-    nativeBuildInputs = [ makeWrapper ];
+  postInstall = ''
+    # Without its platform binary the frida JS binding fails at load time
+    # with a misleading error; remove it so that frida reports as missing.
+    rm -rf "$out/lib/node_modules/rea-agents/node_modules/frida"
 
-    postInstall = ''
-      # Without its platform binary the frida JS binding fails at load time
-      # with a misleading error; remove it so that frida reports as missing.
-      rm -rf "$out/lib/node_modules/rea-agents/node_modules/frida"
+    installSkill skills/reverse-engineer-anything rea
+  ''
+  + lib.optionalString (stdenv.buildPlatform.canExecute stdenv.hostPlatform) ''
+    "$out/bin/rea" completions bash > rea.bash
+    "$out/bin/rea" completions fish > rea.fish
+    "$out/bin/rea" completions nushell > rea.nu
+    "$out/bin/rea" completions zsh > rea.zsh
+    installShellCompletion rea.{bash,fish,nu,zsh}
+  ''
+  + lib.optionalString stdenv.hostPlatform.isLinux ''
+    # Upstream requires a procps-compatible ps on PATH for Linux
+    # owned-process analysis; macOS uses /bin/ps and its own helpers.
+    wrapProgram "$out/bin/rea" --prefix PATH : ${lib.makeBinPath [ procps ]}
+    wrapProgram "$out/bin/rea-agents" --prefix PATH : ${lib.makeBinPath [ procps ]}
+  '';
 
-      # Upstream requires ps for Linux owned-process analysis
-      wrapProgram "$out/bin/rea" --prefix PATH : ${lib.makeBinPath [ procps ]}
-      wrapProgram "$out/bin/rea-agents" --prefix PATH : ${lib.makeBinPath [ procps ]}
-    '';
+  doInstallCheck = true;
+  nativeInstallCheckInputs = [ versionCheckHook ];
 
-    doInstallCheck = true;
-    nativeInstallCheckInputs = [ versionCheckHook ];
+  passthru.updateScript = nix-update-script { };
 
-    passthru.updateScript = ./update.sh;
-
-    meta = {
-      description = "Reverse engineer anything from your terminal or agent with one CLI and MCP server";
-      homepage = "https://github.com/morluto/rea";
-      changelog = "https://github.com/morluto/rea/releases/tag/rea-agents-${version}";
-      license = lib.licenses.mit;
-      mainProgram = "rea";
-      maintainers = with lib.maintainers; [ luochen1990 ];
-      platforms = lib.platforms.linux;
-    };
-  }
-)
+  meta = {
+    description = "Reverse engineer anything from your terminal or agent with one CLI and MCP server";
+    homepage = "https://github.com/morluto/rea";
+    changelog = "https://github.com/morluto/rea/releases/tag/rea-agents-${finalAttrs.version}";
+    license = lib.licenses.mit;
+    mainProgram = "rea";
+    maintainers = with lib.maintainers; [ luochen1990 ];
+    platforms = lib.platforms.linux ++ lib.platforms.darwin;
+  };
+})
diff --git a/pkgs/by-name/re/rea/update.sh b/pkgs/by-name/re/rea/update.sh
deleted file mode 100755
index 341f8107f508..000000000000
--- a/pkgs/by-name/re/rea/update.sh
+++ /dev/null
@@ -1,45 +0,0 @@
-#!/usr/bin/env nix-shell
-#!nix-shell -i bash -p jq curl nix
-#shellcheck shell=bash
-set -euo pipefail
-
-# Upstream publishes on npm (prebuilt dist, no lockfile in the tarball) and
-# keeps the matching package-lock.json under the "rea-agents-<version>" tag
-# on GitHub. This script rewrites the three pinned anchors in package.nix
-# (version, srcHash, lockfileHash); the npmDepsHash has to be updated
-# manually from the failed-build error message.
-
-PKG_DIR="$(cd "$(dirname "$0")" && pwd)"
-REGISTRY="https://registry.npmjs.org/rea-agents"
-REPO_RAW="https://raw.githubusercontent.com/morluto/rea"
-
-NEW_VERSION=$(curl -fsS "$REGISTRY/latest" | jq -r .version)
-OLD_VERSION=$(grep -oP '^\s*version = "\K[^"]+' "$PKG_DIR/package.nix" | head -1)
-if [ "$NEW_VERSION" = "$OLD_VERSION" ]; then
-  echo "latest version $NEW_VERSION is already packaged"
-  exit 0
-fi
-echo "updating: $OLD_VERSION -> $NEW_VERSION"
-
-WORK=$(mktemp -d)
-trap 'rm -rf "$WORK"' EXIT
-
-curl -fsSL "$REGISTRY/-/rea-agents-$NEW_VERSION.tgz" -o "$WORK/rea.tgz"
-NEW_SRC_HASH="sha256-$(nix --extra-experimental-features nix-command hash file --base64 "$WORK/rea.tgz")"
-
-curl -fsSL "$REPO_RAW/rea-agents-$NEW_VERSION/package-lock.json" -o "$WORK/package-lock.json"
-# guard against tag mismatches (manually pushed tags, CDN quirks)
-grep -q "\"version\": \"$NEW_VERSION\"" "$WORK/package-lock.json" || {
-  echo "error: lockfile from tag does not match version $NEW_VERSION" >&2
-  exit 1
-}
-NEW_LOCK_HASH="sha256-$(nix --extra-experimental-features nix-command hash file --base64 "$WORK/package-lock.json")"
-
-sed -i "s/version = \"$OLD_VERSION\"/version = \"$NEW_VERSION\"/" "$PKG_DIR/package.nix"
-sed -i "s|srcHash = \"sha256-[A-Za-z0-9+/=]*\"|srcHash = \"$NEW_SRC_HASH\"|" "$PKG_DIR/package.nix"
-sed -i "s|lockfileHash = \"sha256-[A-Za-z0-9+/=]*\"|lockfileHash = \"$NEW_LOCK_HASH\"|" "$PKG_DIR/package.nix"
-grep -q "version = \"$NEW_VERSION\"" "$PKG_DIR/package.nix"
-grep -q "$NEW_SRC_HASH" "$PKG_DIR/package.nix"
-grep -q "$NEW_LOCK_HASH" "$PKG_DIR/package.nix"
-
-echo "done. Remaining manual step: rebuild and fill in the npmDepsHash from the error"
