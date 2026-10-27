From: "Logan Devine" <logan@zirco.dev>
To: nixpkgs@nixlore.dev
Subject: [PATCH 2/9] gomuks-desktop: init at 26.07
Date: Tue, 27 Oct 2026 20:15:50 +0000
Message-ID: <579776.patch.bbb670bf76c3@nixpkgs.nixlore.dev>
In-Reply-To: <579776@nixpkgs.nixlore.dev>
References: <579776@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/579776/commits/bbb670bf76c320c29a9b169ea7dd832fb0944b40
X-GitHub-Login: thetayloredman
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Co-authored-by: xaltsc <hey+dev@xaltsc.dev>
(cherry picked from commit f3854ab53621d9c6a9955051776cc6ca22e78082)
---
 .../gomuks-desktop/gomuks-binary-path.patch   |  12 ++
 pkgs/by-name/go/gomuks-desktop/package.nix    | 114 ++++++++++++++++++
 .../go/gomuks-desktop/resources-path.patch    |  34 ++++++
 3 files changed, 160 insertions(+)
 create mode 100644 pkgs/by-name/go/gomuks-desktop/gomuks-binary-path.patch
 create mode 100644 pkgs/by-name/go/gomuks-desktop/package.nix
 create mode 100644 pkgs/by-name/go/gomuks-desktop/resources-path.patch

diff --git a/pkgs/by-name/go/gomuks-desktop/gomuks-binary-path.patch b/pkgs/by-name/go/gomuks-desktop/gomuks-binary-path.patch
new file mode 100644
index 000000000000..cecc5d09f7bb
--- /dev/null
+++ b/pkgs/by-name/go/gomuks-desktop/gomuks-binary-path.patch
@@ -0,0 +1,12 @@
+diff --git a/forge.config.ts b/forge.config.ts
+index 198cdcc0..9997b4c8 100644
+--- a/forge.config.ts
++++ b/forge.config.ts
+@@ -87,6 +87,7 @@ const config: ForgeConfig = {
+ 			}
+ 		},
+ 		packageAfterCopy: async (_forgeConfig, buildPath, _electronVersion, platform, _arch) => {
++			return;
+ 			const binaryName = platform === "win32" ? "gomuks.exe" : "gomuks"
+ 			const resourcesDir = path.resolve(buildPath, "..")
+ 			const dest = path.join(resourcesDir, binaryName)
diff --git a/pkgs/by-name/go/gomuks-desktop/package.nix b/pkgs/by-name/go/gomuks-desktop/package.nix
new file mode 100644
index 000000000000..c80c7c77e594
--- /dev/null
+++ b/pkgs/by-name/go/gomuks-desktop/package.nix
@@ -0,0 +1,114 @@
+{
+  lib,
+  stdenv,
+  buildNpmPackage,
+  makeDesktopItem,
+  copyDesktopItems,
+
+  electron_42,
+  zip,
+  makeWrapper,
+
+  gomuks-web,
+}:
+let
+  electron = electron_42;
+in
+buildNpmPackage (finalAttrs: {
+  pname = "gomuks-desktop";
+
+  __structuredAttrs = true;
+
+  inherit (gomuks-web) version src;
+  sourceRoot = "${finalAttrs.src.name}/desktop";
+
+  npmBuildScript = "package";
+
+  npmDepsFetcherVersion = 2;
+  npmDepsHash = "sha256-m3T9aPBuknyDIySa2fJagj0xeQmcJ/RgkzlDCsvfTKs=";
+
+  patches = [
+    ./gomuks-binary-path.patch # fix location of gomuks-web binary at build-time
+    ./resources-path.patch # allow specifying location of icons
+  ];
+
+  nativeBuildInputs = [
+    zip
+    makeWrapper
+    copyDesktopItems
+  ];
+
+  env = {
+    ELECTRON_SKIP_BINARY_DOWNLOAD = "1";
+    # electron-forge's console output is squeezed into one narrow column if unset
+    CI = "1";
+  };
+
+  postConfigure = ''
+    # electron files need to be writable on Darwin
+    cp -r ${electron.dist} electron-dist
+    chmod -R u+w electron-dist
+
+    pushd electron-dist
+    zip -0Xqr ../electron.zip .
+    popd
+
+    rm -r electron-dist
+
+    # force @electron/packager to use our electron instead of downloading it, even if it is a different version
+    substituteInPlace node_modules/@electron/packager/dist/packager.js \
+        --replace-fail 'await this.getElectronZipPath(downloadOpts)' '"electron.zip"'
+  '';
+
+  installPhase = ''
+    runHook preInstall
+
+    mkdir -p $out/share/gomuks-desktop
+    cp -r out/gomuks-desktop-*/resources $out/share/gomuks-desktop
+
+    mkdir -p $out/share/icons/hicolor/512x512/apps
+    cp $src/desktop/icon.png $out/share/icons/hicolor/512x512/apps/gomuks-desktop.png
+
+    makeWrapper ${lib.getExe electron} $out/bin/gomuks-desktop \
+      --add-flags $out/share/gomuks-desktop/resources/app.asar \
+      --add-flags "\''${NIXOS_OZONE_WL:+\''${WAYLAND_DISPLAY:+--ozone-platform-hint=auto --enable-features=WaylandWindowDecorations --enable-wayland-ime=true}}" \
+      --set-default GOMUKS_DESKTOP_BINARY_PATH ${gomuks-web}/bin/gomuks-web \
+      --set-default GOMUKS_DESKTOP_RESOURCES_PATH $out/share/gomuks-desktop/resources/ \
+      --inherit-argv0
+
+    runHook copyDesktopItems
+    runHook postInstall
+  '';
+
+  desktopItems = [
+    (makeDesktopItem {
+      name = "gomuks-desktop";
+      comment = "Matrix client written in Go (Electron frontend)";
+      genericName = "Matrix Client";
+      desktopName = "Gomuks";
+      exec = "gomuks-desktop %u";
+      terminal = false;
+      type = "Application";
+      icon = "gomuks-desktop";
+      categories = [
+        "Network"
+        "InstantMessaging"
+        "Chat"
+      ];
+      mimeTypes = [ "x-scheme-handler/matrix" ];
+    })
+  ];
+
+  meta = {
+    homepage = "https://maunium.net/go/gomuks/";
+    description = "${gomuks-web.meta.description} (Electron frontend)";
+    mainProgram = "gomuks-desktop";
+    inherit (gomuks-web.meta) license;
+    maintainers = with lib.maintainers; [
+      logn
+      xaltsc
+    ];
+    platforms = with lib.platforms; linux ++ darwin ++ windows;
+    broken = stdenv.hostPlatform.isDarwin;
+  };
+})
diff --git a/pkgs/by-name/go/gomuks-desktop/resources-path.patch b/pkgs/by-name/go/gomuks-desktop/resources-path.patch
new file mode 100644
index 000000000000..1442104d8034
--- /dev/null
+++ b/pkgs/by-name/go/gomuks-desktop/resources-path.patch
@@ -0,0 +1,34 @@
+diff --git a/forge.config.ts b/forge.config.ts
+index 4fda2d92..16581c55 100644
+--- a/forge.config.ts
++++ b/forge.config.ts
+@@ -61,7 +61,7 @@ const config: ForgeConfig = {
+ 		} : undefined,
+ 		appBundleId: "app.gomuks.desktop",
+ 		appCategoryType: "public.app-category.social-networking",
+-		extraResource: ["tray@2x.png", "trayTemplate@2x.png"],
++		extraResource: ["tray@2x.png", "trayTemplate@2x.png", "icon.png"],
+ 	},
+ 	hooks: {
+ 		readPackageJson: async (_forgeConfig, packageJSON) => {
+diff --git a/src/mainwindow.ts b/src/mainwindow.ts
+index da649371..94b52173 100644
+--- a/src/mainwindow.ts
++++ b/src/mainwindow.ts
+@@ -56,7 +56,7 @@ export class GomuksWindow {
+ 
+ 	createTray() {
+ 		const trayIconPath = path.join(
+-			app.isPackaged ? process.resourcesPath : app.getAppPath(),
++			process.env.GOMUKS_DESKTOP_RESOURCES_PATH,
+ 			process.platform === "darwin" ? "trayTemplate@2x.png" : "tray@2x.png",
+ 		)
+ 		this.tray = new Tray(nativeImage.createFromPath(trayIconPath))
+@@ -136,6 +136,7 @@ export class GomuksWindow {
+ 			width: 1280,
+ 			height: 720,
+ 			autoHideMenuBar: true,
++			icon: path.join(process.env.GOMUKS_DESKTOP_RESOURCES_PATH, "icon.png")
+ 		})
+ 		newWindow.on("close", () => {
+ 			if (this.window === newWindow) {
