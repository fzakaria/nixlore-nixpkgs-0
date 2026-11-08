From: "Keenan Weaver" <keenanweaver@protonmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 2/6] heroic-unwrapped: clean up expression
Date: Sun, 08 Nov 2026 02:46:17 +0000
Message-ID: <584805.patch.15ae5f807dfd@nixpkgs.nixlore.dev>
In-Reply-To: <584805@nixpkgs.nixlore.dev>
References: <584805@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/584805/commits/15ae5f807dfd0aef4791d2e211f7ea9c20ede792
X-GitHub-Login: keenanweaver
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

- enable strictDeps and __structuredAttrs
- group inputs and order attributes by build stage
- keep the app install in installPhase; move desktop file, icons and
  helper replacement to postInstall and the wrapper to postFixup
- build the wrapper from a makeWrapperArgs list, so umu-launcher's PATH
  entry is only added on x86_64
- factor out appId and the helper paths
- install the desktop file with desktop-file-install, which sets Exec and
  StartupWMClass regardless of upstream's values and validates the file;
  add the 128px png icon
- skip electron-builder's native module rebuild: Heroic ships no native
  node modules, so drop python3 and the node-gyp header setup it needed
- only install app.asar{,.unpacked}; default_app.asar (electron's
  placeholder app) and app-update.yml (electron-updater config, inactive
  outside AppImages) are unused with nixpkgs' electron
- use the project website as homepage

Assisted-by: Claude Code (claude-opus-5-5)
---
 pkgs/by-name/he/heroic-unwrapped/package.nix | 144 +++++++++++--------
 1 file changed, 82 insertions(+), 62 deletions(-)

diff --git a/pkgs/by-name/he/heroic-unwrapped/package.nix b/pkgs/by-name/he/heroic-unwrapped/package.nix
index 9ff8ea689b66..c0a872ce71ae 100644
--- a/pkgs/by-name/he/heroic-unwrapped/package.nix
+++ b/pkgs/by-name/he/heroic-unwrapped/package.nix
@@ -1,39 +1,56 @@
 {
   lib,
-  callPackage,
   stdenv,
+  callPackage,
   fetchFromGitHub,
   nix-update-script,
+
   # Pinned, because our FODs are not guaranteed to be stable between major versions.
   pnpm_12,
   fetchPnpmDeps,
   pnpmConfigHook,
   nodejs,
-  python3,
   makeWrapper,
+  desktop-file-utils,
   writableTmpDirAsHomeHook,
+
   # Electron updates can break Heroic, so try to use same version as upstream.
   # If the used electron version is higher than upstream's then the node-abi package might need to be updated
   electron_43,
-  vulkan-helper,
+
+  # Helper versions: RELEASE_TAGS in upstream meta/downloadHelperBinaries.ts
+  comet-gog_heroic,
   gogdl,
   legendary-gl,
   nile,
-  comet-gog_heroic,
   umu-launcher,
+  vulkan-helper,
 }:
 
 let
   pnpm = pnpm_12;
   electron = electron_43;
+  appId = "com.heroicgameslauncher.hgl";
 
   epic-integration = callPackage ./epic-integration.nix { };
-  comet-gog = comet-gog_heroic;
+
+  helpersDir = "$out/share/heroic/resources/app.asar.unpacked/build/bin";
+  linuxHelpersDir = "${helpersDir}/x64/linux";
+  linuxHelpers = lib.concatMapStringsSep " " lib.getExe [
+    comet-gog_heroic
+    gogdl
+    legendary-gl
+    nile
+    vulkan-helper
+  ];
 in
 stdenv.mkDerivation (finalAttrs: {
   pname = "heroic-unwrapped";
   version = "2.22.4";
 
+  strictDeps = true;
+  __structuredAttrs = true;
+
   src = fetchFromGitHub {
     owner = "Heroic-Games-Launcher";
     repo = "HeroicGamesLauncher";
@@ -52,36 +69,36 @@ stdenv.mkDerivation (finalAttrs: {
     hash = "sha256-ffvwX+R4b8VezeJiKR9k3kRhf2tVXTUGUFw606lKL9A=";
   };
 
+  patches = [
+    # Make Heroic create Steam shortcuts (to non-steam games) with the correct path to heroic.
+    ./fix-non-steam-shortcuts.patch
+    ./fix-notification-name.patch
+  ];
+
   nativeBuildInputs = [
     nodejs
     pnpmConfigHook
     pnpm
-    python3
     makeWrapper
+    desktop-file-utils
   ];
 
   nativeCheckInputs = [ writableTmpDirAsHomeHook ];
 
-  patches = [
-    # Make Heroic create Steam shortcuts (to non-steam games) with the correct path to heroic.
-    ./fix-non-steam-shortcuts.patch
-    ./fix-notification-name.patch
-  ];
-
+  # Stop the electron npm package from downloading its binary; we use nixpkgs' electron.
   env.ELECTRON_SKIP_BINARY_DOWNLOAD = "1";
 
   buildPhase = ''
     runHook preBuild
 
-    # set nodedir to prevent node-gyp from downloading headers
-    export npm_config_nodedir=${electron.headers}
-
-    pnpm --offline electron-vite build
+    pnpm --offline build
+    # npmRebuild: Heroic has no native modules, so skip rebuilding them for electron.
     pnpm --offline electron-builder \
       --dir \
       -c.electronDist=${electron.dist} \
       -c.electronVersion=${electron.version} \
-      -c.extraMetadata.desktopName=com.heroicgameslauncher.hgl.desktop
+      -c.extraMetadata.desktopName=${appId}.desktop \
+      -c.npmRebuild=false
 
     runHook postBuild
   '';
@@ -98,57 +115,60 @@ stdenv.mkDerivation (finalAttrs: {
     runHook postCheck
   '';
 
-  # --disable-gpu-compositing is to work around upstream bug
-  # https://github.com/electron/electron/issues/32317
   installPhase = ''
     runHook preInstall
 
-    mkdir -p "$out/share/heroic"
-    cp -r dist/*-unpacked/resources "$out/share/heroic"
-
-    bin_dir="$out/share/heroic/resources/app.asar.unpacked/build/bin"
-
-    # Clean up prebuilt binaries
-    rm -r "$bin_dir"
-    mkdir -p "$bin_dir/x64/linux/" "$bin_dir/x64/win32/"
-
-    ln -s \
-      "${lib.getExe gogdl}" \
-      "${lib.getExe legendary-gl}" \
-      "${lib.getExe nile}" \
-      "${lib.getExe comet-gog}" \
-      "${lib.getExe vulkan-helper}" \
-      "$bin_dir/x64/linux/"
-
-    # Don't symlink these so we don't confuse Windows applications under Wine/Proton.
-    cp \
-      "${comet-gog.dummy-service}/GalaxyCommunication.exe" \
-      "${epic-integration}/EpicGamesLauncher.exe" \
-      "$bin_dir/x64/win32/"
-
-    makeWrapper "${lib.getExe electron}" "$out/bin/heroic" \
-      --inherit-argv0 \
-      --set ELECTRON_FORCE_IS_PACKAGED 1 \
-      --suffix PATH ":" "${
-        lib.makeBinPath (
-          lib.optionals (stdenv.hostPlatform.isLinux && stdenv.hostPlatform.isx86_64) [
-            umu-launcher
-          ]
-        )
-      }" \
-      --add-flags --disable-gpu-compositing \
-      --add-flags $out/share/heroic/resources/app.asar \
-      --add-flags "\''${NIXOS_OZONE_WL:+\''${WAYLAND_DISPLAY:+--ozone-platform-hint=auto --enable-features=WaylandWindowDecorations --enable-wayland-ime=true}}"
-
-    install -D "flatpak/com.heroicgameslauncher.hgl.desktop" "$out/share/applications/com.heroicgameslauncher.hgl.desktop"
-    install -D "src/frontend/assets/heroic-icon.svg" "$out/share/icons/hicolor/scalable/apps/com.heroicgameslauncher.hgl.svg"
-    substituteInPlace "$out/share/applications/com.heroicgameslauncher.hgl.desktop" \
-      --replace-fail "Exec=heroic-run" "Exec=heroic" \
-      --replace-fail "StartupWMClass=heroic" "StartupWMClass=com.heroicgameslauncher.hgl"
+    # Skip default_app.asar and app-update.yml; unused with nixpkgs' electron.
+    mkdir -p $out/share/heroic/resources
+    cp -r dist/*-unpacked/resources/app.asar{,.unpacked} $out/share/heroic/resources
 
     runHook postInstall
   '';
 
+  postInstall = ''
+    # Upstream's desktop file targets the Flatpak's heroic-run wrapper.
+    desktop-file-install --dir $out/share/applications \
+      --set-key=Exec --set-value="heroic %u" \
+      --set-key=StartupWMClass --set-value=${appId} \
+      flatpak/${appId}.desktop
+    install -Dm644 src/frontend/assets/heroic-icon.svg $out/share/icons/hicolor/scalable/apps/${appId}.svg
+    install -Dm644 flatpak/${appId}.png $out/share/icons/hicolor/128x128/apps/${appId}.png
+
+    # Replace the bundled helper binaries with ours.
+    rm -r ${helpersDir}
+    install -d ${linuxHelpersDir} ${helpersDir}/x64/win32
+    ln -st ${linuxHelpersDir} ${linuxHelpers}
+
+    # Copied, not symlinked, so Windows programs under Wine/Proton aren't confused.
+    cp -t ${helpersDir}/x64/win32 \
+      ${comet-gog_heroic.dummy-service}/GalaxyCommunication.exe \
+      ${epic-integration}/EpicGamesLauncher.exe
+  '';
+
+  makeWrapperArgs = [
+    "--inherit-argv0"
+    "--set"
+    "ELECTRON_FORCE_IS_PACKAGED"
+    "1"
+    # Works around https://github.com/electron/electron/issues/32317
+    "--add-flags"
+    "--disable-gpu-compositing"
+    "--add-flags"
+    "${placeholder "out"}/share/heroic/resources/app.asar"
+    "--add-flags"
+    "\${NIXOS_OZONE_WL:+\${WAYLAND_DISPLAY:+--ozone-platform-hint=auto --enable-features=WaylandWindowDecorations --enable-wayland-ime=true}}"
+  ]
+  ++ lib.optionals stdenv.hostPlatform.isx86_64 [
+    "--suffix"
+    "PATH"
+    ":"
+    (lib.makeBinPath [ umu-launcher ])
+  ];
+
+  postFixup = ''
+    makeWrapper ${lib.getExe electron} $out/bin/heroic "''${makeWrapperArgs[@]}"
+  '';
+
   passthru = {
     inherit epic-integration;
     updateScript = nix-update-script { };
@@ -156,7 +176,7 @@ stdenv.mkDerivation (finalAttrs: {
 
   meta = {
     description = "Native GOG, Epic, and Amazon Games Launcher for Linux, Windows and Mac";
-    homepage = "https://github.com/Heroic-Games-Launcher/HeroicGamesLauncher";
+    homepage = "https://heroicgameslauncher.com/";
     changelog = "https://github.com/Heroic-Games-Launcher/HeroicGamesLauncher/releases/tag/v${finalAttrs.version}";
     license = lib.licenses.gpl3Only;
     maintainers = with lib.maintainers; [
