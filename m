From: "Ulysses Zhan" <UlyssesZhan@gmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] pvzge: init at 0.7.1
Date: Sun, 01 Mar 2026 02:41:35 +0000
Message-ID: <495401.patch.1cf9198c8dd9@nixpkgs.nixlore.dev>
In-Reply-To: <495401@nixpkgs.nixlore.dev>
References: <495401@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/495401/commits/1cf9198c8dd93d6089e87422caaafb36218d0705
X-GitHub-Login: UlyssesZh
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/by-name/pv/pvzge/main.js     |  33 ++++++++++
 pkgs/by-name/pv/pvzge/package.nix | 105 ++++++++++++++++++++++++++++++
 2 files changed, 138 insertions(+)
 create mode 100644 pkgs/by-name/pv/pvzge/main.js
 create mode 100644 pkgs/by-name/pv/pvzge/package.nix

diff --git a/pkgs/by-name/pv/pvzge/main.js b/pkgs/by-name/pv/pvzge/main.js
new file mode 100644
index 000000000000..0c60c9005da7
--- /dev/null
+++ b/pkgs/by-name/pv/pvzge/main.js
@@ -0,0 +1,33 @@
+const { app, BrowserWindow } = require('electron/main')
+
+function createWindow() {
+  const win = new BrowserWindow({
+    useContentSize: true,
+    width: 975,
+    height: 608,
+    minWidth: 515,
+    minHeight: 304,
+    webPreferences: {
+      nodeIntegration: true,
+      enableRemoteModule: true,
+      contextIsolation: false,
+    },
+  });
+  win.loadFile('index.html');
+  win.removeMenu();
+}
+
+app.whenReady().then(() => {
+  createWindow();
+  app.on('activate', () => {
+    if (BrowserWindow.getAllWindows().length === 0) {
+      createWindow();
+    }
+  })
+});
+
+app.on('window-all-closed', () => {
+  if (process.platform !== 'darwin') {
+    app.quit();
+  }
+});
diff --git a/pkgs/by-name/pv/pvzge/package.nix b/pkgs/by-name/pv/pvzge/package.nix
new file mode 100644
index 000000000000..36280da99b38
--- /dev/null
+++ b/pkgs/by-name/pv/pvzge/package.nix
@@ -0,0 +1,105 @@
+{
+  lib,
+  stdenvNoCC,
+  fetchurl,
+  fetchFromGitHub,
+  copyDesktopItems,
+  makeWrapper,
+  makeDesktopItem,
+  desktopToDarwinBundle,
+  electron,
+  imagemagick,
+  nix-update-script,
+}:
+
+stdenvNoCC.mkDerivation (finalAttrs: {
+  pname = "pvzge";
+  version = "0.7.1";
+
+  src = fetchFromGitHub {
+    owner = "Gzh0821";
+    repo = "pvzge_web";
+    tag = "v${finalAttrs.version}";
+    hash = "sha256-IZaJBbliudkVLOEgOwxXkUn9aET+NJrgdPi8FAA7HCE=";
+  };
+
+  iconSrc = fetchurl {
+    url = "https://raw.githubusercontent.com/Gzh0821/pvzg_site/refs/tags/${finalAttrs.version}/src/.vuepress/public/pvz_logo.webp";
+    hash = "sha256-PkUS4iESw+R8o+tZMDJ+PTyu6PTmKeRkq/VG3+egsQY=";
+    meta.license = lib.licenses.unfree;
+  };
+
+  nativeBuildInputs = [
+    copyDesktopItems
+    makeWrapper
+    imagemagick
+  ]
+  ++ lib.optional stdenvNoCC.hostPlatform.isDarwin [ desktopToDarwinBundle ];
+
+  postPatch = ''
+    sed -i "s|<title>.*</title>|<title>PvZ2: Gardendless</title>|" docs/index.html
+  '';
+
+  dontConfigure = true;
+
+  dontBuild = true;
+
+  installPhase = ''
+    runHook preInstall
+
+    phome=$out/share/pvzge
+    mkdir -p $(dirname $phome)
+    cp -r docs $phome
+
+    tee $phome/package.json <<JSON
+    {
+      "name": "pvzge",
+      "version": "${finalAttrs.version}",
+      "description": "${finalAttrs.meta.description}",
+      "main": "main.js",
+      "author": "Gaozih"
+    }
+    JSON
+    # adapted from Electron tutorial: https://www.electronjs.org/docs/latest/tutorial/tutorial-first-app
+    # some boilerplate code to get Electron running
+    cp ${./main.js} $phome/main.js
+
+    makeWrapper ${lib.getExe electron} $out/bin/pvzge \
+      --set-default ELECTRON_FORCE_IS_PACKAGED 1 \
+      --add-flags $phome \
+      --add-flags "\''${NIXOS_OZONE_WL:+\''${WAYLAND_DISPLAY:+--ozone-platform-hint=auto --enable-features=WaylandWindowDecorations --enable-wayland-ime=true}}" \
+      --inherit-argv0
+
+    for size in 16 32 48 64 128 256 512; do
+      mkdir -p $out/share/icons/hicolor/''${size}x$size/apps
+      magick $iconSrc -resize ''${size}x$size $out/share/icons/hicolor/''${size}x$size/apps/pvzge.png
+    done
+
+    runHook postInstall
+  '';
+
+  desktopItems = [
+    (makeDesktopItem {
+      name = "pvzge";
+      exec = finalAttrs.meta.mainProgram;
+      icon = "pvzge";
+      desktopName = "PvZ2: Gardendless";
+      comment = finalAttrs.meta.description;
+      categories = [ "Game" ];
+    })
+  ];
+
+  passthru.updateScript = nix-update-script { };
+
+  meta = {
+    description = "Completely remastered PvZ2 for all desktop platforms";
+    homepage = "https://pvzge.com";
+    downloadPage = "https://pvzge.com/en/download";
+    # upstream repo has GPL-3.0 in the LICENSE file,
+    # but only obfuscated code is available, and it contains proprietary assets
+    license = lib.licenses.unfree;
+    maintainers = with lib.maintainers; [ ulysseszhan ];
+    platforms = lib.platforms.all;
+    mainProgram = "pvzge";
+  };
+})
