From: "Nivayu" <nivalux@web.de>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] paseo: bundle built-in plugins at build time
Date: Sat, 07 Nov 2026 14:21:03 +0000
Message-ID: <584507.patch.c779538f5831@nixpkgs.nixlore.dev>
In-Reply-To: <584507@nixpkgs.nixlore.dev>
References: <584507@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/584507/commits/c779538f583138a6445d00938289c27ea2a91ada
X-GitHub-Login: Nivalux
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

The daemon bundles its 13 built-in plugins with esbuild before serving the
first request, which dominates startup on slow filesystems. Bundle them
while packaging and read them back instead; output is byte identical.

Assisted-by: pi:qwen8.3-flash-next
---
 pkgs/by-name/pa/paseo/desktop.nix             |  5 ++
 pkgs/by-name/pa/paseo/package.nix             |  5 ++
 .../precompile-builtin-plugin-bundles.patch   | 90 +++++++++++++++++++
 3 files changed, 100 insertions(+)
 create mode 100644 pkgs/by-name/pa/paseo/precompile-builtin-plugin-bundles.patch

diff --git a/pkgs/by-name/pa/paseo/desktop.nix b/pkgs/by-name/pa/paseo/desktop.nix
index ed5dbf2fb262..a9df12994876 100644
--- a/pkgs/by-name/pa/paseo/desktop.nix
+++ b/pkgs/by-name/pa/paseo/desktop.nix
@@ -34,6 +34,8 @@ buildNpmPackage {
   __structuredAttrs = true;
   strictDeps = true;
 
+  patches = [ ./precompile-builtin-plugin-bundles.patch ];
+
   npmRebuildFlags = [ "--ignore-scripts" ];
 
   nativeBuildInputs = [
@@ -72,6 +74,9 @@ buildNpmPackage {
       npm rebuild node-pty --workspace @getpaseo/server
 
     npm run build:server
+
+    node scripts/precompile-builtin-plugins.mjs
+
     npm run build --workspace @getpaseo/expo-two-way-audio
     (
       cd packages/app
diff --git a/pkgs/by-name/pa/paseo/package.nix b/pkgs/by-name/pa/paseo/package.nix
index a30e0adcd86d..b94f1ca7ecd4 100644
--- a/pkgs/by-name/pa/paseo/package.nix
+++ b/pkgs/by-name/pa/paseo/package.nix
@@ -26,6 +26,8 @@ buildNpmPackage (finalAttrs: {
     hash = "sha256-ZpJ1devem8cREv4MzPf3JG84xUAEHAmgUhAP4HfQ+us=";
   };
 
+  patches = [ ./precompile-builtin-plugin-bundles.patch ];
+
   nodejs = nodejs_26;
 
   npmDepsFetcherVersion = 2;
@@ -57,6 +59,9 @@ buildNpmPackage (finalAttrs: {
       npm rebuild node-pty --workspace @getpaseo/server
 
     npm run build:server
+
+    node scripts/precompile-builtin-plugins.mjs
+
     npm run build:daemon-web-ui
 
     runHook postBuild
diff --git a/pkgs/by-name/pa/paseo/precompile-builtin-plugin-bundles.patch b/pkgs/by-name/pa/paseo/precompile-builtin-plugin-bundles.patch
new file mode 100644
index 000000000000..612843f19305
--- /dev/null
+++ b/pkgs/by-name/pa/paseo/precompile-builtin-plugin-bundles.patch
@@ -0,0 +1,90 @@
+--- a/packages/server/src/server/plugins/compiler-build.ts
++++ b/packages/server/src/server/plugins/compiler-build.ts
+@@ -1,4 +1,4 @@
+-import { stat } from "node:fs/promises";
++import { readFile, stat } from "node:fs/promises";
+ import { readPluginManifest } from "./manifest.js";
+ import { assertPluginCompatibility } from "@getpaseo/protocol/plugin-requirements";
+ import { existsSync, readFileSync, realpathSync } from "node:fs";
+@@ -435,6 +435,31 @@
+   );
+ }
+ 
++export const PREBUILT_BUNDLES_FILENAME = "paseo-prebuilt-bundles.json";
++
++async function readPrebuiltBundles(
++  directory: string,
++): Promise<{ clientBundle: string | null; serverBundle: string | null } | null> {
++  const filePath = path.join(directory, PREBUILT_BUNDLES_FILENAME);
++  const info = await stat(filePath).catch(() => null);
++  if (!info?.isFile()) return null;
++  try {
++    const parsed: unknown = JSON.parse(await readFile(filePath, "utf8"));
++    if (typeof parsed !== "object" || parsed === null) return null;
++    const { serverBundle, clientBundle } = parsed as {
++      serverBundle?: unknown;
++      clientBundle?: unknown;
++    };
++    if (typeof serverBundle !== "string" && typeof clientBundle !== "string") return null;
++    return {
++      serverBundle: typeof serverBundle === "string" ? serverBundle : null,
++      clientBundle: typeof clientBundle === "string" ? clientBundle : null,
++    };
++  } catch {
++    return null;
++  }
++}
++
+ export async function compileDirectoryPlugin(
+   directory: string,
+   version: string,
+@@ -445,6 +470,7 @@
+     throw new Error(`Built-in plugin ${builtinId} has manifest ID ${manifest.id}`);
+   }
+   assertPluginCompatibility({ ...manifest, version, runtime: "daemon" });
+-  const bundles = await compilePlugin(await resolveEntryPaths(directory));
++  const prebuilt = await readPrebuiltBundles(directory);
++  const bundles = prebuilt ?? (await compilePlugin(await resolveEntryPaths(directory)));
+   return { ...bundles, manifest };
+ }
+--- a/scripts/precompile-builtin-plugins.mjs
++++ b/scripts/precompile-builtin-plugins.mjs
+@@ -0,0 +1,38 @@
++import { readdir, readFile, writeFile } from "node:fs/promises";
++import path from "node:path";
++import { pathToFileURL } from "node:url";
++
++import { PREBUILT_BUNDLES_FILENAME } from "../packages/server/dist/server/server/plugins/compiler-build.js";
++
++const REPO_ROOT = path.resolve(import.meta.dirname, "..");
++const BUILTIN_PLUGINS_ROOT = path.join(
++  REPO_ROOT,
++  "packages/server/dist/server/builtin-plugins",
++);
++
++const { version } = JSON.parse(
++  await readFile(path.join(REPO_ROOT, "packages/server/package.json"), "utf8"),
++);
++const { compileDirectoryPlugin } = await import(
++  pathToFileURL(
++    path.join(REPO_ROOT, "packages/server/dist/server/server/plugins/compiler.js"),
++  ).href
++);
++
++const directories = (await readdir(BUILTIN_PLUGINS_ROOT, { withFileTypes: true }))
++  .filter((entry) => entry.isDirectory())
++  .map((entry) => entry.name)
++  .sort();
++
++for (const id of directories) {
++  const directory = path.join(BUILTIN_PLUGINS_ROOT, id);
++  const started = Date.now();
++  const { clientBundle, serverBundle } = await compileDirectoryPlugin(directory, version, id);
++  await writeFile(
++    path.join(directory, PREBUILT_BUNDLES_FILENAME),
++    `${JSON.stringify({ serverBundle, clientBundle })}\n`,
++  );
++  process.stdout.write(
++    `pre-compiled ${id}: server ${serverBundle?.length ?? 0}B, client ${clientBundle?.length ?? 0}B in ${Date.now() - started}ms\n`,
++  );
++}
