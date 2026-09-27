From: "Jonas Eana" <jonas@eana.ro>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] context-mode: 1.0.143 -> 1.0.169, install the opencode plugin entry
Date: Sun, 27 Sep 2026 17:31:53 +0000
Message-ID: <567569.patch.e6453a99006e@nixpkgs.nixlore.dev>
In-Reply-To: <567569@nixpkgs.nixlore.dev>
References: <567569@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/567569/commits/e6453a99006eda3a48916aeb5afd25f7e744ab36
X-GitHub-Login: eana
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

The package installed only the MCP server payload, so nothing ever loaded
context-mode's opencode plugin: build/ was never copied, and package.json's
main and its exports map both point at build/adapters/opencode/plugin.js.

That entry is unbundled ESM resolving its dependencies through a
node_modules directory the npm tarball does not contain, so copying build/
on its own is not enough, opencode drops the plugin because it cannot
import zod. A shim makes it work: build/server.js is replaced by a
re-export of the pre-bundled server.bundle.mjs, so the
@modelcontextprotocol/sdk tree and its 16 dependencies never have to be
resolved. Only zod is vendored.

Also install the eight bundled skills via installSkill, install the assets
added since 1.0.143, and drop insight, which no longer exists upstream.

Pin zod as passthru.zod instead of a plain let-binding, and add
update-zod.sh, which resolves zod's semver range out of context-mode's own
package.json and refreshes both version and hash. Chain it after
nix-update-script with the sequence combinator, so nix-update context-mode
now updates both pins unattended.
---
 pkgs/by-name/co/context-mode/package.nix   | 50 +++++++++++++++++-----
 pkgs/by-name/co/context-mode/update-zod.sh | 38 ++++++++++++++++
 2 files changed, 78 insertions(+), 10 deletions(-)
 create mode 100755 pkgs/by-name/co/context-mode/update-zod.sh

diff --git a/pkgs/by-name/co/context-mode/package.nix b/pkgs/by-name/co/context-mode/package.nix
index 7f0c6e1947e8..16ec90d129c0 100644
--- a/pkgs/by-name/co/context-mode/package.nix
+++ b/pkgs/by-name/co/context-mode/package.nix
@@ -2,51 +2,71 @@
   lib,
   stdenv,
   fetchurl,
+  fetchzip,
   bun,
-  makeWrapper,
   installAgentSkills,
+  makeWrapper,
   nix-update-script,
+  _experimental-update-script-combinators,
 }:
-
 stdenv.mkDerivation (finalAttrs: {
   pname = "context-mode";
-  version = "1.0.143";
+  version = "1.0.169";
 
   __structuredAttrs = true;
   strictDeps = true;
 
   src = fetchurl {
     url = "https://registry.npmjs.org/context-mode/-/context-mode-${finalAttrs.version}.tgz";
-    hash = "sha256-Qh91ZkeLN11ACg4y1lUpeDbSkTWF8QkY/oWKiHR/+og=";
+    hash = "sha256-CcQeTPd7IVZsdrjqL9vX89gjBV/uLwLCFm/Vu1ddryw=";
   };
 
   sourceRoot = "package";
 
   nativeBuildInputs = [
-    makeWrapper
     installAgentSkills
+    makeWrapper
   ];
 
   dontBuild = true;
 
+  # the default glob finds too many skill files that are not supposed to be installed
+  dontInstallAgentSkills = 1;
+
   installPhase = ''
     runHook preInstall
 
     mkdir -p $out/lib/context-mode
     cp -r \
+      .claude-plugin \
+      .codex-plugin \
+      .openclaw-plugin \
+      build \
       server.bundle.mjs \
       cli.bundle.mjs \
       package.json \
-      .claude-plugin \
-      .codex-plugin \
+      openclaw.plugin.json \
+      LICENSE \
+      README.md \
       bin \
       configs \
       hooks \
-      insight \
       scripts \
       skills \
       $out/lib/context-mode/
 
+    # re-export the bundled build of build/server.js
+    echo 'export * from "../server.bundle.mjs";' \
+      > $out/lib/context-mode/build/server.js
+
+    # zod is the plugin's last remaining bare import
+    mkdir -p $out/lib/context-mode/node_modules
+    ln -s ${finalAttrs.passthru.zod} $out/lib/context-mode/node_modules/zod
+    # Payload self-references as "context-mode/plugin"
+    ln -s $out/lib/context-mode $out/lib/context-mode/node_modules/context-mode
+
+    for skill in skills/*/; do installSkill "$skill"; done
+
     mkdir -p $out/bin
     # Use bun as the runtime so globalThis.Bun is set at startup, which causes
     # db-base.js to use bun:sqlite instead of better-sqlite3 (unavailable in
@@ -60,13 +80,23 @@ stdenv.mkDerivation (finalAttrs: {
     runHook postInstall
   '';
 
-  passthru.updateScript = nix-update-script { };
+  passthru = {
+    zod = fetchzip {
+      url = "https://registry.npmjs.org/zod/-/zod-3.25.76.tgz";
+      hash = "sha256-pWjjUgdfKjeqIvEkjvmqmf0U3BW8x+mDes8sLUanltA=";
+    };
+    updateScript = _experimental-update-script-combinators.sequence [
+      (nix-update-script { })
+      ./update-zod.sh
+    ];
+  };
 
   meta = {
-    description = "Context window optimization MCP server for AI coding agents";
+    description = "Context window optimization plugin and MCP server for AI coding agents";
     homepage = "https://github.com/mksglu/context-mode";
     license = lib.licenses.elastic20;
     maintainers = with lib.maintainers; [ eana ];
     mainProgram = "context-mode";
+    platforms = lib.platforms.all;
   };
 })
diff --git a/pkgs/by-name/co/context-mode/update-zod.sh b/pkgs/by-name/co/context-mode/update-zod.sh
new file mode 100755
index 000000000000..18adcae44092
--- /dev/null
+++ b/pkgs/by-name/co/context-mode/update-zod.sh
@@ -0,0 +1,38 @@
+#!/usr/bin/env nix-shell
+#!nix-shell -i bash -p coreutils curl gnused gnutar jq nodejs
+# shellcheck shell=bash
+
+set -eu -o pipefail
+
+echo "zod: checking pin against context-mode's package.json"
+
+PACKAGE_DIR=$(dirname "$(readlink --canonicalize-existing "${BASH_SOURCE[0]}")")
+OUTPUT_FILE="$PACKAGE_DIR/package.nix"
+
+CM_VERSION=$(grep -m1 '^  version = "' "$OUTPUT_FILE" | sed -E 's/.*"(.*)".*/\1/')
+ZOD_RANGE=$(
+  curl -sfL \
+    "https://registry.npmjs.org/context-mode/-/context-mode-$CM_VERSION.tgz" |
+    tar -xzO package/package.json |
+    jq --raw-output '.dependencies.zod'
+)
+NEW_VERSION=$(npm view "zod@$ZOD_RANGE" version --json | jq --raw-output '.[-1]')
+
+CURRENT_VERSION=$(grep -m1 'zod-.*\.tgz' "$OUTPUT_FILE" | sed -E 's/.*zod-(.*)\.tgz.*/\1/')
+
+if [ "$CURRENT_VERSION" == "$NEW_VERSION" ]; then
+  echo "zod: no update needed, $CURRENT_VERSION already satisfies $ZOD_RANGE"
+  exit 0
+fi
+
+echo "zod: $CURRENT_VERSION -> $NEW_VERSION (satisfies $ZOD_RANGE)"
+
+NEW_HASH=$(nix hash convert --hash-algo sha256 --to sri "$(
+  nix-prefetch-url --unpack --type sha256 "https://registry.npmjs.org/zod/-/zod-$NEW_VERSION.tgz"
+)")
+
+sed -i "s#zod-$CURRENT_VERSION\.tgz#zod-$NEW_VERSION.tgz#" "$OUTPUT_FILE"
+# Only the hash line following the (now-rewritten) zod URL, not context-mode's src hash above it.
+sed -i "/zod-$NEW_VERSION\.tgz/,/hash = \"sha256-/{s#hash = \"sha256-[^\"]*\";#hash = \"$NEW_HASH\";#}" "$OUTPUT_FILE"
+
+echo "zod: UPDATE DONE"
