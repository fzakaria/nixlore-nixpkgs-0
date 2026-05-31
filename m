From: "kaynetik" <aleksandar@nesovic.dev>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/3] podman-dekstop: fix tray crashing on darwin
Date: Sun, 31 May 2026 05:50:20 +0000
Message-ID: <526224.patch.1d783512a352@nixpkgs.nixlore.dev>
In-Reply-To: <526224@nixpkgs.nixlore.dev>
References: <526224@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/526224/commits/1d783512a3521e38698aa82b55fa082c7b1d31e8
X-GitHub-Login: kaynetik
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Signed-off-by: kaynetik <aleksandar@nesovic.dev>
---
 .../podman-desktop/disable-tray-darwin.patch  | 60 +++++++++++++++++++
 pkgs/by-name/po/podman-desktop/package.nix    |  6 ++
 2 files changed, 66 insertions(+)
 create mode 100644 pkgs/by-name/po/podman-desktop/disable-tray-darwin.patch

diff --git a/pkgs/by-name/po/podman-desktop/disable-tray-darwin.patch b/pkgs/by-name/po/podman-desktop/disable-tray-darwin.patch
new file mode 100644
index 000000000000..177f322bdfb9
--- /dev/null
+++ b/pkgs/by-name/po/podman-desktop/disable-tray-darwin.patch
@@ -0,0 +1,60 @@
+diff --git a/packages/main/src/index.ts b/packages/main/src/index.ts
+index b427156..8aa5f2a 100644
+--- a/packages/main/src/index.ts
++++ b/packages/main/src/index.ts
+@@ -80,7 +80,7 @@ app.once('before-quit', event => {
+     });
+ });
+ 
+-let tray: Tray;
++let tray: Tray | undefined;
+ 
+ // Handle the open-url event (macOS/Linux). For Windows, it needs to be handle in the second-instance event
+ app.on('will-finish-launching', () => {
+@@ -95,8 +95,13 @@ app.whenReady().then(
+   async () => {
+     // Setup the default tray icon + menu items
+     animatedTray = new AnimatedTray();
+-    tray = new Tray(animatedTray.getDefaultImage());
+-    animatedTray.setTray(tray);
++    // On macOS, creating the menu-bar status item can deadlock the main thread
++    // against WindowServer (NSSceneStatusItem _requestScene). The application is
++    // fully usable from the Dock, so skip creating the tray entirely on macOS.
++    if (!isMac()) {
++      tray = new Tray(animatedTray.getDefaultImage());
++      animatedTray.setTray(tray);
++    }
+     const trayMenu = new TrayMenu(tray, animatedTray);
+ 
+     const _onDidCreatedConfigurationRegistry = new Emitter<ConfigurationRegistry>();
+diff --git a/packages/main/src/tray-menu.ts b/packages/main/src/tray-menu.ts
+index bd558a4..e7765ab 100644
+--- a/packages/main/src/tray-menu.ts
++++ b/packages/main/src/tray-menu.ts
+@@ -55,7 +55,7 @@ export class TrayMenu {
+   private menuContainerProviderConnectionItems = new Map<string, ProviderContainerConnectionInfoMenuItem>();
+ 
+   constructor(
+-    private readonly tray: Tray,
++    private readonly tray: Tray | undefined,
+     private readonly animatedTray: AnimatedTray,
+   ) {
+     ipcMain.on(
+@@ -140,7 +140,7 @@ export class TrayMenu {
+     });
+ 
+     if (isWindows()) {
+-      tray.on('click', this.showMainWindow.bind(this));
++      tray?.on('click', this.showMainWindow.bind(this));
+     }
+ 
+     // create menu first time
+@@ -277,7 +277,7 @@ export class TrayMenu {
+     generatedMenuTemplate.push(...this.endMenuTemplate);
+ 
+     const contextMenu = Menu.buildFromTemplate(generatedMenuTemplate);
+-    this.tray.setContextMenu(contextMenu);
++    this.tray?.setContextMenu(contextMenu);
+ 
+     // update animated tray status
+     this.updateGlobalStatus();
diff --git a/pkgs/by-name/po/podman-desktop/package.nix b/pkgs/by-name/po/podman-desktop/package.nix
index 857f70d59974..220cbce12511 100644
--- a/pkgs/by-name/po/podman-desktop/package.nix
+++ b/pkgs/by-name/po/podman-desktop/package.nix
@@ -82,6 +82,12 @@ stdenv.mkDerivation (finalAttrs: {
     # podman should be installed with nix; disable auto-installation
     ./extension-no-download-podman.patch
     ./system-defaults-dir.patch
+  ]
+  ++ lib.optionals stdenv.hostPlatform.isDarwin [
+    # Creating the macOS menu-bar status item can deadlock the main thread
+    # against WindowServer (NSSceneStatusItem _requestScene), leaving the app
+    # permanently unresponsive.
+    ./disable-tray-darwin.patch
   ];
 
   env = {
