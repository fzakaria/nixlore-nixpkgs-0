From: "06kellyjac" <dev@j-k.io>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/2] prettier: adjust method of loading prettier plugins
Date: Wed, 12 Aug 2026 10:57:39 +0000
Message-ID: <551820.patch.1a42017c897a@nixpkgs.nixlore.dev>
In-Reply-To: <551820@nixpkgs.nixlore.dev>
References: <551820@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/551820/commits/1a42017c897a362928cada15399c408e84ab05ae
X-GitHub-Login: 06kellyjac
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Resolves #341798
---
 doc/release-notes/rl-2611.section.md          |  4 +++
 .../prettier/load-plugins-from-nixpkgs.patch  | 32 +++++++++++++++++++
 pkgs/by-name/pr/prettier/package.nix          | 29 ++++++++++++++---
 3 files changed, 61 insertions(+), 4 deletions(-)
 create mode 100644 pkgs/by-name/pr/prettier/load-plugins-from-nixpkgs.patch

diff --git a/doc/release-notes/rl-2611.section.md b/doc/release-notes/rl-2611.section.md
index 33cdf427dd32..6dcbde82f364 100644
--- a/doc/release-notes/rl-2611.section.md
+++ b/doc/release-notes/rl-2611.section.md
@@ -59,6 +59,10 @@
 
 - `fflogs` has been removed because it was no longer functional. Users should switch to `archon-lite`.
 
+- `prettier`'s `plugins` argument would previously enable plugins explicitly by adding `--plugin <exact_file_path>`. This had the benefit of always enabling the plugin but meant if a `.prettierrc` config file requested a plugin by name e.g. `prettier-plugin-go-template` (like anyone else using prettier outside of nixpkgs would) it [failed to run](https://github.com/NixOS/nixpkgs/issues/341798). If you'd like to preserve the prior functionality please switch to use `plugins-always-on`.
+  - `prettier.override { plugins = [ pkgs.prettier-plugin-go-template ]; }` will work with a `.prettierrc` containing `plugins: [ "prettier-plugin-go-template" ]`.
+  - `prettier.override { plugins-always-on = [ pkgs.prettier-plugin-go-template ]; }` wont work with the above config but will already have loaded the plugin.
+
 - `keycloak.plugins.scim-for-keycloak` has been removed. The upstream open-source project is [end-of-life](https://github.com/Captain-P-Goldfish/scim-for-keycloak) and its last release targets Keycloak 20, which is incompatible with the packaged Keycloak.
 
 - `keycloak.plugins.scim-keycloak-user-storage-spi` has been removed. Upstream has moved the plugin into Keycloak itself as the experimental `ipatuura` federation provider and no longer maintains the standalone repository.
diff --git a/pkgs/by-name/pr/prettier/load-plugins-from-nixpkgs.patch b/pkgs/by-name/pr/prettier/load-plugins-from-nixpkgs.patch
new file mode 100644
index 000000000000..97ff28d6d13a
--- /dev/null
+++ b/pkgs/by-name/pr/prettier/load-plugins-from-nixpkgs.patch
@@ -0,0 +1,32 @@
+diff --git a/src/main/plugins/load-plugin.js b/src/main/plugins/load-plugin.js
+index f98d17242..592a944d6 100644
+--- a/src/main/plugins/load-plugin.js
++++ b/src/main/plugins/load-plugin.js
+@@ -1,3 +1,4 @@
++import fs from "node:fs";
+ import path from "node:path";
+ import { pathToFileURL } from "node:url";
+ import { isUrl, toPath } from "url-or-path";
+@@ -19,6 +20,22 @@ async function importPlugin(name, cwd) {
+   }
+ 
+   try {
++    // try load plugins we provide from nixpkgs
++    try {
++      const isDirectory = (path) => {
++        try {
++          return fs.statSync(path).isDirectory();
++        } catch {
++          return false;
++        }
++      };
++      const nppp = process.env.NIXPKGS_PRETTIER_PLUGINS_PATH;
++      if (nppp && isDirectory(nppp)) {
++        return importFromDirectory(name, nppp);
++      }
++    } catch {
++      // nothing
++    }
+     // try local files
+     return await import(pathToFileURL(path.resolve(name)).href);
+   } catch {
diff --git a/pkgs/by-name/pr/prettier/package.nix b/pkgs/by-name/pr/prettier/package.nix
index 1baf32402fea..c24268b1d036 100644
--- a/pkgs/by-name/pr/prettier/package.nix
+++ b/pkgs/by-name/pr/prettier/package.nix
@@ -1,6 +1,7 @@
 {
   fetchFromGitHub,
   fetchPnpmDeps,
+  symlinkJoin,
   lib,
   fetchurl,
   makeBinaryWrapper,
@@ -130,6 +131,12 @@ let
       license = "MIT";
     };
   });
+
+  # plugin dir used for NIXPKGS_PRETTIER_PLUGINS_PATH
+  prettierPlugins = symlinkJoin {
+    name = "prettier-plugins";
+    paths = plugins;
+  };
 in
 stdenv.mkDerivation (finalAttrs: {
   pname = "prettier";
@@ -146,6 +153,9 @@ stdenv.mkDerivation (finalAttrs: {
     # Remove after upstream updates to Yarn 4.14
     # https://github.com/prettier/prettier/blob/main/package.json#L265
     ./yarn-4.14-support.patch
+
+    # allow us to point to and load plugins from nixpkgs
+    ./load-plugins-from-nixpkgs.patch
   ];
 
   missingHashes = ./missing-hashes.json;
@@ -187,10 +197,21 @@ stdenv.mkDerivation (finalAttrs: {
     makeBinaryWrapper "${lib.getExe nodejs}" "$out/bin/prettier" \
       --add-flags "$out/lib/node_modules/prettier/bin/prettier.cjs"
   ''
-  + lib.optionalString (builtins.length plugins > 0) ''
-    wrapProgram $out/bin/prettier --add-flags "${
-      builtins.concatStringsSep " " (lib.map (plugin: "--plugin=${nodeEntryPointOf plugin}") plugins)
-    }";
+  + lib.optionalString ((builtins.length plugins > 0) || (builtins.length plugins-always-on > 0)) ''
+    wrapProgram $out/bin/prettier ${
+      lib.concatStringsSep " " (
+        lib.optional (
+          builtins.length plugins > 0
+        ) "--set NIXPKGS_PRETTIER_PLUGINS_PATH \"${prettierPlugins}/lib/node_modules\""
+        ++
+          lib.optional (builtins.length plugins-always-on > 0)
+            "--add-flags \"${
+              builtins.concatStringsSep " " (
+                lib.map (plugin: "--plugin=${nodeEntryPointOf plugin}") plugins-always-on
+              )
+            }\""
+      )
+    }
   ''
   + ''
     runHook postInstall
