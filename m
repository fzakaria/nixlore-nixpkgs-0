From: "mslxl" <i@mslxl.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 2/2] subminer: init at 0.19.6
Date: Tue, 21 Jul 2026 13:56:26 +0000
Message-ID: <544228.patch.cd13385e072e@nixpkgs.nixlore.dev>
In-Reply-To: <544228@nixpkgs.nixlore.dev>
References: <544228@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/544228/commits/cd13385e072e6cfcea5ccacc0991d0c65ba8f75b
X-GitHub-Login: mslxl
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Assisted-by: OpenAI Codex (GPT-5.6-sol)
---
 .../by-name/su/subminer/disable-updates.patch |  84 +++++
 .../fix-yomitan-extension-permissions.patch   |  53 ++++
 pkgs/by-name/su/subminer/package.nix          | 298 ++++++++++++++++++
 .../su/subminer/use-packaged-launcher.patch   | 207 ++++++++++++
 4 files changed, 642 insertions(+)
 create mode 100644 pkgs/by-name/su/subminer/disable-updates.patch
 create mode 100644 pkgs/by-name/su/subminer/fix-yomitan-extension-permissions.patch
 create mode 100644 pkgs/by-name/su/subminer/package.nix
 create mode 100644 pkgs/by-name/su/subminer/use-packaged-launcher.patch

diff --git a/pkgs/by-name/su/subminer/disable-updates.patch b/pkgs/by-name/su/subminer/disable-updates.patch
new file mode 100644
index 000000000000..d1176e5b90b1
--- /dev/null
+++ b/pkgs/by-name/su/subminer/disable-updates.patch
@@ -0,0 +1,84 @@
+diff --git a/src/main/runtime/tray-runtime.ts b/src/main/runtime/tray-runtime.ts
+index b490435..393900f 100644
+--- a/src/main/runtime/tray-runtime.ts
++++ b/src/main/runtime/tray-runtime.ts
+@@ -132,10 +132,6 @@ export function buildTrayMenuTemplateRuntime(handlers: TrayMenuActionHandlers):
+       label: 'Configure AniList',
+       click: handlers.openAnilistSetup,
+     },
+-    {
+-      label: 'Check for Updates',
+-      click: handlers.checkForUpdates,
+-    },
+     { type: 'separator' },
+     {
+       label: 'Quit',
+diff --git a/src/main/runtime/update/update-service.ts b/src/main/runtime/update/update-service.ts
+index 1fcd50e..89ad322 100644
+--- a/src/main/runtime/update/update-service.ts
++++ b/src/main/runtime/update/update-service.ts
+@@ -212,27 +212,14 @@ export function createUpdateService(deps: UpdateServiceDeps) {
+   }
+
+   return {
+-    checkForUpdates(request: UpdateCheckRequest): Promise<UpdateCheckResult> {
+-      const key = getInFlightKey(request);
+-      const inFlight = inFlightBySource.get(key);
+-      if (inFlight) return inFlight;
+-      const nextInFlight = runCheck(request).finally(() => {
+-        inFlightBySource.delete(key);
+-      });
+-      inFlightBySource.set(key, nextInFlight);
+-      return nextInFlight;
++    checkForUpdates(_request: UpdateCheckRequest): Promise<UpdateCheckResult> {
++      return Promise.resolve({ status: 'skipped' });
+     },
+-    startAutomaticChecks(options: { startupDelayMs?: number; pollIntervalMs?: number } = {}): void {
+-      const setTimeoutFn = deps.setTimeout ?? setTimeout;
+-      const setIntervalFn = deps.setInterval ?? setInterval;
+-      const startupDelayMs = options.startupDelayMs ?? 15_000;
+-      const pollIntervalMs = options.pollIntervalMs ?? 60 * 60 * 1000;
+-      setTimeoutFn(() => {
+-        void this.checkForUpdates({ source: 'automatic' });
+-      }, startupDelayMs);
+-      setIntervalFn(() => {
+-        void this.checkForUpdates({ source: 'automatic' });
+-      }, pollIntervalMs);
++    startAutomaticChecks(_options: {
++      startupDelayMs?: number;
++      pollIntervalMs?: number;
++    } = {}): void {
++      // Updates are managed by Nix.
+     },
+   };
+ }
++
+diff --git a/src/main.ts b/src/main.ts
+--- a/src/main.ts
++++ b/src/main.ts
+@@ -5575,16 +5575,3 @@
+       },
+       handleOverlayNotificationAction: (notificationId, actionId, noteId) => {
+-        if (
+-          notificationId === UPDATE_AVAILABLE_NOTIFICATION_ID &&
+-          actionId === INSTALL_UPDATE_ACTION_ID
+-        ) {
+-          void getUpdateService()
+-            .checkForUpdates({
+-              source: 'manual',
+-              installWhenAvailable: true,
+-            })
+-            .catch((error) => {
+-              logger.warn('Failed to install update from overlay notification action:', error);
+-            });
+-        }
+         if (actionId === OPEN_ANKI_CARD_ACTION_ID && noteId !== undefined) {
+@@ -6113,8 +6113,2 @@
+ runAndApplyStartupState();
+-void app.whenReady().then(() => {
+-  if (!shouldStartAutomaticUpdateChecks(appState.initialArgs)) {
+-    return;
+-  }
+-  getUpdateService().startAutomaticChecks();
+-});
+ const startupModeFlags = getStartupModeFlags(appState.initialArgs);
diff --git a/pkgs/by-name/su/subminer/fix-yomitan-extension-permissions.patch b/pkgs/by-name/su/subminer/fix-yomitan-extension-permissions.patch
new file mode 100644
index 000000000000..c447490fe8be
--- /dev/null
+++ b/pkgs/by-name/su/subminer/fix-yomitan-extension-permissions.patch
@@ -0,0 +1,53 @@
+diff --git a/src/core/services/yomitan-extension-copy.ts b/src/core/services/yomitan-extension-copy.ts
+index aade802..c5cc710 100644
+--- a/src/core/services/yomitan-extension-copy.ts
++++ b/src/core/services/yomitan-extension-copy.ts
+@@ -29,6 +29,32 @@ function readManifestVersion(manifestPath: string): string | null {
+   }
+ }
+ 
++function makeDirectoriesOwnerWritable(rootPath: string): void {
++  const entries = fs.readdirSync(rootPath, { recursive: true, withFileTypes: true });
++  const directories = entries
++    .filter((entry) => entry.isDirectory())
++    .map((entry) => path.join(entry.parentPath, entry.name));
++
++  for (const directory of [rootPath, ...directories]) {
++    const stat = fs.statSync(directory);
++    fs.chmodSync(directory, stat.mode | 0o200);
++  }
++}
++
++async function makeDirectoriesOwnerWritableAsync(rootPath: string): Promise<void> {
++  const entries = await fs.promises.readdir(rootPath, { recursive: true, withFileTypes: true });
++  const directories = entries
++    .filter((entry) => entry.isDirectory())
++    .map((entry) => path.join(entry.parentPath, entry.name));
++
++  await Promise.all(
++    [rootPath, ...directories].map(async (directory) => {
++      const stat = await fs.promises.stat(directory);
++      await fs.promises.chmod(directory, stat.mode | 0o200);
++    }),
++  );
++}
++
+ async function pathExists(filePath: string): Promise<boolean> {
+   try {
+     await fs.promises.access(filePath);
+@@ -167,6 +193,7 @@ export function ensureExtensionCopy(
+     fs.mkdirSync(extensionsRoot, { recursive: true });
+     fs.rmSync(targetDir, { recursive: true, force: true });
+     fs.cpSync(sourceDir, targetDir, { recursive: true });
++    makeDirectoriesOwnerWritable(targetDir);
+   }
+ 
+   return { targetDir, copied: shouldCopy };
+@@ -218,6 +245,7 @@ async function ensureExtensionCopyAsyncInternal(
+     await fs.promises.mkdir(extensionsRoot, { recursive: true });
+     await fs.promises.rm(targetDir, { recursive: true, force: true });
+     await fs.promises.cp(sourceDir, targetDir, { recursive: true });
++    await makeDirectoriesOwnerWritableAsync(targetDir);
+   }
+ 
+   return { targetDir, copied: shouldCopy };
diff --git a/pkgs/by-name/su/subminer/package.nix b/pkgs/by-name/su/subminer/package.nix
new file mode 100644
index 000000000000..a42ff4715d20
--- /dev/null
+++ b/pkgs/by-name/su/subminer/package.nix
@@ -0,0 +1,298 @@
+{
+  lib,
+  stdenv,
+  fetchFromGitHub,
+  bun,
+  nodejs,
+  electron_42,
+  cacert,
+  git,
+  makeWrapper,
+  makeDesktopItem,
+  copyDesktopItems,
+  desktopToDarwinBundle,
+  mpv,
+  ffmpeg,
+  unzip,
+  writableTmpDirAsHomeHook,
+  swift,
+  stdenvNoCC,
+}:
+
+let
+  electron = electron_42;
+
+  mkBunDeps =
+    {
+      finalAttrs,
+      name,
+      sourceRoot ? finalAttrs.src.name,
+      hashes,
+    }:
+    stdenvNoCC.mkDerivation {
+      pname = "${finalAttrs.pname}-${name}-deps";
+      inherit (finalAttrs) version src;
+
+      nativeBuildInputs = [
+        bun
+        cacert
+        git
+        writableTmpDirAsHomeHook
+      ];
+
+      inherit sourceRoot;
+
+      dontConfigure = true;
+      dontFixup = true;
+
+      buildPhase = ''
+        runHook preBuild
+        export GIT_SSL_CAINFO="${cacert}/etc/ssl/certs/ca-bundle.crt"
+        export SSL_CERT_FILE="${cacert}/etc/ssl/certs/ca-bundle.crt"
+        bun install --frozen-lockfile --ignore-scripts --no-save --no-progress
+        runHook postBuild
+      '';
+
+      installPhase = ''
+        runHook preInstall
+        mkdir -p $out
+        cp -r node_modules $out/
+        runHook postInstall
+      '';
+
+      outputHashAlgo = "sha256";
+      outputHashMode = "recursive";
+      outputHash =
+        hashes.${stdenvNoCC.hostPlatform.system}
+          or (throw "Unsupported system: ${stdenvNoCC.hostPlatform.system}");
+    };
+
+in
+stdenv.mkDerivation (finalAttrs: {
+  pname = "subminer";
+  version = "0.19.6";
+
+  src = fetchFromGitHub {
+    owner = "ksyasuda";
+    repo = "SubMiner";
+    tag = "v${finalAttrs.version}";
+    fetchSubmodules = true;
+    hash = "sha256-5wD2uivFd/KQg2o7Ci/rUJ6ja2FIrXaziFUPyTr2YUk=";
+
+    postCheckout = ''
+      cd "$out"
+      buildTimestamp=$(date -u -d "@$(git log -1 --format=%ct)" "+%Y-%m-%dT%H:%M:%S.000Z")
+      sed -i 's|new Date()\.toISOString()|"'"$buildTimestamp"'"|' scripts/build-yomitan.mjs
+    '';
+  };
+
+  patches = [
+    # Both features are managed by nix
+    ./disable-updates.patch
+    ./use-packaged-launcher.patch
+
+    # Subminer will copy yomitan ext to user dir, which need to reset permissions to writable
+    ./fix-yomitan-extension-permissions.patch
+  ];
+  postPatch = ''
+    substituteInPlace src/main/runtime/command-line-launcher.ts \
+      --replace-fail '@subminerLauncherPath@' "$out/bin/subminer"
+  '';
+
+  rootDeps = mkBunDeps {
+    inherit finalAttrs;
+    name = "root";
+    hashes = {
+      aarch64-darwin = "sha256-dvHiXSfnwSxq6dFTFJ8/1puqdRpzgaI0NkQd/SqSNBg=";
+      x86_64-linux = "sha256-6LEdrfFgBcgN5URhBp86Ni1JayZccPVBhdl4vWZ6X1A=";
+    };
+  };
+
+  statsDeps = mkBunDeps {
+    inherit finalAttrs;
+    name = "stats";
+    sourceRoot = "${finalAttrs.src.name}/stats";
+    hashes = {
+      aarch64-darwin = "sha256-UAcYgmXZ7hbncfTEOd34jCxzEhfpulpa8gqonAnvl+g=";
+      x86_64-linux = "sha256-EUGAScIwayMEi9WKywMm9Qh1cNZt6Kk7X17fFtLp4FE=";
+    };
+  };
+
+  texthookerDeps = mkBunDeps {
+    inherit finalAttrs;
+    name = "texthooker";
+    sourceRoot = "${finalAttrs.src.name}/vendor/texthooker-ui";
+    hashes = {
+      aarch64-darwin = "sha256-y06z7KaPsbbTgLOmuckrK8zBPQPb4JuWHdIRhZcNRf0=";
+      x86_64-linux = "sha256-PFkxxn/rof6ZRIrSEMLGt/wXXl5cjO39H/uGMH0kPes=";
+    };
+  };
+
+  yomitanDeps = mkBunDeps {
+    inherit finalAttrs;
+    name = "yomitan";
+    sourceRoot = "${finalAttrs.src.name}/vendor/subminer-yomitan";
+    hashes = {
+      aarch64-darwin = "sha256-merBEVXaNxC5kpqkWzed68+NlMVGm1gz2vvvlxtpbIo=";
+      x86_64-linux = "sha256-NbXmR7jE4u3mb2MMJYA7zkJOz04cKvs40Nu+qtiannE=";
+    };
+  };
+
+  strictDeps = true;
+  __structuredAttrs = true;
+
+  nativeBuildInputs = [
+    bun
+    nodejs
+    makeWrapper
+    copyDesktopItems
+    unzip
+  ]
+  ++ lib.optionals stdenv.hostPlatform.isDarwin [
+    desktopToDarwinBundle
+    swift
+  ];
+
+  env.SUBMINER_YOMITAN_ALLOW_MISSING_GIT = "1";
+
+  desktopItems = [
+    (makeDesktopItem {
+      name = "SubMiner";
+      desktopName = "SubMiner";
+      comment = "Integrates Yomitan with MPV - featuring one click Anki mining, realtime subtitle annotations, and immersion tracking.";
+      icon = "subminer";
+      exec = "subminer app --background";
+      extraConfig = lib.optionalAttrs stdenv.hostPlatform.isDarwin {
+        X-macOS-Exec = "subminer-darwin";
+      };
+      terminal = false;
+      categories = [
+        "AudioVideo"
+        "Video"
+      ];
+      startupWMClass = "SubMiner";
+    })
+  ];
+
+  buildPhase = ''
+    runHook preBuild
+
+    cp -r ${finalAttrs.rootDeps}/node_modules ./node_modules
+    cp -r ${finalAttrs.statsDeps}/node_modules stats/node_modules
+    cp -r ${finalAttrs.texthookerDeps}/node_modules vendor/texthooker-ui/node_modules
+    cp -r ${finalAttrs.yomitanDeps}/node_modules vendor/subminer-yomitan/node_modules
+
+    chmod -R u+w node_modules
+    chmod -R u+w stats/node_modules
+    chmod -R u+w vendor/texthooker-ui/node_modules
+    chmod -R u+w vendor/subminer-yomitan/node_modules
+
+    patchShebangs node_modules
+    patchShebangs stats/node_modules
+    patchShebangs vendor/texthooker-ui/node_modules
+    patchShebangs vendor/subminer-yomitan/node_modules
+
+    # The mpv plugin must spawn the wrapper, not the raw Electron binary, so the app path is present.
+    substituteInPlace src/main.ts \
+      --replace-fail '      process.execPath,' \
+                     "      '$out/libexec/subminer-app'," \
+      --replace-fail 'binaryPath: config.mpv.subminerBinaryPath' \
+                     "binaryPath: '$out/libexec/subminer-app'" \
+      --replace-fail 'appExePath: process.execPath' \
+                     "appExePath: '$out/libexec/subminer-app'"
+    substituteInPlace src/main-entry.ts \
+      --replace-fail '      process.execPath,' \
+                     "      '$out/libexec/subminer-app',"
+    substituteInPlace src/main-entry-launch-config.ts \
+      --replace-fail 'binaryPath: config.mpv.subminerBinaryPath' \
+                     "binaryPath: '$out/libexec/subminer-app'"
+
+    # prepare-build-assets.mjs needs it for swiftc output.
+    mkdir -p dist/scripts
+
+    bun run --cwd vendor/texthooker-ui build
+    bun run build
+
+    substituteInPlace dist/launcher/subminer \
+      --replace-fail "$PWD/launcher" "$out/share/subminer/dist/launcher" \
+      --replace-fail "$PWD/src/main/runtime" "$out/share/subminer/dist/main/runtime"
+
+    runHook postBuild
+  '';
+
+  installPhase = ''
+    runHook preInstall
+
+    mkdir -p $out/share/subminer/stats
+    cp -r dist          $out/share/subminer/
+    cp -r build         $out/share/subminer/
+    cp -r stats/dist    $out/share/subminer/stats/dist
+    cp -r vendor        $out/share/subminer/
+    cp -r assets        $out/share/subminer/
+    cp -r plugin        $out/share/subminer/
+    cp -r node_modules  $out/share/subminer/
+    cp package.json     $out/share/subminer/
+
+    # Remove testcase and compiletime deps to reduce size
+    find $out/share/subminer/dist -type f \( -name '*.map' -o -name '*.test.*' -o -name '*.type-test.*' \) -delete
+    find $out/share/subminer/dist -type d -name __tests__ -prune -exec rm -rf {} +
+
+    rm -rf $out/share/subminer/vendor/subminer-yomitan
+    rm -rf $out/share/subminer/vendor/texthooker-ui/{src,node_modules,.svelte-kit,.vscode,public}
+    rm -f $out/share/subminer/vendor/texthooker-ui/{README.md,package.json,package-lock.json}
+    rm -f $out/share/subminer/vendor/texthooker-ui/tsconfig*.json
+
+    mkdir -p $out/share/subminer/scripts
+    if [ -f dist/scripts/get-mpv-window-macos ]; then
+      cp dist/scripts/get-mpv-window-macos $out/share/subminer/scripts/
+    elif [ -f dist/scripts/get-mpv-window-macos.swift ]; then
+      cp dist/scripts/get-mpv-window-macos.swift $out/share/subminer/scripts/
+    fi
+
+    makeWrapper ${lib.getExe electron} $out/libexec/subminer-app \
+      --add-flags "$out/share/subminer" \
+      --set SUBMINER_BINARY_PATH "$out/libexec/subminer-app" \
+      --set SUBMINER_MPV_PATH "${lib.getExe mpv}" \
+      --prefix PATH : ${
+        lib.makeBinPath [
+          mpv
+          ffmpeg
+          bun
+        ]
+      }
+
+    makeWrapper ${lib.getExe bun} $out/bin/subminer \
+      --add-flags "$out/share/subminer/dist/launcher/subminer" \
+      --set SUBMINER_BINARY_PATH "$out/libexec/subminer-app" \
+      --set SUBMINER_MPV_PATH "${lib.getExe mpv}" \
+      --prefix PATH : ${
+        lib.makeBinPath [
+          mpv
+          ffmpeg
+        ]
+      }
+
+    ${lib.optionalString stdenv.hostPlatform.isDarwin ''
+      makeWrapper $out/bin/subminer $out/bin/subminer-darwin \
+        --add-flags "app --background"
+    ''}
+
+    install -Dm644 assets/SubMiner-square.png \
+      $out/share/icons/hicolor/1024x1024/apps/subminer.png
+
+    runHook postInstall
+  '';
+
+  meta = {
+    description = "All-in-one sentence mining overlay with AnkiConnect and dictionary integration for mpv";
+    homepage = "https://github.com/ksyasuda/SubMiner";
+    changelog = "https://github.com/ksyasuda/SubMiner/releases/tag/v${finalAttrs.version}";
+    license = lib.licenses.gpl3Plus;
+    mainProgram = "subminer";
+    maintainers = [ lib.maintainers.mslxl ];
+    platforms = [
+      "x86_64-linux"
+      "aarch64-darwin"
+    ];
+  };
+})
diff --git a/pkgs/by-name/su/subminer/use-packaged-launcher.patch b/pkgs/by-name/su/subminer/use-packaged-launcher.patch
new file mode 100644
index 000000000000..88d2f2356e11
--- /dev/null
+++ b/pkgs/by-name/su/subminer/use-packaged-launcher.patch
@@ -0,0 +1,207 @@
+diff --git a/src/main/runtime/command-line-launcher.ts b/src/main/runtime/command-line-launcher.ts
+index 6dd770f..e29b49c 100644
+--- a/src/main/runtime/command-line-launcher.ts
++++ b/src/main/runtime/command-line-launcher.ts
+@@ -1,26 +1,19 @@
+ import fs from 'node:fs';
+-import os from 'node:os';
+ import path from 'node:path';
+ import {
+-  accessSyncOf,
+   envOf,
+   existsSyncOf,
+   failureMessage,
+   findCommand,
+   getRunCommand,
+-  normalizePathForCompare,
+-  pathEntriesContain,
+   pathModuleFor,
+   platformOf,
+-  splitPath,
+   type CommonOptions,
+   type WindowsPathOptions,
+ } from './command-line-launcher-deps';
+ import {
+   appendWindowsUserPathDir,
+   defaultBunRepairPath,
+-  shimMatchesCurrentInstall,
+-  windowsLauncherPaths,
+   windowsShimContent,
+ } from './command-line-launcher-windows';
+ 
+@@ -72,7 +65,6 @@ const BUN_OFFICIAL_WINDOWS_COMMAND = [
+ ];
+ const INSTALL_TIMEOUT_MS = 10 * 60 * 1000;
+ const COMMAND_TIMEOUT_MS = 15 * 1000;
+-const MACOS_HOMEBREW_PATH_DIRS = ['/opt/homebrew/bin'];
+ 
+ function installMethodForCommand(command: string[] | null): BunSnapshot['installMethod'] {
+   if (!command) return null;
+@@ -163,109 +155,25 @@ function resolveLauncherResourcePath(options: CommonOptions): string {
+   return platformPath.join(options.cwd ?? process.cwd(), 'dist', 'launcher', 'subminer');
+ }
+ 
+-function isWritableDir(candidate: string, options: CommonOptions): boolean {
+-  try {
+-    if (!existsSyncOf(options)(candidate)) return false;
+-    accessSyncOf(options)(candidate, fs.constants.W_OK);
+-    return true;
+-  } catch {
+-    return false;
+-  }
+-}
+-
+-function collectPathDirs(options: CommonOptions): string[] {
+-  const platform = platformOf(options);
+-  const dirs: string[] = [];
+-  const add = (dir: string) => {
+-    if (!pathEntriesContain(dirs, dir, platform)) dirs.push(dir);
+-  };
+-  splitPath(envOf(options).PATH, platform).forEach(add);
+-  return dirs;
+-}
+-
+ export async function resolveLauncherInstallTarget(
+-  options: CommonOptions & WindowsPathOptions = {},
++  _options: CommonOptions & WindowsPathOptions = {},
+ ): Promise<LauncherSnapshot> {
+-  const platform = platformOf(options);
+-  if (platform === 'win32') {
+-    const { binDir, installPath } = windowsLauncherPaths(options);
+-    return {
+-      status: existsSyncOf(options)(installPath) ? 'ready' : 'not_installed',
+-      commandPath: existsSyncOf(options)(installPath) ? installPath : null,
+-      installPath,
+-      pathDir: binDir,
+-      shadowedBy: null,
+-      message: null,
+-    };
+-  }
+-
+-  const homeDir = options.homeDir ?? os.homedir();
+-  const pathDirs = collectPathDirs(options);
+-  const preferred =
+-    platform === 'darwin'
+-      ? [
+-          '/opt/homebrew/bin',
+-          '/usr/local/bin',
+-          path.posix.join(homeDir, '.local', 'bin'),
+-          path.posix.join(homeDir, 'bin'),
+-        ]
+-      : [
+-          path.posix.join(homeDir, '.local', 'bin'),
+-          path.posix.join(homeDir, 'bin'),
+-          '/usr/local/bin',
+-        ];
+-  const manualPreferred =
+-    platform === 'darwin'
+-      ? [
+-          path.posix.join(homeDir, '.local', 'bin'),
+-          path.posix.join(homeDir, 'bin'),
+-          '/usr/local/bin',
+-        ]
+-      : preferred;
+-  const installCandidates = [...manualPreferred, ...pathDirs].filter(
+-    (dir, index, all) =>
+-      all.findIndex(
+-        (other) =>
+-          normalizePathForCompare(other, platform) === normalizePathForCompare(dir, platform),
+-      ) === index,
+-  );
+-  const installedPreferred = pathDirs.find((dir) => {
+-    if (!pathEntriesContain(preferred, dir, platform)) return false;
+-    return existsSyncOf(options)(path.posix.join(dir, 'subminer'));
+-  });
+-  if (installedPreferred) {
+-    const installPath = path.posix.join(installedPreferred, 'subminer');
+-    return {
+-      status: 'ready',
+-      commandPath: installPath,
+-      installPath,
+-      pathDir: installedPreferred,
+-      shadowedBy: null,
+-      message: null,
+-    };
+-  }
+-  const selected = installCandidates.find(
+-    (dir) =>
+-      (platform !== 'darwin' || !pathEntriesContain(MACOS_HOMEBREW_PATH_DIRS, dir, platform)) &&
+-      pathEntriesContain(pathDirs, dir, platform) &&
+-      isWritableDir(dir, options),
+-  );
+-  if (!selected) {
++  const installPath = '@subminerLauncherPath@';
++  if (!fs.existsSync(installPath)) {
+     return {
+-      status: 'not_installable',
++      status: 'failed',
+       commandPath: null,
+-      installPath: null,
+-      pathDir: null,
++      installPath,
++      pathDir: path.dirname(installPath),
+       shadowedBy: null,
+-      message: 'No writable directory was found on your command-line PATH.',
++      message: `Packaged launcher is missing: ${installPath}`,
+     };
+   }
+-  const installPath = path.posix.join(selected, 'subminer');
+   return {
+-    status: existsSyncOf(options)(installPath) ? 'ready' : 'not_installed',
+-    commandPath: existsSyncOf(options)(installPath) ? installPath : null,
++    status: 'ready',
++    commandPath: installPath,
+     installPath,
+-    pathDir: selected,
++    pathDir: path.dirname(installPath),
+     shadowedBy: null,
+     message: null,
+   };
+@@ -274,45 +182,9 @@ export async function resolveLauncherInstallTarget(
+ export async function detectLauncher(
+   options: CommonOptions & WindowsPathOptions & { bunSnapshot?: BunSnapshot } = {},
+ ): Promise<LauncherSnapshot> {
+-  const platform = platformOf(options);
+   const target = await resolveLauncherInstallTarget(options);
+-  if (target.status === 'not_installable') return target;
+-  const expectedPath = target.installPath;
+-  if (!expectedPath) return target;
+-  const platformPath = pathModuleFor(platform);
+-  const launcherResourcePath = resolveLauncherResourcePath(options);
+-  const appExePath = options.appExePath ?? process.execPath;
+-
+-  if (platform === 'win32' && existsSyncOf(options)(expectedPath)) {
+-    const content = String((options.readFileSync ?? fs.readFileSync)(expectedPath, 'utf8'));
+-    if (!shimMatchesCurrentInstall(content, appExePath, launcherResourcePath)) {
+-      return {
+-        ...target,
+-        status: 'not_installed',
+-        commandPath: null,
+-        message: 'Installed launcher points at a previous SubMiner install; reinstall to refresh.',
+-      };
+-    }
+-  }
+-
+-  const commandPath = findCommand('subminer', options);
+-  const expectedNormalized = normalizePathForCompare(expectedPath, platform, platformPath);
+-  if (
+-    commandPath &&
+-    normalizePathForCompare(commandPath, platform, platformPath) !== expectedNormalized
+-  ) {
+-    return { ...target, status: 'shadowed', commandPath: expectedPath, shadowedBy: commandPath };
+-  }
+-  if (!existsSyncOf(options)(expectedPath))
+-    return { ...target, status: 'not_installed', commandPath: null };
+-  if (!commandPath) {
+-    return {
+-      ...target,
+-      status: 'not_on_path',
+-      commandPath: expectedPath,
+-      message: 'Launcher exists but its directory is not on PATH.',
+-    };
+-  }
++  if (target.status !== 'ready' || !target.commandPath) return target;
++  const commandPath = target.commandPath;
+ 
+   const bunSnapshot = options.bunSnapshot ?? (await detectBun(options));
+   if (bunSnapshot.status !== 'ready') {
