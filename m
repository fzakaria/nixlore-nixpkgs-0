From: "phanirithvij" <phanirithvij2000@gmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 2/2] sylk: rename to blink-electron
Date: Sun, 15 Nov 2026 22:00:13 +0000
Message-ID: <588772.patch.2f860eaaeb70@nixpkgs.nixlore.dev>
In-Reply-To: <588772@nixpkgs.nixlore.dev>
References: <588772@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/588772/commits/2f860eaaeb7032b69f9a4f5e9e1f6b115ad48a00
X-GitHub-Login: phanirithvij
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Signed-off-by: phanirithvij <phanirithvij2000@gmail.com>
---
 pkgs/by-name/bl/blink-electron/package.nix | 153 +++++++++++++++++++++
 pkgs/by-name/sy/sylk/package.nix           | 150 --------------------
 pkgs/top-level/aliases.nix                 |   1 +
 3 files changed, 154 insertions(+), 150 deletions(-)
 create mode 100644 pkgs/by-name/bl/blink-electron/package.nix
 delete mode 100644 pkgs/by-name/sy/sylk/package.nix

diff --git a/pkgs/by-name/bl/blink-electron/package.nix b/pkgs/by-name/bl/blink-electron/package.nix
new file mode 100644
index 000000000000..f584e27c33f2
--- /dev/null
+++ b/pkgs/by-name/bl/blink-electron/package.nix
@@ -0,0 +1,153 @@
+{
+  lib,
+  stdenv,
+  fetchFromGitHub,
+  fetchYarnDeps,
+  copyDesktopItems,
+  electron,
+  fixup-yarn-lock,
+  imagemagick,
+  makeDesktopItem,
+  node-gyp-build,
+  nodejs,
+  writableTmpDirAsHomeHook,
+  yarnBuildHook,
+  yarnConfigHook,
+  yarnInstallHook,
+  nix-update-script,
+}:
+
+stdenv.mkDerivation (finalAttrs: {
+  pname = "blink-electron";
+  version = "4.2.0";
+
+  strictDeps = true;
+  __structuredAttrs = true;
+
+  src = fetchFromGitHub {
+    owner = "AGProjects";
+    repo = "sylk-webrtc";
+    tag = finalAttrs.version;
+    hash = "sha256-GWvjWUEiGfDh3j5JjRCNCu34aRcl5+hmtqOsw2A1NyI=";
+  };
+
+  yarnOfflineCache = fetchYarnDeps {
+    yarnLock = finalAttrs.src + "/yarn.lock";
+    hash = "sha256-I8MfDCgdh88EqTD5JA9k0bMqMzdq7O/sbff+1W9EsJ8=";
+  };
+
+  # required for electron
+  passthru.appOfflineCache = fetchYarnDeps {
+    yarnLock = finalAttrs.src + "/app/yarn.lock";
+    hash = "sha256-8ZdQTsLBuEIaJxEGH58aTROpRd9NCNGUyhcG+HJVz1Q=";
+  };
+
+  outputs = [
+    "out"
+    "deps"
+    "electronDeps"
+  ];
+
+  nativeBuildInputs = [
+    copyDesktopItems
+    fixup-yarn-lock
+    imagemagick
+    node-gyp-build
+    nodejs # needed for executing package.json scripts
+    writableTmpDirAsHomeHook
+    yarnBuildHook
+    yarnConfigHook
+    yarnInstallHook
+  ];
+
+  postPatch = ''
+    # Skip building the macOS CoreLocation helper binary (requires xcrun swiftc from Xcode CLI tools).
+    # So Blink cannot query device geolocation on macOS.
+    substituteInPlace build/build-location-helper.js \
+      --replace-fail "process.platform !== 'darwin'" "true"
+  '';
+
+  dontConfigure = true;
+  yarnBuildScript = "electron";
+
+  preBuild = ''
+    originalOfflineMirror=$(yarn config --offline get yarn-offline-mirror)
+
+    installDeps() {
+      local cache="$1"
+      local output="$2"
+      fixup-yarn-lock yarn.lock
+      yarn config --offline set yarn-offline-mirror "$cache"
+      yarn install --offline --frozen-lockfile --ignore-engines --ignore-scripts
+      patchShebangs node_modules/
+      mkdir -p $output
+      cp -R node_modules $output
+    }
+
+    installDeps $yarnOfflineCache $deps
+
+    pushd app
+    installDeps ${finalAttrs.passthru.appOfflineCache} $electronDeps
+    popd
+
+    yarn config --offline set yarn-offline-mirror $originalOfflineMirror
+  '';
+
+  postFixup = ''
+    mkdir -p $out/share
+    mv $out/lib/node_modules/Blink $out/share/Blink
+
+    rm -rf $out/lib
+    rm -rf $out/share/Blink/.parcel-cache
+    rm -rf $out/share/Blink/node_modules
+
+    ln -s $electronDeps/node_modules $out/share/Blink/app/node_modules
+    ln -s $deps/node_modules $out/share/Blink/node_modules
+
+    makeWrapper ${lib.getExe electron} $out/bin/blink \
+      --add-flags $out/share/Blink/app \
+      --inherit-argv0
+
+    # Convert the .ico file to PNGs, which are used by the desktop file
+    for size in 16 24 32 48 64 128 256; do
+      mkdir -p $out/share/icons/hicolor/"$size"x"$size"/apps
+      magick "$out/share/Blink/build/icon.ico" -delete 1--1 \
+        -background none \
+        -thumbnail "$size"x"$size" \
+        $out/share/icons/hicolor/"$size"x"$size"/apps/blink-electron.png
+    done;
+
+    # keep old alias
+    ln -s $out/bin/blink $out/bin/sylk
+  '';
+
+  desktopItems = [
+    (makeDesktopItem {
+      name = "blink";
+      exec = "blink";
+      desktopName = "Blink";
+      comment = "WebRTC client";
+      icon = "blink-electron";
+      startupWMClass = "Blink";
+      terminal = false;
+      categories = [
+        "Audio"
+        "Video"
+        "AudioVideo"
+      ];
+    })
+  ];
+
+  passthru.updateScript = nix-update-script { extraArgs = [ "--subpackage=appOfflineCache" ]; };
+
+  meta = {
+    description = "Desktop client for SylkServer, a multiparty conferencing tool";
+    homepage = "https://sylkserver.com/";
+    license = lib.licenses.agpl3Plus;
+    changelog = "https://github.com/AGProjects/sylk-webrtc/blob/${finalAttrs.src.rev}/changelog.txt";
+    mainProgram = "blink";
+    maintainers = with lib.maintainers; [ zimbatm ];
+    teams = with lib.teams; [ ngi ];
+    platforms = electron.meta.platforms;
+  };
+})
diff --git a/pkgs/by-name/sy/sylk/package.nix b/pkgs/by-name/sy/sylk/package.nix
deleted file mode 100644
index f5f9e6ea1e57..000000000000
--- a/pkgs/by-name/sy/sylk/package.nix
+++ /dev/null
@@ -1,150 +0,0 @@
-{
-  lib,
-  stdenv,
-  fetchFromGitHub,
-  fetchYarnDeps,
-  copyDesktopItems,
-  electron,
-  fixup-yarn-lock,
-  imagemagick,
-  makeDesktopItem,
-  node-gyp-build,
-  nodejs,
-  writableTmpDirAsHomeHook,
-  yarnBuildHook,
-  yarnConfigHook,
-  yarnInstallHook,
-  nix-update-script,
-}:
-
-stdenv.mkDerivation (finalAttrs: {
-  pname = "sylk";
-  version = "4.2.0";
-
-  src = fetchFromGitHub {
-    owner = "AGProjects";
-    repo = "sylk-webrtc";
-    tag = finalAttrs.version;
-    hash = "sha256-GWvjWUEiGfDh3j5JjRCNCu34aRcl5+hmtqOsw2A1NyI=";
-  };
-
-  yarnOfflineCache = fetchYarnDeps {
-    yarnLock = finalAttrs.src + "/yarn.lock";
-    hash = "sha256-I8MfDCgdh88EqTD5JA9k0bMqMzdq7O/sbff+1W9EsJ8=";
-  };
-
-  # required for electron
-  passthru.appOfflineCache = fetchYarnDeps {
-    yarnLock = finalAttrs.src + "/app/yarn.lock";
-    hash = "sha256-8ZdQTsLBuEIaJxEGH58aTROpRd9NCNGUyhcG+HJVz1Q=";
-  };
-
-  outputs = [
-    "out"
-    "deps"
-    "electronDeps"
-  ];
-
-  nativeBuildInputs = [
-    copyDesktopItems
-    fixup-yarn-lock
-    imagemagick
-    node-gyp-build
-    nodejs # needed for executing package.json scripts
-    writableTmpDirAsHomeHook
-    yarnBuildHook
-    yarnConfigHook
-    yarnInstallHook
-  ];
-
-  postPatch = ''
-    # Skip building the macOS CoreLocation helper binary (requires xcrun swiftc from Xcode CLI tools).
-    # So Blink cannot query device geolocation on macOS.
-    substituteInPlace build/build-location-helper.js \
-      --replace-fail "process.platform !== 'darwin'" "true"
-  '';
-
-  dontConfigure = true;
-  yarnBuildScript = "electron";
-
-  preBuild = ''
-    originalOfflineMirror=$(yarn config --offline get yarn-offline-mirror)
-
-    installDeps() {
-      local cache="$1"
-      local output="$2"
-      fixup-yarn-lock yarn.lock
-      yarn config --offline set yarn-offline-mirror "$cache"
-      yarn install --offline --frozen-lockfile --ignore-engines --ignore-scripts
-      patchShebangs node_modules/
-      mkdir -p $output
-      cp -R node_modules $output
-    }
-
-    installDeps $yarnOfflineCache $deps
-
-    pushd app
-    installDeps ${finalAttrs.passthru.appOfflineCache} $electronDeps
-    popd
-
-    yarn config --offline set yarn-offline-mirror $originalOfflineMirror
-  '';
-
-  postFixup = ''
-    mkdir -p $out/share
-    mv $out/lib/node_modules/Blink $out/share/Blink
-
-    rm -rf $out/lib
-    rm -rf $out/share/Blink/.parcel-cache
-    rm -rf $out/share/Blink/node_modules
-
-    ln -s $electronDeps/node_modules $out/share/Blink/app/node_modules
-    ln -s $deps/node_modules $out/share/Blink/node_modules
-
-    makeWrapper ${lib.getExe electron} $out/bin/blink \
-      --add-flags $out/share/Blink/app \
-      --inherit-argv0
-
-    # Convert the .ico file to PNGs, which are used by the desktop file
-    for size in 16 24 32 48 64 128 256; do
-      mkdir -p $out/share/icons/hicolor/"$size"x"$size"/apps
-      magick "$out/share/Blink/build/icon.ico" -delete 1--1 \
-        -background none \
-        -thumbnail "$size"x"$size" \
-        $out/share/icons/hicolor/"$size"x"$size"/apps/blink-electron.png
-    done;
-
-    # keep old alias
-    ln -s $out/bin/blink $out/bin/sylk
-  '';
-
-  desktopItems = [
-    (makeDesktopItem {
-      name = "blink";
-      exec = "blink";
-      desktopName = "Blink";
-      comment = "WebRTC client";
-      icon = "blink-electron";
-      startupWMClass = "Blink";
-      terminal = false;
-      categories = [
-        "Audio"
-        "Video"
-        "AudioVideo"
-      ];
-    })
-  ];
-
-  passthru.updateScript = nix-update-script { extraArgs = [ "--subpackage=appOfflineCache" ]; };
-
-  meta = {
-    description = "Desktop client for SylkServer, a multiparty conferencing tool";
-    homepage = "https://sylkserver.com/";
-    license = lib.licenses.agpl3Plus;
-    changelog = "https://github.com/AGProjects/sylk-webrtc/blob/${finalAttrs.src.rev}/changelog.txt";
-    mainProgram = "blink";
-    maintainers = with lib.maintainers; [ zimbatm ];
-    teams = with lib.teams; [ ngi ];
-    platforms = electron.meta.platforms;
-  };
-})
diff --git a/pkgs/top-level/aliases.nix b/pkgs/top-level/aliases.nix
index 1beda39176f1..09eaadae79db 100644
--- a/pkgs/top-level/aliases.nix
+++ b/pkgs/top-level/aliases.nix
@@ -2658,6 +2658,7 @@ mapAliases {
   swiPrologWithGui = throw "'swiPrologWithGui' has been renamed to/replaced by 'swi-prolog-gui'"; # Converted to throw 2025-10-27
   swww = warnAlias "'swww' has been renamed to 'awww'" awww; # Added 2026-03-22
   Sylk = throw "'Sylk' has been renamed to/replaced by 'sylk'"; # Converted to throw 2025-10-27
+  sylk = warnAlias "'sylk' has been renamed to 'blink-electron'" blink-electron; # Added 2026-11-16
   sylpheed = throw "'sylpheed' has been removed because it is broken and unmaintained, please use 'claws-mail' instead"; # Added 2026-04-22
   symbiyosys = throw "'symbiyosys' has been renamed to/replaced by 'sby'"; # Converted to throw 2025-10-27
   syn2mas = throw "'syn2mas' has been removed. It has been integrated into the main matrix-authentication-service CLI as a subcommand: 'mas-cli syn2mas'."; # Added 2025-07-07
