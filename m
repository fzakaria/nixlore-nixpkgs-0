From: "TomaSajt" <62384384+TomaSajt@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 4/4] voicevox: 0.24.2 -> 0.25.0
Date: Tue, 02 Dec 2025 12:31:16 +0000
Message-ID: <467103.patch.fe9fa5868aaa@nixpkgs.nixlore.dev>
In-Reply-To: <467103@nixpkgs.nixlore.dev>
References: <467103@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/467103/commits/fe9fa5868aaa090f5c76d8cd8728c69f58090194
X-GitHub-Login: nixpkgs-ci
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

(cherry picked from commit 7a22d7784f1008891ef75fb5bd7fba1860738a1b)
---
 pkgs/by-name/vo/voicevox/hardcode-paths.patch | 49 ++++++++++++++-----
 pkgs/by-name/vo/voicevox/package.nix          | 22 ++++-----
 2 files changed, 46 insertions(+), 25 deletions(-)

diff --git a/pkgs/by-name/vo/voicevox/hardcode-paths.patch b/pkgs/by-name/vo/voicevox/hardcode-paths.patch
index 9fc62c5f6b72..013d2fa79489 100644
--- a/pkgs/by-name/vo/voicevox/hardcode-paths.patch
+++ b/pkgs/by-name/vo/voicevox/hardcode-paths.patch
@@ -11,15 +11,15 @@ index cc5e2b9..29140f8 100644
          "executionArgs": [],
          "host": "http://127.0.0.1:50021"
      }
-diff --git a/electron-builder.config.cjs b/electron-builder.config.cjs
-index d2a21b4..7b338c0 100644
---- a/electron-builder.config.cjs
-+++ b/electron-builder.config.cjs
-@@ -40,17 +40,6 @@ const isArm64 = process.arch === "arm64";
+diff --git a/build/electronBuilderConfig.ts b/build/electronBuilderConfig.ts
+index 83dcc10..114fb9d 100644
+--- a/build/electronBuilderConfig.ts
++++ b/build/electronBuilderConfig.ts
+@@ -45,17 +45,6 @@ const isArm64 = process.arch === "arm64";
  // cf: https://k-hyoda.hatenablog.com/entry/2021/10/23/000349#%E8%BF%BD%E5%8A%A0%E5%B1%95%E9%96%8B%E3%83%95%E3%82%A1%E3%82%A4%E3%83%AB%E5%85%88%E3%81%AE%E8%A8%AD%E5%AE%9A
  const extraFilePrefix = isMac ? "MacOS/" : "";
  
--const sevenZipFile = readdirSync(resolve(__dirname, "vendored", "7z")).find(
+-const sevenZipFile = readdirSync(path.join(rootDir, "vendored", "7z")).find(
 -  // Windows: 7za.exe, Linux: 7zzs, macOS: 7zz
 -  (fileName) => ["7za.exe", "7zzs", "7zz"].includes(fileName),
 -);
@@ -30,29 +30,29 @@ index d2a21b4..7b338c0 100644
 -  );
 -}
 -
- /** @type {import("electron-builder").Configuration} */
- const builderOptions = {
+ const builderOptions: ElectronBuilderConfiguration = {
    beforeBuild: async () => {
-@@ -91,14 +80,6 @@ const builderOptions = {
+     if (existsSync(path.join(rootDir, "dist_electron"))) {
+@@ -97,14 +86,6 @@ const builderOptions: ElectronBuilderConfiguration = {
        from: "build/README.txt",
        to: extraFilePrefix + "README.txt",
      },
 -    {
 -      from: VOICEVOX_ENGINE_DIR,
--      to: join(extraFilePrefix, "vv-engine"),
+-      to: path.join(extraFilePrefix, "vv-engine"),
 -    },
 -    {
--      from: resolve(__dirname, "vendored", "7z", sevenZipFile),
+-      from: path.join(rootDir, "vendored", "7z", sevenZipFile),
 -      to: extraFilePrefix + sevenZipFile,
 -    },
    ],
    // electron-builder installer
    productName: "VOICEVOX",
 diff --git a/src/backend/electron/vvppFile.ts b/src/backend/electron/vvppFile.ts
-index 7e152f1..1aaa8c4 100644
+index f649bf8..de2f3fa 100644
 --- a/src/backend/electron/vvppFile.ts
 +++ b/src/backend/electron/vvppFile.ts
-@@ -220,6 +220,7 @@ export class VvppFileExtractor {
+@@ -224,6 +224,7 @@ export class VvppFileExtractor {
    }
  
    private getSevenZipPath(): string {
@@ -60,3 +60,26 @@ index 7e152f1..1aaa8c4 100644
      let sevenZipPath = import.meta.env.VITE_7Z_BIN_NAME;
      if (!sevenZipPath) {
        throw new Error("7z path is not defined");
+diff --git a/vite.config.ts b/vite.config.ts
+index 3c9e029..c253a6a 100644
+--- a/vite.config.ts
++++ b/vite.config.ts
+@@ -5,7 +5,6 @@ import { rm } from "node:fs/promises";
+ import electronPlugin from "vite-plugin-electron/simple";
+ import tsconfigPaths from "vite-tsconfig-paths";
+ import vue from "@vitejs/plugin-vue";
+-import electronDefaultImport from "electron";
+ import checker from "vite-plugin-checker";
+ import { BuildOptions, defineConfig, loadEnv, Plugin } from "vite";
+ import { quasar } from "@quasar/vite-plugin";
+@@ -17,9 +16,7 @@ import {
+   SourceFile,
+ } from "./tools/checkSuspiciousImports.js";
+ 
+-// @ts-expect-error electronをelectron環境外からimportするとelectronのファイルパスが得られる。
+-// https://github.com/electron/electron/blob/a95180e0806f4adba8009f46124b6bb4853ac0a6/npm/index.js
+-const electronPath = electronDefaultImport as string;
++const electronPath = "@electron_path@";
+ 
+ const nodeTestPaths = ["../tests/unit/**/*.node.{test,spec}.ts"];
+ const browserTestPaths = ["../tests/unit/**/*.browser.{test,spec}.ts"];
diff --git a/pkgs/by-name/vo/voicevox/package.nix b/pkgs/by-name/vo/voicevox/package.nix
index 3b6b99dd7137..5763fc217fd5 100644
--- a/pkgs/by-name/vo/voicevox/package.nix
+++ b/pkgs/by-name/vo/voicevox/package.nix
@@ -11,7 +11,7 @@
   makeWrapper,
   moreutils,
   nodejs,
-  pnpm_9,
+  pnpm_10,
 
   _7zz,
   electron,
@@ -19,21 +19,22 @@
 }:
 
 let
-  pnpm = pnpm_9;
+  pnpm = pnpm_10;
 in
 stdenv.mkDerivation (finalAttrs: {
   pname = "voicevox";
-  version = "0.24.2";
+  version = "0.25.0";
 
   src = fetchFromGitHub {
     owner = "VOICEVOX";
     repo = "voicevox";
     tag = finalAttrs.version;
-    hash = "sha256-ploFrzxIseyUD7LINnFmshrg3QJV8KUkdbvDoJ/VkRk=";
+    hash = "sha256-s8+uHwqxK9my/850C52VT5kshlGrHOOHtopUlsowNeI=";
   };
 
   patches = [
     (replaceVars ./hardcode-paths.patch {
+      electron_path = lib.getExe electron;
       sevenzip_path = lib.getExe _7zz;
       voicevox_engine_path = lib.getExe voicevox-engine;
     })
@@ -41,11 +42,8 @@ stdenv.mkDerivation (finalAttrs: {
 
   postPatch = ''
     # unlock the overly specific pnpm package version pin
-    jq 'del(.packageManager)' package.json | sponge package.json
-
-    substituteInPlace package.json \
-      --replace-fail "999.999.999" "$version" \
-      --replace-fail ' && electron-builder --config electron-builder.config.cjs --publish never' ""
+    # and also set version to a proper value
+    jq "del(.packageManager) | .version = \"$version\"" package.json | sponge package.json
   '';
 
   pnpmDeps = pnpm.fetchDeps {
@@ -65,7 +63,7 @@ stdenv.mkDerivation (finalAttrs: {
     ];
 
     fetcherVersion = 1;
-    hash = "sha256-RKgqFmHQnjHS7yeUIbH9awpNozDOCCHplc/bmfxmMyg=";
+    hash = "sha256-no0oFhy7flet9QH4FEkPJdlwNq5YkjIx8Uat3M2ruKI=";
   };
 
   nativeBuildInputs = [
@@ -96,11 +94,11 @@ stdenv.mkDerivation (finalAttrs: {
     chmod -R u+w electron-dist
 
     # note: we patched out the call to electron-builder in postPatch
-    pnpm run electron:build
+    pnpm run electron:build:compile
 
     pnpm exec electron-builder \
       --dir \
-      --config electron-builder.config.cjs \
+      --config ./build/electronBuilderConfigLoader.cjs \
       -c.electronDist=electron-dist \
       -c.electronVersion=${electron.version}
 
