From: "ZHAO Jin-Xiang" <xiaoxiangmoe@gmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] cherry-studio: 1.9.11 -> 2.2.3
Date: Fri, 27 Nov 2026 14:33:37 +0000
Message-ID: <594197.patch.ff7fe72d82a4@nixpkgs.nixlore.dev>
In-Reply-To: <594197@nixpkgs.nixlore.dev>
References: <594197@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/594197/commits/ff7fe72d82a4e574694ccde6de1e061a086608ab
X-GitHub-Login: nixpkgs-ci
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

(cherry picked from commit 31c6c6666ac7fb4acac7deb265d123ead99bfba0)
---
 pkgs/by-name/ch/cherry-studio/package.nix     |  83 +++++++++++---
 .../cherry-studio/skip-binary-download.patch  | 103 ++++++++++++++++++
 2 files changed, 170 insertions(+), 16 deletions(-)
 create mode 100644 pkgs/by-name/ch/cherry-studio/skip-binary-download.patch

diff --git a/pkgs/by-name/ch/cherry-studio/package.nix b/pkgs/by-name/ch/cherry-studio/package.nix
index 26a8791fd2e2..02e2303d6d0d 100644
--- a/pkgs/by-name/ch/cherry-studio/package.nix
+++ b/pkgs/by-name/ch/cherry-studio/package.nix
@@ -3,18 +3,26 @@
   stdenv,
   fetchFromGitHub,
   fetchPnpmDeps,
-  electron_40,
+  git,
+  electron_45,
   nodejs-slim,
-  pnpm_10_29_2,
+  pnpm_12,
   pnpmConfigHook,
   makeWrapper,
   writableTmpDirAsHomeHook,
   copyDesktopItems,
   cctools,
+  swift,
+  apple-sdk_26,
+  swiftpm,
   autoPatchelfHook,
   pkg-config,
   makeDesktopItem,
   nix-update-script,
+  bun,
+  mise,
+  ripgrep,
+  uv,
   alsa-lib,
   libevdev,
   libx11,
@@ -22,39 +30,52 @@
   libxfixes,
   libxtst,
   wayland,
+  glib,
+  gdk-pixbuf,
+  dbus,
+  rust-jemalloc-sys,
+  aws-lc,
+  zstd,
+  openssl,
   commandLineArgs ? "",
 }:
 
 let
-  electron = electron_40;
-  pnpm = pnpm_10_29_2;
+  electron = electron_45;
+  pnpm = pnpm_12;
 in
 stdenv.mkDerivation (finalAttrs: {
   pname = "cherry-studio";
-  version = "1.9.11";
+  version = "2.2.3";
 
   src = fetchFromGitHub {
     owner = "CherryHQ";
     repo = "cherry-studio";
     tag = "v${finalAttrs.version}";
-    hash = "sha256-NbjFPHMh8LSqUv3wpXI/hBU9aJFe76l5UyoZ2XqX0hg=";
+    hash = "sha256-FXrLT/uOzw0ZvX3TZRhFg6XmPDrUWOzYqVuwlhW0oqQ=";
   };
 
+  patches = [
+    # Avoid network access and Docker in upstream's packaging hooks. External
+    # tools are bundled from nixpkgs, and native addons are built from source.
+    ./skip-binary-download.patch
+  ];
+
   postPatch = ''
-    substituteInPlace src/main/services/ConfigManager.ts \
-      --replace-fail "ConfigKeys.AutoUpdate, true" "ConfigKeys.AutoUpdate, false" \
-      --replace-fail "ConfigKeys.AutoUpdate, value" "ConfigKeys.AutoUpdate, false"
-    substituteInPlace src/main/services/AppUpdater.ts \
-      --replace-fail " = isActive" " = false"
-    substituteInPlace src/renderer/src/hooks/useSettings.ts \
-      --replace-fail "isAutoUpdate)" "false)"
+    substituteInPlace src/shared/data/preference/preferenceSchemas.ts \
+      --replace-fail "'app.dist.auto_update.enabled': true" "'app.dist.auto_update.enabled': false"
+  ''
+  + lib.optionalString stdenv.hostPlatform.isLinux ''
+    substituteInPlace src/main/core/paths/pathRegistry.ts \
+      --replace-fail "process.resourcesPath" "'$out/opt/cherry-studio/resources'"
   '';
 
   pnpmDeps = fetchPnpmDeps {
     inherit (finalAttrs) pname version src;
     inherit pnpm;
-    fetcherVersion = 3;
-    hash = "sha256-9Vx4WzQjwNxPAkz+FjjqnMQxJviP4e0EhkQBN9Y+ujo=";
+    nativeBuildInputs = [ git ];
+    fetcherVersion = 5;
+    hash = "sha256-MisVR5FmssModvjGMbAyQC2FuJWTVvMtr19jtbTWoAk=";
   };
 
   nativeBuildInputs = [
@@ -66,7 +87,12 @@ stdenv.mkDerivation (finalAttrs: {
     writableTmpDirAsHomeHook
     copyDesktopItems
   ]
-  ++ lib.optionals stdenv.hostPlatform.isDarwin [ cctools.libtool ]
+  ++ lib.optionals stdenv.hostPlatform.isDarwin [
+    cctools.libtool
+    # apple-sdk_26 defines INFINITY in math.h even with Clang modules enabled. apple-sdk_27 break the better-sqlite3 build.
+    (swift.override { apple-sdk_27 = apple-sdk_26; })
+    swiftpm
+  ]
   ++ lib.optionals stdenv.hostPlatform.isElf [
     autoPatchelfHook
     pkg-config
@@ -81,6 +107,13 @@ stdenv.mkDerivation (finalAttrs: {
     libxtst
     libxfixes
     wayland
+    glib
+    gdk-pixbuf
+    dbus
+    rust-jemalloc-sys
+    aws-lc
+    zstd
+    openssl
   ];
 
   autoPatchelfIgnoreMissingDeps = [
@@ -88,6 +121,7 @@ stdenv.mkDerivation (finalAttrs: {
   ];
 
   strictDeps = true;
+  __structuredAttrs = true;
 
   env = {
     ELECTRON_SKIP_BINARY_DOWNLOAD = "1";
@@ -100,7 +134,22 @@ stdenv.mkDerivation (finalAttrs: {
     cp -r "${electron.dist}" $HOME/.electron-dist
     chmod -R u+w $HOME/.electron-dist
 
+    pnpm run postinstall
     node_modules/.bin/electron-vite build
+    node_modules/.bin/electron-vite build --config electron.vite.entries.config.ts
+
+    bundledBinaries=resources/binaries/${stdenv.hostPlatform.node.platform}-${stdenv.hostPlatform.node.arch}
+    mkdir -p "$bundledBinaries"
+    ln -s ${lib.getExe mise} "$bundledBinaries/mise"
+    ln -s ${lib.getExe bun} "$bundledBinaries/bun"
+    ln -s ${lib.getExe uv} "$bundledBinaries/uv"
+    ln -s ${lib.getExe' uv "uvx"} "$bundledBinaries/uvx"
+    ln -s ${lib.getExe ripgrep} "$bundledBinaries/rg"
+    echo ${mise.version} > "$bundledBinaries/.mise-version"
+    echo ${bun.version} > "$bundledBinaries/.bun-version"
+    echo ${uv.version} > "$bundledBinaries/.uv-version"
+    echo ${ripgrep.version} > "$bundledBinaries/.rg-version"
+
     npm_config_nodedir=${electron.headers} npm_config_build_from_source=true node_modules/.bin/electron-builder --dir \
       --config=electron-builder.yml \
       --config.mac.identity=null \
@@ -142,6 +191,8 @@ stdenv.mkDerivation (finalAttrs: {
     install -Dm644 build/icon.png $out/share/icons/cherry-studio.png
     makeWrapper ${lib.getExe electron} $out/bin/cherry-studio \
       --inherit-argv0 \
+      --set ELECTRON_FORCE_IS_PACKAGED 1 \
+      --add-flags "--no-sandbox" \
       --add-flags $out/opt/cherry-studio/resources/app.asar \
       --add-flags "\''${NIXOS_OZONE_WL:+\''${WAYLAND_DISPLAY:+--ozone-platform-hint=auto --enable-features=WaylandWindowDecorations --enable-wayland-ime=true --wayland-text-input-version=3}}" \
       --add-flags ${lib.escapeShellArg commandLineArgs}
diff --git a/pkgs/by-name/ch/cherry-studio/skip-binary-download.patch b/pkgs/by-name/ch/cherry-studio/skip-binary-download.patch
new file mode 100644
index 000000000000..c4e24c98d528
--- /dev/null
+++ b/pkgs/by-name/ch/cherry-studio/skip-binary-download.patch
@@ -0,0 +1,103 @@
+--- a/scripts/packaging/before-pack.js
++++ b/scripts/packaging/before-pack.js
+@@ -1,11 +1,9 @@
+ const { Arch } = require('electron-builder')
+ const { rebuild } = require('@electron/rebuild')
+-const { execSync } = require('child_process')
+ const fs = require('fs')
+ const path = require('path')
+ const { parse } = require('yaml')
+
+-const { ensureLinuxNativeArtifact } = require('../linux-native/download')
+ const { buildSelectionPanel } = require('../../native/selection-panel/build')
+ const { buildExternalApp } = require('../../native/external-app/build.cjs')
+
+@@ -98,11 +96,7 @@
+   linuxmusl: 'linuxmusl'
+ }
+
+-async function prepareNativeModulesForElectron(
+-  context,
+-  rebuildFn = rebuild,
+-  ensureLinuxArtifact = ensureLinuxNativeArtifact
+-) {
++async function prepareNativeModulesForElectron(context, rebuildFn = rebuild) {
+   const arch = context.arch === Arch.arm64 ? 'arm64' : 'x64'
+   const platformName = context.packager.platform.name
+   const platform = platformToArch[platformName]
+@@ -113,18 +107,6 @@
+     throw new Error(`Cannot resolve Electron rebuild target for ${platformName}-${arch}`)
+   }
+
+-  if (platform === 'linux') {
+-    if (context.arch !== Arch.arm64 && context.arch !== Arch.x64) {
+-      throw new Error(`Unsupported Linux packaging architecture: ${context.arch}`)
+-    }
+-    const artifact = ensureLinuxArtifact({ projectRoot, arch })
+-    process.stdout.write(
+-      `${artifact.cached ? 'Verified cached' : 'Downloaded'} GLIBC-compatible better-sqlite3 for ` +
+-        `linux-${arch} (${artifact.inspection.sha256})\n`
+-    )
+-    return
+-  }
+-
+   const moduleRoot = path.dirname(require.resolve('better-sqlite3/package.json', { paths: [projectRoot] }))
+   const sourceBinding = path.join(moduleRoot, 'build/Release/better_sqlite3.node')
+   fs.rmSync(sourceBinding, { force: true })
+@@ -226,13 +208,6 @@
+   buildExternalApp({ platform, arch, packaging: true })
+   assertPrebuiltPackages(platform, arch)
+
+-  console.log(`Downloading bundled binaries for ${platform}-${arch}...`)
+-  execSync(`node "${path.join(__dirname, '../download-binaries.js')}" ${platform} ${arch} --packaging`, {
+-    stdio: 'inherit'
+-  })
+-  // Fail the build rather than ship a half-empty resources/binaries/<platform>.
+-  require('../download-binaries').verifyBundledBinaries(platform, arch)
+-
+   const excludePackages = async (packagesToExclude) => {
+     // 从项目根目录的 electron-builder.yml 读取 files 配置，避免多次覆盖配置导致出错
+     const electronBuilderConfigPath = path.join(__dirname, '../..', 'electron-builder.yml')
+--- a/scripts/packaging/after-pack.js
++++ b/scripts/packaging/after-pack.js
+@@ -3,8 +3,6 @@
+ const { createRequire } = require('node:module')
+ const path = require('path')
+
+-const { readProjectBuildMetadata, replacePackagedBetterSqlite3 } = require('../linux-native/compat')
+-
+ function installComputerUseRuntime(context) {
+   const platform = context.electronPlatformName
+   const arch = context.arch === Arch.arm64 ? 'arm64' : context.arch === Arch.x64 ? 'x64' : null
+@@ -55,20 +53,5 @@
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
+--- a/native/external-app/build.cjs
++++ b/native/external-app/build.cjs
+@@ -35,7 +35,7 @@
+   const temporary = mkdtempSync(path.join(directory, '.external-app-'))
+   const output = path.join(temporary, 'external-app.node')
+   try {
+-    if (platform === 'linux' && (packaging || arch !== process.arch)) {
++    if (platform === 'linux' && arch !== process.arch) {
+       cpSync(__dirname, path.join(temporary, 'source'), {
+         recursive: true,
+         filter: (file) => file !== path.join(__dirname, 'build')
