From: "Gaetan Lepage" <gaetan@glepage.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] cherry-studio: 2.2.6 -> 2.2.8
Date: Thu, 10 Dec 2026 16:34:01 +0000
Message-ID: <600406.patch.28f4c0452625@nixpkgs.nixlore.dev>
In-Reply-To: <600406@nixpkgs.nixlore.dev>
References: <600406@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/600406/commits/28f4c0452625324f73925dcb278c31f0314d4794
X-GitHub-Login: GaetanLepage
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit
Message-ID: <20261210163401.gkx_DKNkwD9Aub8OX4gsxcvMOXM7-qwYFfF2kq3kORM@z>

Diff: https://github.com/CherryHQ/cherry-studio/compare/v2.2.6...v2.2.8

Changelog: https://github.com/CherryHQ/cherry-studio/releases/tag/v2.2.8

Assisted-by: Claude Code (claude-opus-5-5)
---
 pkgs/by-name/ch/cherry-studio/package.nix     |  38 ++++--
 .../ch/cherry-studio/reproducible-build.patch |  14 ++-
 .../cherry-studio/skip-binary-download.patch  | 109 +++++++++---------
 3 files changed, 91 insertions(+), 70 deletions(-)

diff --git a/pkgs/by-name/ch/cherry-studio/package.nix b/pkgs/by-name/ch/cherry-studio/package.nix
index 1bffe4ea9355..123ddc3c063e 100644
--- a/pkgs/by-name/ch/cherry-studio/package.nix
+++ b/pkgs/by-name/ch/cherry-studio/package.nix
@@ -15,6 +15,7 @@
   swift,
   apple-sdk_26,
   swiftpm,
+  xcbuild,
   autoPatchelfHook,
   pkg-config,
   makeDesktopItem,
@@ -47,19 +48,20 @@ let
 in
 stdenv.mkDerivation (finalAttrs: {
   pname = "cherry-studio";
-  version = "2.2.6";
+  version = "2.2.8";
 
   src = fetchFromGitHub {
     owner = "CherryHQ";
     repo = "cherry-studio";
     tag = "v${finalAttrs.version}";
-    hash = "sha256-35/CbftqDMdYsT/pIZmgOXvZ6wnbpWYzKwtSzaqPy/4=";
+    hash = "sha256-CmmhE0iEkm9VPpRzZLsskEgxCW0rcpWloyOf9q9q3Js=";
   };
 
   patches = [
     # Avoid network access and Docker in upstream's packaging hooks. External
     # tools are bundled from nixpkgs, and native addons are built from source.
     ./skip-binary-download.patch
+
     # Ensure reproducible builds: drop Rolldown region comments leaking absolute
     # worker importer paths, avoid PID-suffixed output names and Clang module
     # caching for the selection panel, and strip Swift helper debug info at link time.
@@ -68,11 +70,15 @@ stdenv.mkDerivation (finalAttrs: {
 
   postPatch = ''
     substituteInPlace src/shared/data/preference/preferenceSchemas.ts \
-      --replace-fail "'app.dist.auto_update.enabled': true" "'app.dist.auto_update.enabled': false"
+      --replace-fail \
+        "'app.dist.auto_update.enabled': true" \
+        "'app.dist.auto_update.enabled': false"
   ''
   + lib.optionalString stdenv.hostPlatform.isLinux ''
     substituteInPlace src/main/core/paths/pathRegistry.ts \
-      --replace-fail "process.resourcesPath" "'$out/opt/cherry-studio/resources'"
+      --replace-fail \
+        "process.resourcesPath" \
+        "'$out/opt/cherry-studio/resources'"
   '';
 
   pnpmDeps = fetchPnpmDeps {
@@ -80,7 +86,7 @@ stdenv.mkDerivation (finalAttrs: {
     inherit pnpm;
     nativeBuildInputs = [ git ];
     fetcherVersion = 5;
-    hash = "sha256-SFcRhEpxESe3reReeA8Ue0Sa08uXA7g1HqWMS50qBBc=";
+    hash = "sha256-d1wpSqC7I6kEiZWrGBv6QXW//asf8zz7yisMHVg3/YM=";
   };
 
   nativeBuildInputs = [
@@ -97,6 +103,8 @@ stdenv.mkDerivation (finalAttrs: {
     # apple-sdk_26 defines INFINITY in math.h even with Clang modules enabled. apple-sdk_27 break the better-sqlite3 build.
     (swift.override { apple-sdk_27 = apple-sdk_26; })
     swiftpm
+    # node-gyp needs `xcodebuild -version` to rebuild better-sqlite3
+    xcbuild
   ]
   ++ lib.optionals stdenv.hostPlatform.isElf [
     autoPatchelfHook
@@ -139,6 +147,13 @@ stdenv.mkDerivation (finalAttrs: {
     NIX_CFLAGS_LINK = "-Wl,-S";
   };
 
+  # pnpmConfigHook only patches shebangs in the root node_modules. Workspace bin
+  # shims keep `#!/bin/sh`, i.e. bash 3.2 on Darwin, whose `command -p -v` answers
+  # from PATH, so the shims call `command -p sed` and fail in the sandbox.
+  preBuild = ''
+    patchShebangs packages/*/node_modules/.bin native/system-speech/node_modules/.bin
+  '';
+
   buildPhase = ''
     runHook preBuild
 
@@ -193,13 +208,16 @@ stdenv.mkDerivation (finalAttrs: {
   ''
   + lib.optionalString stdenv.hostPlatform.isLinux ''
     mkdir -p $out/opt/cherry-studio
+
     ${
-      if stdenv.hostPlatform.isAarch64 then
-        "cp -r dist/linux-arm64-unpacked/{resources,LICENSE*} $out/opt/cherry-studio"
-      else
-        "cp -r dist/linux-unpacked/{resources,LICENSE*} $out/opt/cherry-studio"
+      let
+        distDirName = if stdenv.hostPlatform.isAarch64 then "linux-arm64-unpacked" else "linux-unpacked";
+      in
+      "cp -r dist/${distDirName}/{resources,LICENSE*} $out/opt/cherry-studio"
     }
+
     install -Dm644 build/icon.png $out/share/icons/cherry-studio.png
+
     makeWrapper ${lib.getExe electron} $out/bin/cherry-studio \
       --inherit-argv0 \
       --set ELECTRON_FORCE_IS_PACKAGED 1 \
@@ -217,7 +235,7 @@ stdenv.mkDerivation (finalAttrs: {
   meta = {
     description = "Desktop client that supports for multiple LLM providers";
     homepage = "https://github.com/CherryHQ/cherry-studio";
-    changelog = "https://github.com/CherryHQ/cherry-studio/releases/tag/v${finalAttrs.version}";
+    changelog = "https://github.com/CherryHQ/cherry-studio/releases/tag/${finalAttrs.src.tag}";
     mainProgram = "cherry-studio";
     platforms = with lib.platforms; linux ++ darwin;
     maintainers = with lib.maintainers; [ xiaoxiangmoe ];
diff --git a/pkgs/by-name/ch/cherry-studio/reproducible-build.patch b/pkgs/by-name/ch/cherry-studio/reproducible-build.patch
index 724b8b6c99f7..ea28ea84c39c 100644
--- a/pkgs/by-name/ch/cherry-studio/reproducible-build.patch
+++ b/pkgs/by-name/ch/cherry-studio/reproducible-build.patch
@@ -1,16 +1,18 @@
 --- a/electron.vite.config.ts
 +++ b/electron.vite.config.ts
-@@ -224,6 +224,7 @@
-       },
+@@ -289,7 +289,8 @@ const allConfigs: UserConfig = {
        lib: { entry: resolve(__dirname, 'src/main/main.ts') },
        rolldownOptions: {
-+        experimental: { attachDebugInfo: 'none' },
+         experimental: {
+-          nativeMagicString: true
++          nativeMagicString: true,
++          attachDebugInfo: 'none'
+         },
          output: {
            manualChunks: (id) => {
-             // conf removes its containing file from require.cache; isolate it so the app entry stays cached.
 --- a/native/selection-panel/build.js
 +++ b/native/selection-panel/build.js
-@@ -12,12 +12,13 @@
+@@ -12,12 +12,13 @@ function buildSelectionPanel({ platform = process.platform, arch = process.arch
  
    const destination = path.join(projectRoot, 'resources/binaries', `darwin-${arch}`, 'selection-panel.node')
    mkdirSync(path.dirname(destination), { recursive: true })
@@ -27,7 +29,7 @@
          '-std=c++17',
 --- a/native/system-speech/scripts/build-native.cjs
 +++ b/native/system-speech/scripts/build-native.cjs
-@@ -6,7 +6,7 @@
+@@ -6,7 +6,7 @@ function buildAppleHelper(arch) {
    const triple = { arm64: 'arm64-apple-macosx13.0', x64: 'x86_64-apple-macosx13.0' }[arch]
    if (!triple) throw new Error('Unsupported Apple speech helper architecture')
    const packageRoot = resolve(__dirname, '..')
diff --git a/pkgs/by-name/ch/cherry-studio/skip-binary-download.patch b/pkgs/by-name/ch/cherry-studio/skip-binary-download.patch
index 0707f2aa15a7..07cb8f437e7a 100644
--- a/pkgs/by-name/ch/cherry-studio/skip-binary-download.patch
+++ b/pkgs/by-name/ch/cherry-studio/skip-binary-download.patch
@@ -1,21 +1,65 @@
+--- a/native/external-app/build.cjs
++++ b/native/external-app/build.cjs
+@@ -35,7 +35,7 @@ function buildExternalApp({ platform = process.platform, arch = process.arch, pa
+   const temporary = mkdtempSync(path.join(directory, '.external-app-'))
+   const output = path.join(temporary, 'external-app.node')
+   try {
+-    if (platform === 'linux' && (packaging || arch !== process.arch)) {
++    if (platform === 'linux' && arch !== process.arch) {
+       cpSync(__dirname, path.join(temporary, 'source'), {
+         recursive: true,
+         filter: (file) => file !== path.join(__dirname, 'build')
+--- a/scripts/packaging/after-pack.js
++++ b/scripts/packaging/after-pack.js
+@@ -3,8 +3,6 @@ const fs = require('fs')
+ const { createRequire } = require('node:module')
+ const path = require('path')
+ 
+-const { readProjectBuildMetadata, replacePackagedBetterSqlite3 } = require('../linux-native/compat')
+-
+ function installComputerUseRuntime(context) {
+   const platform = context.electronPlatformName
+   const arch = context.arch === Arch.arm64 ? 'arm64' : context.arch === Arch.x64 ? 'x64' : null
+@@ -55,20 +53,5 @@ exports.default = async function (context) {
+   if (platform === 'windows') {
+     fs.rmSync(path.join(context.appOutDir, 'LICENSE.electron.txt'), { force: true })
+     fs.rmSync(path.join(context.appOutDir, 'LICENSES.chromium.html'), { force: true })
+-  } else if (platform === 'linux') {
+-    const arch = context.arch === Arch.arm64 ? 'arm64' : context.arch === Arch.x64 ? 'x64' : null
+-    if (!arch) throw new Error(`Unsupported Linux packaging architecture: ${context.arch}`)
+-
+-    const projectRoot = path.join(__dirname, '../..')
+-    const { destination, manifest } = replacePackagedBetterSqlite3({
+-      projectRoot,
+-      appOutDir: context.appOutDir,
+-      arch,
+-      metadata: readProjectBuildMetadata(projectRoot)
+-    })
+-    process.stdout.write(
+-      `Installed GLIBC-compatible better-sqlite3 for linux-${arch} at ${destination} ` +
+-        `(ABI ${manifest.electronAbi}, ${JSON.stringify(manifest.requirements)})\n`
+-    )
+   }
+ }
 --- a/scripts/packaging/before-pack.js
 +++ b/scripts/packaging/before-pack.js
-@@ -1,11 +1,9 @@
+@@ -1,12 +1,10 @@
+ const { createHash } = require('node:crypto')
  const { Arch } = require('electron-builder')
  const { rebuild } = require('@electron/rebuild')
 -const { execSync } = require('child_process')
  const fs = require('fs')
  const path = require('path')
  const { parse } = require('yaml')
-
+ 
 -const { ensureLinuxNativeArtifact } = require('../linux-native/download')
  const { buildSelectionPanel } = require('../../native/selection-panel/build')
  const { buildExternalApp } = require('../../native/external-app/build.cjs')
-
-@@ -98,11 +96,7 @@
+ 
+@@ -108,11 +106,7 @@ const platformToArch = {
    linuxmusl: 'linuxmusl'
  }
-
+ 
 -async function prepareNativeModulesForElectron(
 -  context,
 -  rebuildFn = rebuild,
@@ -25,10 +69,10 @@
    const arch = context.arch === Arch.arm64 ? 'arm64' : 'x64'
    const platformName = context.packager.platform.name
    const platform = platformToArch[platformName]
-@@ -113,18 +107,6 @@
+@@ -123,18 +117,6 @@ async function prepareNativeModulesForElectron(
      throw new Error(`Cannot resolve Electron rebuild target for ${platformName}-${arch}`)
    }
-
+ 
 -  if (platform === 'linux') {
 -    if (context.arch !== Arch.arm64 && context.arch !== Arch.x64) {
 -      throw new Error(`Unsupported Linux packaging architecture: ${context.arch}`)
@@ -42,12 +86,12 @@
 -  }
 -
    const moduleRoot = path.dirname(require.resolve('better-sqlite3/package.json', { paths: [projectRoot] }))
-   const sourceBinding = path.join(moduleRoot, 'build/Release/better_sqlite3.node')
-   fs.rmSync(sourceBinding, { force: true })
-@@ -227,13 +209,6 @@
+   const targetPrebuild = path.join(moduleRoot, `prebuilds/${platform}-${arch}.node`)
+   const nativeCacheDir = process.env.CHERRY_ELECTRON_NATIVE_CACHE?.trim()
+@@ -280,13 +262,6 @@ exports.default = async function (context) {
    buildExternalApp({ platform, arch, packaging: true })
    assertPrebuiltPackages(platform, arch)
-
+ 
 -  console.log(`Downloading bundled binaries for ${platform}-${arch}...`)
 -  execSync(`node "${path.join(__dirname, '../download-binaries.js')}" ${platform} ${arch} --packaging`, {
 -    stdio: 'inherit'
@@ -58,46 +102,3 @@
    const excludePackages = async (packagesToExclude) => {
      // 从项目根目录的 electron-builder.yml 读取 files 配置，避免多次覆盖配置导致出错
      const electronBuilderConfigPath = path.join(__dirname, '../..', 'electron-builder.yml')
---- a/scripts/packaging/after-pack.js
-+++ b/scripts/packaging/after-pack.js
-@@ -3,8 +3,6 @@
- const { createRequire } = require('node:module')
- const path = require('path')
-
--const { readProjectBuildMetadata, replacePackagedBetterSqlite3 } = require('../linux-native/compat')
--
- function installComputerUseRuntime(context) {
-   const platform = context.electronPlatformName
-   const arch = context.arch === Arch.arm64 ? 'arm64' : context.arch === Arch.x64 ? 'x64' : null
-@@ -55,20 +53,5 @@
-   if (platform === 'windows') {
-     fs.rmSync(path.join(context.appOutDir, 'LICENSE.electron.txt'), { force: true })
-     fs.rmSync(path.join(context.appOutDir, 'LICENSES.chromium.html'), { force: true })
--  } else if (platform === 'linux') {
--    const arch = context.arch === Arch.arm64 ? 'arm64' : context.arch === Arch.x64 ? 'x64' : null
--    if (!arch) throw new Error(`Unsupported Linux packaging architecture: ${context.arch}`)
--
--    const projectRoot = path.join(__dirname, '../..')
--    const { destination, manifest } = replacePackagedBetterSqlite3({
--      projectRoot,
--      appOutDir: context.appOutDir,
--      arch,
--      metadata: readProjectBuildMetadata(projectRoot)
--    })
--    process.stdout.write(
--      `Installed GLIBC-compatible better-sqlite3 for linux-${arch} at ${destination} ` +
--        `(ABI ${manifest.electronAbi}, ${JSON.stringify(manifest.requirements)})\n`
--    )
-   }
- }
---- a/native/external-app/build.cjs
-+++ b/native/external-app/build.cjs
-@@ -35,7 +35,7 @@
-   const temporary = mkdtempSync(path.join(directory, '.external-app-'))
-   const output = path.join(temporary, 'external-app.node')
-   try {
--    if (platform === 'linux' && (packaging || arch !== process.arch)) {
-+    if (platform === 'linux' && arch !== process.arch) {
-       cpSync(__dirname, path.join(temporary, 'source'), {
-         recursive: true,
-         filter: (file) => file !== path.join(__dirname, 'build')
