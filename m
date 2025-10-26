From: "rszyma" <rszyma.dev@gmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 2/2] pomatez: init at 1.9.0
Date: Sun, 26 Oct 2025 14:29:52 +0000
Message-ID: <455880.patch.5ce85efeb2c4@nixpkgs.nixlore.dev>
In-Reply-To: <455880@nixpkgs.nixlore.dev>
References: <455880@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/455880/commits/5ce85efeb2c436591b84c3c064d24c8c66f008a1
X-GitHub-Login: rszyma
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 .../po/pomatez/0001-disable-auto-update.patch |  75 +++++++++++
 ...002-insecure-enable-node-integration.patch |  12 ++
 pkgs/by-name/po/pomatez/package.nix           | 120 ++++++++++++++++++
 3 files changed, 207 insertions(+)
 create mode 100644 pkgs/by-name/po/pomatez/0001-disable-auto-update.patch
 create mode 100644 pkgs/by-name/po/pomatez/0002-insecure-enable-node-integration.patch
 create mode 100644 pkgs/by-name/po/pomatez/package.nix

diff --git a/pkgs/by-name/po/pomatez/0001-disable-auto-update.patch b/pkgs/by-name/po/pomatez/0001-disable-auto-update.patch
new file mode 100644
index 000000000000..3376f22fbb9c
--- /dev/null
+++ b/pkgs/by-name/po/pomatez/0001-disable-auto-update.patch
@@ -0,0 +1,75 @@
+diff --git c/app/electron/src/main.ts i/app/electron/src/main.ts
+index ed9ca0e..5c1fd4c 100644
+--- c/app/electron/src/main.ts
++++ i/app/electron/src/main.ts
+@@ -328,37 +328,39 @@ if (!onlySingleInstance) {
+       },
+     ]);
+ 
+-    const autoUpdater = activateAutoUpdate({
+-      onUpdateAvailable: (info) => {
+-        notify({
+-          title: "NEW UPDATE IS AVAILABLE",
+-          message: `App version ${info.version} ready to be downloaded.`,
+-          actions: ["View Release Notes"],
+-          callback: (err, response) => {
+-            if (!err) {
+-              if (response === "view release notes") {
+-                shell.openExternal(RELEASE_NOTES_LINK);
+-              }
+-            }
+-          },
+-        });
+-      },
+-      onUpdateDownloaded: (info) => {
+-        notify({
+-          title: "READY TO BE INSTALLED",
+-          message: "Update has been successfully downloaded.",
+-          // Temporarily commented out due to an issue with snoretoast https://github.com/mikaelbr/node-notifier/issues/332
+-          actions: ["Quit and Install" /*, "Install it Later"*/],
+-          callback: (err, response) => {
+-            if (!err) {
+-              //if (response === "quit and install") {
+-              autoUpdater.quitAndInstall();
+-              //}
+-            }
+-          },
+-        });
+-      },
+-    });
++    console.info("auto-update disabled by Nix");
++
++    // const autoUpdater = activateAutoUpdate({
++    //   onUpdateAvailable: (info) => {
++    //     notify({
++    //       title: "NEW UPDATE IS AVAILABLE",
++    //       message: `App version ${info.version} ready to be downloaded.`,
++    //       actions: ["View Release Notes"],
++    //       callback: (err, response) => {
++    //         if (!err) {
++    //           if (response === "view release notes") {
++    //             shell.openExternal(RELEASE_NOTES_LINK);
++    //           }
++    //         }
++    //       },
++    //     });
++    //   },
++    //   onUpdateDownloaded: (info) => {
++    //     notify({
++    //       title: "READY TO BE INSTALLED",
++    //       message: "Update has been successfully downloaded.",
++    //       // Temporarily commented out due to an issue with snoretoast https://github.com/mikaelbr/node-notifier/issues/332
++    //       actions: ["Quit and Install" /*, "Install it Later"*/],
++    //       callback: (err, response) => {
++    //         if (!err) {
++    //           //if (response === "quit and install") {
++    //           autoUpdater.quitAndInstall();
++    //           //}
++    //         }
++    //       },
++    //     });
++    //   },
++    // });
+   });
+ }
+ 
diff --git a/pkgs/by-name/po/pomatez/0002-insecure-enable-node-integration.patch b/pkgs/by-name/po/pomatez/0002-insecure-enable-node-integration.patch
new file mode 100644
index 000000000000..0f80af76092c
--- /dev/null
+++ b/pkgs/by-name/po/pomatez/0002-insecure-enable-node-integration.patch
@@ -0,0 +1,12 @@
+diff --git c/app/electron/src/main.ts i/app/electron/src/main.ts
+index ed9ca0e..f3fe08b 100644
+--- c/app/electron/src/main.ts
++++ i/app/electron/src/main.ts
+@@ -97,6 +97,7 @@ function createMainWindow() {
+     backgroundColor: store.safeGet("isDarkMode") ? "#141e25" : "#fff",
+     webPreferences: {
+       contextIsolation: true,
++      nodeIntegration: true,
+       backgroundThrottling: false,
+       preload: path.join(__dirname, "preload.js"),
+     },
diff --git a/pkgs/by-name/po/pomatez/package.nix b/pkgs/by-name/po/pomatez/package.nix
new file mode 100644
index 000000000000..7d8ba9d94525
--- /dev/null
+++ b/pkgs/by-name/po/pomatez/package.nix
@@ -0,0 +1,120 @@
+{
+  stdenv,
+  lib,
+  fetchFromGitHub,
+  fetchYarnDeps,
+  nodejs,
+  electron,
+  yarnConfigHook,
+  yarnBuildHook,
+  makeWrapper,
+  imagemagick,
+  applyPatches,
+  makeDesktopItem,
+  copyDesktopItems,
+}:
+
+stdenv.mkDerivation (finalAttrs: {
+  pname = "pomatez";
+  version = "1.9.0";
+
+  src = applyPatches {
+    src = fetchFromGitHub {
+      owner = "zidoro";
+      repo = "pomatez";
+      tag = "v${finalAttrs.version}";
+      hash = "sha256-IHzdd9iamK14MFEEbJch3YTWE0nFGQWoinu/d0Tr6ls=";
+    };
+    patches = [
+      # Checking for updates is broken somehow due to a missing file (an issue with packaging),
+      # but the related code also provides a self-update feature, which we want to disable anyway.
+      ./0001-disable-auto-update.patch
+      # XXX: This enables nodeIntegration which is insecure, as it disables sandboxing.
+      # Pomatez upstream pins archaic electron version v18, where node integration is still allowed by default.
+      # Without this patch, latest electron (which we use) fails loading @pomatez/shareables node module, completely breaking rendering.
+      ./0002-insecure-enable-node-integration.patch
+    ];
+  };
+
+  yarnOfflineCache = fetchYarnDeps {
+    yarnLock = "${finalAttrs.src}/yarn.lock";
+    hash = "sha256-y3BAsd6ACcGLH+6X+MCEQMS9wNZJR6SBTFJmyUnoL0w=";
+  };
+
+  nativeBuildInputs = [
+    nodejs
+    makeWrapper
+    imagemagick
+    yarnConfigHook
+    yarnBuildHook
+    copyDesktopItems
+  ];
+
+  # FIXME: These scripts unnecessarily build 2 systems at once (x86_64 and aarch64).
+  yarnBuildScript = if stdenv.hostPlatform.isDarwin then "build:mac" else "build:linux";
+
+  yarnBuildFlags = [
+    "--" # Additional 2 "--" are needed so lerna passes the flags to electron-builder.
+    "--"
+    "--dir"
+    "-c.electronDist=${electron.dist}"
+    "-c.electronVersion=${electron.version}"
+  ];
+
+  env.ELECTRON_SKIP_BINARY_DOWNLOAD = "1";
+
+  installPhase =
+    let
+      electronBuilderOutputDirBySystem = {
+        "x86_64-linux" = "linux-unpacked";
+        "aarch64-linux" = "linux-arm64-unpacked";
+        "x86_64-darwin" = "mac";
+        "aarch64-darwin" = "mac-arm64";
+      };
+    in
+    ''
+      runHook preInstall
+
+      for size in 16 24 32 48 64 128 256; do
+        mkdir -p $out/share/icons/hicolor/"$size"x"$size"/apps
+        magick convert -background none -resize "$size"x"$size" snap/gui/icon.png $out/share/icons/hicolor/"$size"x"$size"/apps/pomatez.png
+      done
+
+      cd app/electron/dist/${electronBuilderOutputDirBySystem.${stdenv.hostPlatform.system}}
+      mkdir -p $out/share/pomatez
+      cp -r ./* $out/share/pomatez
+
+      makeWrapper '${electron}/bin/electron' "$out/bin/pomatez" \
+        --add-flags "$out/share/pomatez/resources/app.asar" \
+        --add-flags "\''${NIXOS_OZONE_WL:+\''${WAYLAND_DISPLAY:+--ozone-platform-hint=auto --enable-features=WaylandWindowDecorations --enable-wayland-ime=true}}" \
+        --set-default ELECTRON_FORCE_IS_PACKAGED 1 \
+        --set-default ELECTRON_IS_DEV 0 \
+
+      runHook postInstall
+    '';
+
+  desktopItems = [
+    (makeDesktopItem {
+      name = "pomatez";
+      exec = "pomatez";
+      icon = "pomatez";
+      desktopName = "Pomatez";
+      genericName = "Pomodoro timer";
+      comment = finalAttrs.meta.description;
+      categories = [
+        "Office"
+        "Utility"
+      ];
+    })
+  ];
+
+  meta = {
+    description = "Elegant multi-platform Pomodoro desktop app, built with Electron";
+    homepage = "https://zidoro.github.io/pomatez/";
+    changelog = "https://github.com/zidoro/pomatez/blob/v${finalAttrs.version}/CHANGELOG.md";
+    license = lib.licenses.mit;
+    mainProgram = "pomatez";
+    maintainers = with lib.maintainers; [ rszyma ];
+    inherit (electron.meta) platforms;
+  };
+})
