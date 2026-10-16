From: "LuoChen" <luochen1990@gmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/2] rea: init at 6.5.0
Date: Fri, 16 Oct 2026 00:50:21 +0000
Message-ID: <574658.patch.59efb9c299eb@nixpkgs.nixlore.dev>
In-Reply-To: <574658@nixpkgs.nixlore.dev>
References: <574658@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/574658/commits/59efb9c299ebeea57a7ee77cdc7f5dbbc48f8d7d
X-GitHub-Login: luochen1990
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Reverse-engineering CLI and MCP server (npm package rea-agents).
Builds from the official npm tarball (prebuilt dist/) and takes the
matching package-lock.json from the upstream release tag; frida
(optional dependency) is excluded since its prebuilt binary cannot
be installed in the sandbox.

Assisted-by: opencode (GLM glm-5.3)
---
 pkgs/by-name/re/rea/package.nix | 83 +++++++++++++++++++++++++++++++++
 pkgs/by-name/re/rea/update.sh   | 45 ++++++++++++++++++
 2 files changed, 128 insertions(+)
 create mode 100644 pkgs/by-name/re/rea/package.nix
 create mode 100755 pkgs/by-name/re/rea/update.sh

diff --git a/pkgs/by-name/re/rea/package.nix b/pkgs/by-name/re/rea/package.nix
new file mode 100644
index 000000000000..a380c8845f88
--- /dev/null
+++ b/pkgs/by-name/re/rea/package.nix
@@ -0,0 +1,83 @@
+{
+  lib,
+  buildNpmPackage,
+  fetchurl,
+  makeWrapper,
+  nodejs_24,
+  procps,
+  versionCheckHook,
+}:
+
+buildNpmPackage (
+  finalAttrs:
+  let
+    # Anchors rewritten by update.sh
+    version = "6.5.0";
+    srcHash = "sha256-UxcXoG6SymUaq1JpEZD5FvrARCcsAfh14ixeKTIY5pk=";
+    lockfileHash = "sha256-BIIIU3LFY8mbMlGfUTOesoCtwr2D79umqO/XzUpJ6fA=";
+
+    # The npm tarball ships prebuilt dist/ (building from source would require
+    # the upstream turbo monorepo toolchain) but no lockfile; take the lockfile
+    # from the matching release tag instead of vendoring it into the tree.
+    # Tag names have no "v" prefix.
+    lockfile = fetchurl {
+      name = "rea-agents-${version}-package-lock.json";
+      url = "https://raw.githubusercontent.com/morluto/rea/rea-agents-${version}/package-lock.json";
+      hash = lockfileHash;
+    };
+  in
+  {
+    pname = "rea";
+    inherit version;
+    __structuredAttrs = true;
+
+    src = fetchurl {
+      url = "https://registry.npmjs.org/rea-agents/-/rea-agents-${version}.tgz";
+      hash = srcHash;
+    };
+
+    postPatch = ''
+      cp ${lockfile} package-lock.json
+    '';
+
+    npmDepsHash = "sha256-EQKhS1S7Hsfjbo5GikMeAFc2HFtALsDcw6XnJATUryw=";
+
+    # frida (optional dependency) installs a platform binary via
+    # prebuild-install, which cannot work in the sandbox. None of the other
+    # dependencies have install scripts.
+    npmFlags = [ "--ignore-scripts" ];
+
+    # dist/ in the npm tarball is already built
+    dontNpmBuild = true;
+
+    # engines: ^22.19.0 || ^24.11.0 || >=26.0.0
+    nodejs = nodejs_24;
+
+    nativeBuildInputs = [ makeWrapper ];
+
+    postInstall = ''
+      # Without its platform binary the frida JS binding fails at load time
+      # with a misleading error; remove it so that frida reports as missing.
+      rm -rf "$out/lib/node_modules/rea-agents/node_modules/frida"
+
+      # Upstream requires ps for Linux owned-process analysis
+      wrapProgram "$out/bin/rea" --prefix PATH : ${lib.makeBinPath [ procps ]}
+      wrapProgram "$out/bin/rea-agents" --prefix PATH : ${lib.makeBinPath [ procps ]}
+    '';
+
+    doInstallCheck = true;
+    nativeInstallCheckInputs = [ versionCheckHook ];
+
+    passthru.updateScript = ./update.sh;
+
+    meta = {
+      description = "Reverse engineer anything from your terminal or agent with one CLI and MCP server";
+      homepage = "https://github.com/morluto/rea";
+      changelog = "https://github.com/morluto/rea/releases/tag/rea-agents-${version}";
+      license = lib.licenses.mit;
+      mainProgram = "rea";
+      maintainers = with lib.maintainers; [ luochen1990 ];
+      platforms = lib.platforms.linux;
+    };
+  }
+)
diff --git a/pkgs/by-name/re/rea/update.sh b/pkgs/by-name/re/rea/update.sh
new file mode 100755
index 000000000000..341f8107f508
--- /dev/null
+++ b/pkgs/by-name/re/rea/update.sh
@@ -0,0 +1,45 @@
+#!/usr/bin/env nix-shell
+#!nix-shell -i bash -p jq curl nix
+#shellcheck shell=bash
+set -euo pipefail
+
+# Upstream publishes on npm (prebuilt dist, no lockfile in the tarball) and
+# keeps the matching package-lock.json under the "rea-agents-<version>" tag
+# on GitHub. This script rewrites the three pinned anchors in package.nix
+# (version, srcHash, lockfileHash); the npmDepsHash has to be updated
+# manually from the failed-build error message.
+
+PKG_DIR="$(cd "$(dirname "$0")" && pwd)"
+REGISTRY="https://registry.npmjs.org/rea-agents"
+REPO_RAW="https://raw.githubusercontent.com/morluto/rea"
+
+NEW_VERSION=$(curl -fsS "$REGISTRY/latest" | jq -r .version)
+OLD_VERSION=$(grep -oP '^\s*version = "\K[^"]+' "$PKG_DIR/package.nix" | head -1)
+if [ "$NEW_VERSION" = "$OLD_VERSION" ]; then
+  echo "latest version $NEW_VERSION is already packaged"
+  exit 0
+fi
+echo "updating: $OLD_VERSION -> $NEW_VERSION"
+
+WORK=$(mktemp -d)
+trap 'rm -rf "$WORK"' EXIT
+
+curl -fsSL "$REGISTRY/-/rea-agents-$NEW_VERSION.tgz" -o "$WORK/rea.tgz"
+NEW_SRC_HASH="sha256-$(nix --extra-experimental-features nix-command hash file --base64 "$WORK/rea.tgz")"
+
+curl -fsSL "$REPO_RAW/rea-agents-$NEW_VERSION/package-lock.json" -o "$WORK/package-lock.json"
+# guard against tag mismatches (manually pushed tags, CDN quirks)
+grep -q "\"version\": \"$NEW_VERSION\"" "$WORK/package-lock.json" || {
+  echo "error: lockfile from tag does not match version $NEW_VERSION" >&2
+  exit 1
+}
+NEW_LOCK_HASH="sha256-$(nix --extra-experimental-features nix-command hash file --base64 "$WORK/package-lock.json")"
+
+sed -i "s/version = \"$OLD_VERSION\"/version = \"$NEW_VERSION\"/" "$PKG_DIR/package.nix"
+sed -i "s|srcHash = \"sha256-[A-Za-z0-9+/=]*\"|srcHash = \"$NEW_SRC_HASH\"|" "$PKG_DIR/package.nix"
+sed -i "s|lockfileHash = \"sha256-[A-Za-z0-9+/=]*\"|lockfileHash = \"$NEW_LOCK_HASH\"|" "$PKG_DIR/package.nix"
+grep -q "version = \"$NEW_VERSION\"" "$PKG_DIR/package.nix"
+grep -q "$NEW_SRC_HASH" "$PKG_DIR/package.nix"
+grep -q "$NEW_LOCK_HASH" "$PKG_DIR/package.nix"
+
+echo "done. Remaining manual step: rebuild and fill in the npmDepsHash from the error"
