From: "hpenney2" <24281994+hpenney2@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 2/2] slimetora: init at 1.5.3
Date: Wed, 25 Nov 2026 21:04:44 +0000
Message-ID: <593281.patch.5c23b0a2fd35@nixpkgs.nixlore.dev>
In-Reply-To: <593281@nixpkgs.nixlore.dev>
References: <593281@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/593281/commits/5c23b0a2fd351d57525c01fe8fb3d4580f61134c
X-GitHub-Login: hpenney2
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 .../sl/slimetora/change-data-dir.patch        |  45 ++++++++
 pkgs/by-name/sl/slimetora/package.nix         | 107 ++++++++++++++++++
 pkgs/by-name/sl/slimetora/server-addr.patch   |  13 +++
 3 files changed, 165 insertions(+)
 create mode 100644 pkgs/by-name/sl/slimetora/change-data-dir.patch
 create mode 100644 pkgs/by-name/sl/slimetora/package.nix
 create mode 100644 pkgs/by-name/sl/slimetora/server-addr.patch

diff --git a/pkgs/by-name/sl/slimetora/change-data-dir.patch b/pkgs/by-name/sl/slimetora/change-data-dir.patch
new file mode 100644
index 000000000000..0fb9e9f89359
--- /dev/null
+++ b/pkgs/by-name/sl/slimetora/change-data-dir.patch
@@ -0,0 +1,45 @@
+diff --git a/src/main.ts b/src/main.ts
+index 67644b0..50053bb 100644
+--- a/src/main.ts
++++ b/src/main.ts
+@@ -12,15 +12,18 @@ import fs, { PathLike } from "fs";
+ import { FPSMode, HaritoraX, MagStatus, SensorAutoCorrection, SensorMode, TrackerModel } from "haritorax-interpreter";
+ import path, { dirname } from "path";
+ import { fileURLToPath, format } from "url";
++import os from "os";
+ const Binding = autoDetect();
+ const __filename = fileURLToPath(import.meta.url);
+ const __dirname = dirname(__filename);
+ 
+ const mainPath = app.isPackaged ? path.dirname(app.getPath("exe")) : __dirname;
+-const configPath = app.isPackaged
+-    ? path.resolve(mainPath, "config.json")
+-    : path.resolve(path.join(mainPath, ".."), "config.json");
+-const dataDebugPath = path.resolve(mainPath, "debug.txt");
++const dataPath = process.env.XDG_DATA_HOME && path.isAbsolute(process.env.XDG_DATA_HOME)
++    ? process.env.XDG_DATA_HOME
++    : path.join(os.homedir(), ".local", "share", "slimetora");
++
++const configPath = path.resolve(dataPath, "config.json")
++const dataDebugPath = path.resolve(dataPath, "debug.txt");
+ const isMac = process.platform === "darwin";
+ // don't mess with this or languages will fail to load cause of how the project is structured, lol
+ // i hate how this is done.
+@@ -808,7 +811,7 @@ ipcMain.on("open-support-page", async () => {
+ });
+ 
+ ipcMain.on("open-logs-folder", async () => {
+-    const logDir = path.resolve(mainPath, "logs");
++    const logDir = path.resolve(dataPath, "logs");
+     try {
+         await fs.promises.access(logDir);
+         await shell.openPath(logDir);
+@@ -1920,7 +1923,7 @@ async function logMessage(level: string, msg: string, where: string, err?: Error
+ 
+     if (!canLogToFile) return;
+ 
+-    const logDir = path.resolve(mainPath, "logs");
++    const logDir = path.resolve(dataPath, "logs");
+     await initializeLogDirectory(logDir);
+ 
+     const logPath = path.join(logDir, `log-${formatDateForFile(date)}.txt`);
diff --git a/pkgs/by-name/sl/slimetora/package.nix b/pkgs/by-name/sl/slimetora/package.nix
new file mode 100644
index 000000000000..097640f22eb4
--- /dev/null
+++ b/pkgs/by-name/sl/slimetora/package.nix
@@ -0,0 +1,107 @@
+{
+  lib,
+  buildNpmPackage,
+  fetchFromGitHub,
+
+  nodejs_22,
+  udev,
+
+  electron,
+  makeWrapper,
+  makeDesktopItem,
+  copyDesktopItems,
+
+  nix-update-script,
+}:
+buildNpmPackage (finalAttrs: {
+  pname = "slimetora";
+  version = "1.5.3";
+
+  __structuredAttrs = true;
+
+  src = fetchFromGitHub {
+    owner = "OCSYT";
+    repo = "SlimeTora";
+    tag = "v${finalAttrs.version}";
+    hash = "sha256-x95UvFIDFDT9cMhIRSONnIBktEpzIZazCDENs9ESG00=";
+  };
+
+  npmDepsHash = "sha256-Ob2LvAbp0lxmLC9HSRPvwi1TSgJUGmrvXlMFU0pXCLM=";
+  nodejs = nodejs_22;
+
+  nativeBuildInputs = [
+    makeWrapper
+    copyDesktopItems
+  ];
+
+  buildInputs = [
+    udev
+  ];
+
+  patches = [
+    # write config and logs to XDG_DATA_HOME
+    ./change-data-dir.patch
+
+    # the default server address doesn't work on Linux
+    ./server-addr.patch
+  ];
+
+  env = {
+    ELECTRON_SKIP_BINARY_DOWNLOAD = "1";
+  };
+
+  npmBuildScript = "preload";
+
+  postPatch = ''
+    substituteInPlace package.json \
+      --replace-fail "npx " "npx --offline "
+  '';
+
+  desktopItems = [
+    (makeDesktopItem {
+      name = "slimetora";
+      desktopName = "SlimeTora";
+      exec = "slimetora %U";
+      icon = "slimetora";
+      categories = [ "Utility" ];
+      keywords = [
+        "HaritoraX"
+        "SlimeVR"
+        "FBT"
+      ];
+      comment = finalAttrs.meta.description;
+      startupWMClass = "slimetora";
+    })
+  ];
+
+  postInstall = ''
+    install -Dm444 $src/docs/icon.png $out/share/icons/hicolor/512x512/apps/slimetora.png
+
+    makeWrapper ${electron}/bin/electron $out/bin/slimetora \
+      --run "mkdir -p '$${XDG_DATA_HOME-$HOME/.local/share}/slimetora'" \
+      --add-flags $out/lib/node_modules/slimetora \
+      --add-flags "\''${NIXOS_OZONE_WL:+\''${WAYLAND_DISPLAY:+--ozone-platform-hint=auto --enable-features=WaylandWindowDecorations}}"
+
+    copyDesktopItems
+  '';
+
+  makeCacheWritable = true;
+
+  passthru.updateScript = nix-update-script { };
+
+  meta = {
+    description = "Connect the HaritoraX trackers to the SlimeVR server";
+    longDescription = ''
+      A program that connects the HaritoraX trackers to the [SlimeVR server](https://docs.slimevr.dev/server/index.html),
+      supporting the `HaritoraX 2`, `HaritoraX Wireless` and `HaritoraX Wired` (1.1b/1.1/1.0).
+      Supports `Bluetooth` (low energy), `Bluetooth` (classic) (w/ `COM`), and the `GX(6/2)` communication dongles (w/ `COM`).
+    '';
+    homepage = "https://github.com/OCSYT/SlimeTora";
+    license = lib.licenses.mit;
+    maintainers = with lib.maintainers; [
+      hpenney2
+    ];
+    platforms = lib.platforms.linux;
+    mainProgram = "slimetora";
+  };
+})
diff --git a/pkgs/by-name/sl/slimetora/server-addr.patch b/pkgs/by-name/sl/slimetora/server-addr.patch
new file mode 100644
index 000000000000..816dcd5b611a
--- /dev/null
+++ b/pkgs/by-name/sl/slimetora/server-addr.patch
@@ -0,0 +1,13 @@
+diff --git a/src/main.ts b/src/main.ts
+index 67644b0..c0c74fb 100644
+--- a/src/main.ts
++++ b/src/main.ts
+@@ -48,7 +48,7 @@ let firstLaunch = false;
+ let isClosing = false;
+ let hasInitializedLogDir = false;
+ let foundSlimeVR = false;
+-let serverAddress = "255.255.255.255";
++let serverAddress = "127.0.0.1";
+ let serverPort = 6969;
+ 
+ let canLogToFile = true;
