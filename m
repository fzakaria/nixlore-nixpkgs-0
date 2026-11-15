From: "Minegame YTB" <53137994+minegameYTB@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] deezer-enhanced: build from source
Date: Sun, 15 Nov 2026 21:02:37 +0000
Message-ID: <588746.patch.f5e369668aa6@nixpkgs.nixlore.dev>
In-Reply-To: <588746@nixpkgs.nixlore.dev>
References: <588746@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/588746/commits/f5e369668aa6235d6af3e977049638185b3aaedb
X-GitHub-Login: nixpkgs-ci
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Replace the prebuilt .deb with a buildNpmPackage derivation using the
upstream GitHub sources and Electron 43 from nixpkgs. The mpris-service
fork is replaced with the published 2.1.5 tarball, which has the same
runtime code, and a patch works around the window sizing regression in
Electron 38+.

Assisted-by: OpenCode (DeepSeek V4.1 Flash Free)
(cherry picked from commit dead6acc7a39a0ed657a95995e8fd3d94f33194d)
---
 .../disable-unused-makers.patch               |  42 ++++
 .../deezer-enhanced/fix-window-sizing.patch   |  59 +++++
 pkgs/by-name/de/deezer-enhanced/package.nix   | 220 ++++++++++--------
 3 files changed, 218 insertions(+), 103 deletions(-)
 create mode 100644 pkgs/by-name/de/deezer-enhanced/disable-unused-makers.patch
 create mode 100644 pkgs/by-name/de/deezer-enhanced/fix-window-sizing.patch

diff --git a/pkgs/by-name/de/deezer-enhanced/disable-unused-makers.patch b/pkgs/by-name/de/deezer-enhanced/disable-unused-makers.patch
new file mode 100644
index 000000000000..45a9a83df87e
--- /dev/null
+++ b/pkgs/by-name/de/deezer-enhanced/disable-unused-makers.patch
@@ -0,0 +1,42 @@
+From 0000000000000000000000000000000000000000 Mon Sep 17 00:00:00 2001
+From: Minegame YTB <53137994+minegameYTB@users.noreply.github.com>
+Date: Fri, 6 Nov 2026 22:05:00 +0100
+Subject: [PATCH] Remove makers that need unpublished git dependencies
+
+The AppImage and Pacman makers are git dependencies without a compiled
+build in the repository. We only run `electron-forge package`, not
+`electron-forge make`, so these makers are not needed.
+---
+ forge.config.ts | 14 +-------------
+ 1 file changed, 1 insertion(+), 13 deletions(-)
+
+diff --git a/forge.config.ts b/forge.config.ts
+index e9ac1ce..f3b1c18 100644
+--- a/forge.config.ts
++++ b/forge.config.ts
+@@ -1,6 +1,4 @@
+ import type { ForgeConfig } from '@electron-forge/shared-types';
+-import { MakerAppImage } from 'electron-forge-maker-appimage';
+-import { MakerPacman } from 'electron-forge-maker-pacman';
+ // import { MakerFlatpak } from '@electron-forge/maker-flatpak';
+ // import { MakerSnap } from '@electron-forge/maker-snap';
+ import { MakerDeb } from '@electron-forge/maker-deb';
+@@ -20,15 +18,7 @@ const config: ForgeConfig = {
+   },
+   rebuildConfig: {},
+   makers: [
+-    new MakerAppImage({
+-      options: {
+-        productName: "Deezer Enhanced",
+-        icon: "./build/icon.png",
+-        categories: ["Audio"],
+-        mimeType: ['x-scheme-handler/deezer']
+-      },
+-    }), 
+-    new MakerPacman({}),
++
+     // new MakerFlatpak({
+     //   options: {
+     //     files: 
+-- 
+2.51.0
diff --git a/pkgs/by-name/de/deezer-enhanced/fix-window-sizing.patch b/pkgs/by-name/de/deezer-enhanced/fix-window-sizing.patch
new file mode 100644
index 000000000000..086c6985bfda
--- /dev/null
+++ b/pkgs/by-name/de/deezer-enhanced/fix-window-sizing.patch
@@ -0,0 +1,59 @@
+From 0000000000000000000000000000000000000000 Mon Sep 17 00:00:00 2001
+From: Minegame YTB <53137994+minegameYTB@users.noreply.github.com>
+Date: Fri, 6 Nov 2026 22:00:00 +0100
+Subject: [PATCH] Fix window view sizing with newer Electron versions
+
+BaseWindow.getBounds() returns the outer window bounds, including the window
+frame. Sizing the WebContentsViews with those dimensions makes them extend
+past the client area, which hides the bottom of the Deezer view (the playback
+controls) on Electron 38 and newer.
+
+Use getContentBounds() instead. See upstream issue #86.
+---
+ src/main/bounds/load.ts | 4 ++--
+ src/main/zoom.ts        | 9 +++++----
+ 2 files changed, 7 insertions(+), 6 deletions(-)
+
+diff --git a/src/main/bounds/load.ts b/src/main/bounds/load.ts
+index 3e9eef4..0d75a6b 100644
+--- a/src/main/bounds/load.ts
++++ b/src/main/bounds/load.ts
+@@ -50,8 +50,7 @@ export const loadBounds = async (
+     window.maximize();
+   }
+ 
+-  const width = bounds.bounds.width ?? DEFAULT_BOUNDS.bounds.height;
+-  const height = bounds.bounds.height ?? DEFAULT_BOUNDS.bounds.width;
++  const { width, height } = window.getContentBounds();
+   const zoom = bounds.zoom ?? DEFAULT_BOUNDS.zoom;
+ 
+   view.setBounds({
+diff --git a/src/main/zoom.ts b/src/main/zoom.ts
+index 46145ad..a8c0b58 100644
+--- a/src/main/zoom.ts
++++ b/src/main/zoom.ts
+@@ -35,16 +35,17 @@ export const onDimensionsChange = (
+   view: WebContentsView
+ ) => {
+   const zoomFactor = mainView.webContents.getZoomFactor();
++  const { width, height } = mainWindow.getContentBounds();
+   mainView.setBounds({
+     x: 0,
+     y: 0,
+-    width: mainWindow.getBounds().width,
+-    height: mainWindow.getBounds().height,
++    width,
++    height,
+   });
+   view.setBounds({
+     x: 0,
+     y: NAVBAR_HEIGHT * zoomFactor,
+-    width: mainWindow.getBounds().width,
+-    height: mainWindow.getBounds().height - NAVBAR_HEIGHT * zoomFactor,
++    width,
++    height: height - NAVBAR_HEIGHT * zoomFactor,
+   });
+ };
+ 
+-- 
+2.51.0
diff --git a/pkgs/by-name/de/deezer-enhanced/package.nix b/pkgs/by-name/de/deezer-enhanced/package.nix
index b5ac3c67ce95..6d23c0172c6e 100644
--- a/pkgs/by-name/de/deezer-enhanced/package.nix
+++ b/pkgs/by-name/de/deezer-enhanced/package.nix
@@ -1,136 +1,150 @@
 {
-  ### Tools
   lib,
-  stdenvNoCC,
+  buildNpmPackage,
   fetchurl,
+  fetchFromGitHub,
+  nodejs_22,
+  electron_43,
   makeWrapper,
-  autoPatchelfHook,
-  dpkg,
-  gnutar,
-
-  ### Libs
-  libxrandr,
-  libxfixes,
-  libxext,
-  libxdamage,
-  libxcomposite,
-  libx11,
-  libxcb,
-  libxkbcommon,
-  glib,
-  nss,
-  dbus,
-  at-spi2-atk,
-  cups,
-  gtk3,
-  pango,
-  cairo,
-  expat,
-  systemdLibs,
-  alsa-lib,
-  nwjs,
-  libGL,
+  makeDesktopItem,
+  copyDesktopItems,
+  zip,
 }:
 
-stdenvNoCC.mkDerivation rec {
+let
+  # Electron 43.8.3 at the time of writing. Pinned to the 43.x branch so that
+  # patch releases are picked up automatically; bump the branch deliberately.
+  # Upstream still targets Electron 37, but 43 works with
+  # fix-window-sizing.patch.
+  electron = electron_43;
+  electronVersion = electron.version;
+
+  # The upstream dependency points to a fork (2.1.6) that is not published to
+  # npm. The published 2.1.5 tarball has the same runtime code; the fork only
+  # adds type declarations and a version bump. Using the prebuilt tarball
+  # avoids a second npm build and a generated lockfile.
+  mpris-service-tarball = fetchurl {
+    url = "https://registry.npmjs.org/@jellybrick/mpris-service/-/mpris-service-2.1.5.tgz";
+    hash = "sha256-GBAWxhT8YlldYE0zbNtDxAZF18xmo1rK9WLJryYXem4=";
+  };
+in
+buildNpmPackage (finalAttrs: {
   pname = "deezer-enhanced";
   version = "1.5.1";
 
-  src = fetchurl {
-    url = "https://github.com/duzda/deezer-enhanced/releases/download/v${version}/deezer-enhanced_${version}_amd64.deb";
-    hash = "sha256-iMqQ6mqP5/1nKjqH58kfiQERUeOF54gHvAOiI8narKI=";
+  src = fetchFromGitHub {
+    owner = "duzda";
+    repo = "deezer-enhanced";
+    tag = "v${finalAttrs.version}";
+    hash = "sha256-ohlmcg0qi/X/XPUfOB8J+xJ3okRUgYSUOJbs2x+TpeE=";
   };
 
-  nativeBuildInputs = [
-    ### To unpack deezer-enhanced
-    dpkg
-    gnutar
+  patches = [
+    ./disable-unused-makers.patch
 
-    makeWrapper
-    autoPatchelfHook
+    # Electron 38+ reports the outer window bounds from BaseWindow.getBounds(),
+    # which crops the Deezer playback controls. Upstream works around it by
+    # staying on Electron 37, which is no longer available in nixpkgs.
+    ./fix-window-sizing.patch
   ];
 
-  buildInputs = [
-
-    ### Xorg libs
-    libx11
-    libxcomposite
-    libxdamage
-    libxext
-    libxfixes
-    libxrandr
-    libxcb
-
-    ### Systemd libs
-    systemdLibs
-    dbus
-
-    ### Other libs
-    libxkbcommon
-    nss
-    glib
-    at-spi2-atk
-    cups
-    gtk3
-    libGL
-    nwjs # For libffmpeg.so
+  npmDepsHash = "sha256-KPCVxLUPyxHDybOGMoVAutAb3UjWdM6hRoEZ2PPtN48=";
+  makeCacheWritable = true;
+  # register-scheme is an optional, Windows-only dependency pulled in by
+  # discord-rpc. It has an install script but no lockfile.
+  forceGitDeps = true;
+  npmBuildScript = "package";
+  npmRebuildFlags = [ "--ignore-scripts" ];
+  nodejs = nodejs_22;
+
+  nativeBuildInputs = [
+    copyDesktopItems
+    makeWrapper
+    zip
   ];
 
-  unpackPhase = ''
-    runHook preUnpack
+  env = {
+    ELECTRON_SKIP_BINARY_DOWNLOAD = "1";
+    CI = "1";
+  };
+
+  postConfigure = ''
+    # electron-forge determines the Electron version from node_modules. Make it
+    # use the pinned Electron from nixpkgs instead.
+    substituteInPlace node_modules/@electron-forge/core-utils/dist/electron-version.js \
+      --replace-fail "return version" "return '${electronVersion}'"
+
+    # Create the Electron archive used by @electron/packager.
+    cp -r ${electron.dist} electron-dist
+    chmod -R u+w electron-dist
 
-    dpkg-deb --fsys-tarfile $src | tar --no-same-owner --no-same-permissions -xvf -
+    pushd electron-dist
+    zip -0Xqr ../electron.zip .
+    popd
 
-    runHook postUnpack
+    rm -r electron-dist
+
+    # Force @electron/packager to use our Electron instead of downloading it.
+    substituteInPlace node_modules/@electron/packager/dist/packager.js \
+      --replace-fail "await this.getElectronZipPath(downloadOpts)" "'$(pwd)/electron.zip'"
+
+    # Native modules are not required by this application, and rebuilding them
+    # would need to download Electron headers.
+    substituteInPlace forge.config.ts \
+      --replace-fail "rebuildConfig: {}," "rebuildConfig: { onlyModules: [] },"
+
+    # Use the published prebuilt mpris-service package.
+    rm -rf node_modules/@jellybrick/mpris-service
+    mkdir -p node_modules/@jellybrick/mpris-service
+    tar -xzf ${mpris-service-tarball} \
+      -C node_modules/@jellybrick/mpris-service --strip-components=1
   '';
 
   installPhase = ''
     runHook preInstall
 
-    ### Create directory and copy files
-    mkdir -p $out
-    mv usr/* $out
-
-    ### Wrap deezer-enhanced to include all libraries in the environment
-    wrapProgram $out/bin/${pname} \
-      --set LD_LIBRARY_PATH ${
-        lib.makeLibraryPath [
-          ### Xorg libs
-          libx11
-          libxcomposite
-          libxdamage
-          libxext
-          libxfixes
-          libxrandr
-          libxcb
-
-          ### Systemd libs
-          systemdLibs
-          dbus
-
-          ### Other libs
-          libxkbcommon
-          nss
-          glib
-          at-spi2-atk
-          cups
-          gtk3
-          nwjs
-          libGL
-        ]
-      }
+    mkdir -p $out/share/deezer-enhanced
+    cp -r out/*/resources $out/share/deezer-enhanced/
+
+    install -Dm644 build/icon.svg \
+      $out/share/icons/hicolor/scalable/apps/deezer-enhanced.svg
+    install -Dm644 build/icons/512x512.png \
+      $out/share/icons/hicolor/512x512/apps/deezer-enhanced.png
+
+    makeWrapper ${lib.getExe electron} $out/bin/deezer-enhanced \
+      --run "cd $out/share/deezer-enhanced/resources" \
+      --add-flags "$out/share/deezer-enhanced/resources/app.asar" \
+      --add-flags "\''${NIXOS_OZONE_WL:+\''${WAYLAND_DISPLAY:+--ozone-platform-hint=auto --enable-features=WaylandWindowDecorations --enable-wayland-ime=true}}" \
+      --inherit-argv0
 
     runHook postInstall
   '';
 
+  desktopItems = [
+    (makeDesktopItem {
+      name = "deezer-enhanced";
+      desktopName = "Deezer Enhanced";
+      comment = finalAttrs.meta.description;
+      exec = "deezer-enhanced %U";
+      icon = "deezer-enhanced";
+      categories = [
+        "Audio"
+        "AudioVideo"
+      ];
+      mimeTypes = [ "x-scheme-handler/deezer" ];
+      startupNotify = true;
+      startupWMClass = "deezer-enhanced";
+    })
+  ];
+
   meta = {
-    homepage = "https://github.com/duzda/deezer-enhanced";
-    changelog = "https://github.com/duzda/deezer-enhanced/releases/tag/v${version}";
     description = "Unofficial application for Deezer with enhanced features";
+    homepage = "https://github.com/duzda/deezer-enhanced";
+    changelog = "https://github.com/duzda/deezer-enhanced/releases/tag/v${finalAttrs.version}";
     license = lib.licenses.mit;
-    platforms = [ "x86_64-linux" ];
     mainProgram = "deezer-enhanced";
-    knownVulnerabilities = [ "EOL vendored Electron 37.10.3" ];
     maintainers = with lib.maintainers; [ minegameYTB ];
+    platforms = lib.intersectLists lib.platforms.linux electron.meta.platforms;
+    sourceProvenance = [ lib.sourceTypes.fromSource ];
   };
-}
+})
