From: "liamthexpl0rer" <119797945+liamthexpl0rer@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] knockoutcitylauncher: init at 2.4.6
Date: Sun, 09 Aug 2026 14:53:21 +0000
Message-ID: <550811.patch.7817c77a65fd@nixpkgs.nixlore.dev>
In-Reply-To: <550811@nixpkgs.nixlore.dev>
References: <550811@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/550811/commits/7817c77a65fd972f1d7c0b7c8fe05c888f81090d
X-GitHub-Login: liamthexpl0rer
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Assisted-by: Claude Opus 5 <noreply@anthropic.com>
---
 .../kn/knockoutcitylauncher/package.nix       | 106 +++++++++++++++
 .../updatecheck-and-devconsole.patch          | 121 ++++++++++++++++++
 2 files changed, 227 insertions(+)
 create mode 100644 pkgs/by-name/kn/knockoutcitylauncher/package.nix
 create mode 100644 pkgs/by-name/kn/knockoutcitylauncher/updatecheck-and-devconsole.patch

diff --git a/pkgs/by-name/kn/knockoutcitylauncher/package.nix b/pkgs/by-name/kn/knockoutcitylauncher/package.nix
new file mode 100644
index 000000000000..c327634e2819
--- /dev/null
+++ b/pkgs/by-name/kn/knockoutcitylauncher/package.nix
@@ -0,0 +1,106 @@
+{
+  lib,
+  stdenvNoCC,
+  fetchFromGitHub,
+  buildNpmPackage,
+  copyDesktopItems,
+  makeDesktopItem,
+  makeWrapper,
+  electron_43,
+}:
+let
+  electron = electron_43;
+  stdenv = stdenvNoCC;
+in
+buildNpmPackage (finalAttrs: {
+  pname = "knockoutcitylauncher";
+  version = "2.4.6";
+
+  src = fetchFromGitHub {
+    owner = "kocxyz";
+    repo = "Launcher";
+    tag = "v${finalAttrs.version}";
+    hash = "sha256-INwJ6j1KNm9ABETN0bwUijFS4stM2LQdjDMSMprwQTQ=";
+  };
+
+  nativeBuildInputs = [
+    makeWrapper
+    copyDesktopItems
+  ];
+
+  npmDepsHash = "sha256-nM0Oyifz+JKjnyd2Vpq2q7yF7OrTpBSi4alMlLWTrcI=";
+  forceGitDeps = true;
+  makeCacheWritable = true;
+  __structuredAttrs = true;
+
+  env.ELECTRON_SKIP_BINARY_DOWNLOAD = "1";
+
+  patches = [
+    ./updatecheck-and-devconsole.patch
+  ];
+
+  buildPhase = ''
+    runHook preBuild
+
+    npm exec electron-vite -- build
+
+    # create the electron archive to be used by electron-packager
+    cp -r ${electron.dist} electron-dist
+    chmod -R u+w electron-dist
+
+    npm exec electron-builder -- \
+      --dir \
+      --linux \
+      -c.electronDist=electron-dist \
+      -c.electronVersion=${electron.version} \
+      -p never
+
+    rm -r electron-dist
+
+    runHook postBuild
+  '';
+
+  installPhase = ''
+    runHook preInstall
+
+    install -Dm444 "resources/icon.png" "$out/share/icons/hicolor/scalable/apps/knockoutcitylauncher.png"
+
+    mkdir -p "$out/share/knockoutcitylauncher"
+    rm -f "$out/share/knockoutcitylauncher/resources/default_app.asar"
+
+    mkdir -p "$out/share/knockoutcitylauncher"
+    cp -r dist/*-unpacked/resources{,.pak} "$out/share/knockoutcitylauncher"
+
+    makeWrapper ${lib.getExe electron} "$out/bin/knockoutcitylauncher" \
+      --add-flag $out/share/knockoutcitylauncher/resources/app.asar \
+      --add-flags "\''${NIXOS_OZONE_WL:+\''${WAYLAND_DISPLAY:+--ozone-platform-hint=auto --enable-features=WaylandWindowDecorations --enable-wayland-ime=true}}" \
+      --inherit-argv0
+
+    runHook postInstall
+  '';
+
+  desktopItems = [
+    (makeDesktopItem {
+      name = "Knockout City Launcher";
+      exec = finalAttrs.meta.mainProgram;
+      icon = finalAttrs.meta.mainProgram;
+      desktopName = "Knockout City Launcher";
+      genericName = "Game Launcher";
+      categories = [
+        "Network"
+        "Game"
+      ];
+      startupWMClass = "knockoutcitylauncher";
+    })
+  ];
+
+  meta = {
+    description = "Unofficial Knockout City Launcher";
+    homepage = "https://kocity.xyz/";
+    downloadPage = "https://github.com/kocxyz/Launcher/releases";
+    license = lib.licenses.unfree;
+    maintainers = [ lib.maintainers.liamthexpl0rer ];
+    platforms = lib.platforms.linux;
+    mainProgram = "knockoutcitylauncher";
+  };
+})
diff --git a/pkgs/by-name/kn/knockoutcitylauncher/updatecheck-and-devconsole.patch b/pkgs/by-name/kn/knockoutcitylauncher/updatecheck-and-devconsole.patch
new file mode 100644
index 000000000000..65ea863e0f2e
--- /dev/null
+++ b/pkgs/by-name/kn/knockoutcitylauncher/updatecheck-and-devconsole.patch
@@ -0,0 +1,121 @@
+diff --git a/src/main/index.ts b/src/main/index.ts
+index a727e2d..e9c0753 100644
+--- a/src/main/index.ts
++++ b/src/main/index.ts
+@@ -134,11 +134,6 @@ function createWindow(): void {
+     return { action: 'deny' }
+   })
+ 
+-  if (!app.isPackaged)
+-    win.webContents.openDevTools({
+-      mode: 'detach'
+-    })
+-
+   async function updateServerList(): Promise<void> {
+     try {
+       serverList = [
+@@ -813,103 +808,7 @@ if (gotTheLock) {
+       }
+       app.quit()
+     }
+-
+-    axios
+-      .get('https://cdn.ipmake.dev/kocity/version', {
+-        timeout: 5000
+-      })
+-      .then(async (res) => {
+-        console.log('Checking for update')
+-        // get the version of the app from electron
+-        const version = app.getVersion().trim()
+-        console.log(`${version} => ${res.data}`)
+-
+-        if (res.data === undefined || res.data === null || String(res.data).trim().length >= 10) {
+-          console.log('No update available')
+-          createWindow()
+-          return
+-        }
+-
+-        if (`${res.data}`.trim() == `${version}`.trim()) {
+-          createWindow()
+-        } else {
+-          if (!(os.platform() === 'win32')) {
+-            dialog.showErrorBox(
+-              'Update Available',
+-              'There is an update available but auto updating is currently only supported on Windows. Please download the latest version from https://kocity.xyz'
+-            )
+-            createWindow()
+-            return
+-          }
+-          const { response } = await dialog.showMessageBox({
+-            type: 'info',
+-            title: 'Update Available',
+-            message: `An update is available for the Knockout City Launcher! Would you like to download it?`,
+-            buttons: ['Yes', 'No']
+-          })
+-          if (response === 0) {
+-            // open a small update window
+-            const updateWindow = new BrowserWindow({
+-              width: 500,
+-              height: 250,
+-              frame: false,
+-              transparent: true,
+-              alwaysOnTop: true,
+-              skipTaskbar: true,
+-              titleBarStyle: 'hidden',
+-              movable: false,
+-              resizable: false,
+-              icon: './www/logo.png',
+-              webPreferences: {
+-                nodeIntegration: true
+-              }
+-            })
+-            console.log('Update window opened!')
+-
+-            if (is.dev && process.env['ELECTRON_RENDERER_URL']) {
+-              updateWindow.loadFile(
+-                path.join(process.env['ELECTRON_RENDERER_URL'], '../../resources/update.html')
+-              )
+-            } else {
+-              updateWindow.loadFile(path.join(__dirname, '../../resources/update.html'))
+-            }
+-
+-            // download the exe file using axios
+-            console.log('Downloading update...')
+-            axios
+-              .get(
+-                `https://github.com/kocxyz/Launcher/releases/download/v${String(res.data).trim()}/Knockoutcitylauncher-Setup.exe`,
+-                {
+-                  responseType: 'arraybuffer'
+-                }
+-              )
+-              .then(async (res) => {
+-                console.log('Update complete!')
+-
+-                // write it to the download folder
+-                fs.writeFileSync(`${os.tmpdir()}/kocity-update.exe`, res.data)
+-
+-                // open the file
+-                spawn(`${os.tmpdir()}/kocity-update.exe`, { detached: true, stdio: 'ignore' })
+-
+-                setTimeout(() => {
+-                  app.quit()
+-                  process.exit(0)
+-                }, 1000)
+-              })
+-          } else {
+-            createWindow()
+-          }
+-        }
+-      })
+-      .catch((err) => {
+-        console.error('Error checking for update:', err)
+-        dialog.showErrorBox(
+-          'Update Check Failed',
+-          'Failed to check for updates. Please try again later.'
+-        )
+-        createWindow()
+-      })
++    createWindow()
+   })
+ } else {
+   app.quit()
