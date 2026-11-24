From: "Rafael Ieda" <git@ieda.me>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] knockoutcitylauncher: 2.4.6 -> 2.5.0
Date: Tue, 24 Nov 2026 16:03:31 +0000
Message-ID: <592632.patch.1cded5b08edb@nixpkgs.nixlore.dev>
In-Reply-To: <592632@nixpkgs.nixlore.dev>
References: <592632@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/592632/commits/1cded5b08edb50046ae46d7de153162d3e52f80c
X-GitHub-Login: iedame
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Assisted-by: Claude Code (claude-opus-5-5)
---
 .../disable-devtools.patch                    |  16 +++
 .../kn/knockoutcitylauncher/package.nix       |   8 +-
 .../updatecheck-and-devconsole.patch          | 121 ------------------
 3 files changed, 20 insertions(+), 125 deletions(-)
 create mode 100644 pkgs/by-name/kn/knockoutcitylauncher/disable-devtools.patch
 delete mode 100644 pkgs/by-name/kn/knockoutcitylauncher/updatecheck-and-devconsole.patch

diff --git a/pkgs/by-name/kn/knockoutcitylauncher/disable-devtools.patch b/pkgs/by-name/kn/knockoutcitylauncher/disable-devtools.patch
new file mode 100644
index 000000000000..cf837641c93b
--- /dev/null
+++ b/pkgs/by-name/kn/knockoutcitylauncher/disable-devtools.patch
@@ -0,0 +1,16 @@
+diff --git a/src/main/index.ts b/src/main/index.ts
+index 48e103d..c2619a1 100644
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
diff --git a/pkgs/by-name/kn/knockoutcitylauncher/package.nix b/pkgs/by-name/kn/knockoutcitylauncher/package.nix
index c327634e2819..c80bf2c33f5d 100644
--- a/pkgs/by-name/kn/knockoutcitylauncher/package.nix
+++ b/pkgs/by-name/kn/knockoutcitylauncher/package.nix
@@ -14,13 +14,13 @@ let
 in
 buildNpmPackage (finalAttrs: {
   pname = "knockoutcitylauncher";
-  version = "2.4.6";
+  version = "2.5.0";
 
   src = fetchFromGitHub {
     owner = "kocxyz";
     repo = "Launcher";
     tag = "v${finalAttrs.version}";
-    hash = "sha256-INwJ6j1KNm9ABETN0bwUijFS4stM2LQdjDMSMprwQTQ=";
+    hash = "sha256-2lOsdKh4e+7usTQkokzaqRZHiJZrYmLn1YTwl7Pl8tE=";
   };
 
   nativeBuildInputs = [
@@ -28,7 +28,7 @@ buildNpmPackage (finalAttrs: {
     copyDesktopItems
   ];
 
-  npmDepsHash = "sha256-nM0Oyifz+JKjnyd2Vpq2q7yF7OrTpBSi4alMlLWTrcI=";
+  npmDepsHash = "sha256-P3UY44n6OStphY6S2KSoXQ+6awEEvYW5TFq8+F7P71A=";
   forceGitDeps = true;
   makeCacheWritable = true;
   __structuredAttrs = true;
@@ -36,7 +36,7 @@ buildNpmPackage (finalAttrs: {
   env.ELECTRON_SKIP_BINARY_DOWNLOAD = "1";
 
   patches = [
-    ./updatecheck-and-devconsole.patch
+    ./disable-devtools.patch
   ];
 
   buildPhase = ''
diff --git a/pkgs/by-name/kn/knockoutcitylauncher/updatecheck-and-devconsole.patch b/pkgs/by-name/kn/knockoutcitylauncher/updatecheck-and-devconsole.patch
deleted file mode 100644
index 65ea863e0f2e..000000000000
--- a/pkgs/by-name/kn/knockoutcitylauncher/updatecheck-and-devconsole.patch
+++ /dev/null
@@ -1,121 +0,0 @@
-diff --git a/src/main/index.ts b/src/main/index.ts
-index a727e2d..e9c0753 100644
---- a/src/main/index.ts
-+++ b/src/main/index.ts
-@@ -134,11 +134,6 @@ function createWindow(): void {
-     return { action: 'deny' }
-   })
- 
--  if (!app.isPackaged)
--    win.webContents.openDevTools({
--      mode: 'detach'
--    })
--
-   async function updateServerList(): Promise<void> {
-     try {
-       serverList = [
-@@ -813,103 +808,7 @@ if (gotTheLock) {
-       }
-       app.quit()
-     }
--
--    axios
--      .get('https://cdn.ipmake.dev/kocity/version', {
--        timeout: 5000
--      })
--      .then(async (res) => {
--        console.log('Checking for update')
--        // get the version of the app from electron
--        const version = app.getVersion().trim()
--        console.log(`${version} => ${res.data}`)
--
--        if (res.data === undefined || res.data === null || String(res.data).trim().length >= 10) {
--          console.log('No update available')
--          createWindow()
--          return
--        }
--
--        if (`${res.data}`.trim() == `${version}`.trim()) {
--          createWindow()
--        } else {
--          if (!(os.platform() === 'win32')) {
--            dialog.showErrorBox(
--              'Update Available',
--              'There is an update available but auto updating is currently only supported on Windows. Please download the latest version from https://kocity.xyz'
--            )
--            createWindow()
--            return
--          }
--          const { response } = await dialog.showMessageBox({
--            type: 'info',
--            title: 'Update Available',
--            message: `An update is available for the Knockout City Launcher! Would you like to download it?`,
--            buttons: ['Yes', 'No']
--          })
--          if (response === 0) {
--            // open a small update window
--            const updateWindow = new BrowserWindow({
--              width: 500,
--              height: 250,
--              frame: false,
--              transparent: true,
--              alwaysOnTop: true,
--              skipTaskbar: true,
--              titleBarStyle: 'hidden',
--              movable: false,
--              resizable: false,
--              icon: './www/logo.png',
--              webPreferences: {
--                nodeIntegration: true
--              }
--            })
--            console.log('Update window opened!')
--
--            if (is.dev && process.env['ELECTRON_RENDERER_URL']) {
--              updateWindow.loadFile(
--                path.join(process.env['ELECTRON_RENDERER_URL'], '../../resources/update.html')
--              )
--            } else {
--              updateWindow.loadFile(path.join(__dirname, '../../resources/update.html'))
--            }
--
--            // download the exe file using axios
--            console.log('Downloading update...')
--            axios
--              .get(
--                `https://github.com/kocxyz/Launcher/releases/download/v${String(res.data).trim()}/Knockoutcitylauncher-Setup.exe`,
--                {
--                  responseType: 'arraybuffer'
--                }
--              )
--              .then(async (res) => {
--                console.log('Update complete!')
--
--                // write it to the download folder
--                fs.writeFileSync(`${os.tmpdir()}/kocity-update.exe`, res.data)
--
--                // open the file
--                spawn(`${os.tmpdir()}/kocity-update.exe`, { detached: true, stdio: 'ignore' })
--
--                setTimeout(() => {
--                  app.quit()
--                  process.exit(0)
--                }, 1000)
--              })
--          } else {
--            createWindow()
--          }
--        }
--      })
--      .catch((err) => {
--        console.error('Error checking for update:', err)
--        dialog.showErrorBox(
--          'Update Check Failed',
--          'Failed to check for updates. Please try again later.'
--        )
--        createWindow()
--      })
-+    createWindow()
-   })
- } else {
-   app.quit()
