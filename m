From: "Adam C. Stephens" <adam@valkor.net>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] paseo-desktop: init at 0.11.2
Date: Mon, 12 Oct 2026 18:47:56 +0000
Message-ID: <573312.patch.ab3ab6986d1b@nixpkgs.nixlore.dev>
In-Reply-To: <573312@nixpkgs.nixlore.dev>
References: <573312@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/573312/commits/ab3ab6986d1b9932c6d53b231004ca4b7574158b
X-GitHub-Login: adamcstephens
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Assisted-By: OpenAI GPT-6.1 Sol high in omp/18.8.9
---
 pkgs/by-name/pa/paseo-desktop/package.nix |   1 +
 pkgs/by-name/pa/paseo/desktop.nix         | 164 ++++++++++++++++++++++
 pkgs/by-name/pa/paseo/package.nix         |  14 +-
 3 files changed, 178 insertions(+), 1 deletion(-)
 create mode 100644 pkgs/by-name/pa/paseo-desktop/package.nix
 create mode 100644 pkgs/by-name/pa/paseo/desktop.nix

diff --git a/pkgs/by-name/pa/paseo-desktop/package.nix b/pkgs/by-name/pa/paseo-desktop/package.nix
new file mode 100644
index 000000000000..e7c842a12916
--- /dev/null
+++ b/pkgs/by-name/pa/paseo-desktop/package.nix
@@ -0,0 +1 @@
+{ paseo }: paseo.passthru.desktop
diff --git a/pkgs/by-name/pa/paseo/desktop.nix b/pkgs/by-name/pa/paseo/desktop.nix
new file mode 100644
index 000000000000..2c69c94a0c64
--- /dev/null
+++ b/pkgs/by-name/pa/paseo/desktop.nix
@@ -0,0 +1,164 @@
+{
+  meta,
+  nodejs,
+  npmDeps,
+  src,
+  version,
+
+  autoPatchelfHook,
+  buildNpmPackage,
+  copyDesktopItems,
+  electron_44,
+  lib,
+  libuv,
+  makeDesktopItem,
+  makeWrapper,
+  python3,
+  stdenv,
+}:
+
+let
+  electron = electron_44;
+in
+buildNpmPackage {
+  pname = "paseo-desktop";
+  inherit
+    version
+    src
+    nodejs
+    npmDeps
+    ;
+
+  __structuredAttrs = true;
+  strictDeps = true;
+
+  npmRebuildFlags = [ "--ignore-scripts" ];
+
+  nativeBuildInputs = [
+    makeWrapper
+    python3
+  ]
+  ++ lib.optionals stdenv.hostPlatform.isLinux [
+    autoPatchelfHook
+    copyDesktopItems
+  ];
+
+  buildInputs = lib.optionals stdenv.hostPlatform.isLinux [
+    libuv
+    stdenv.cc.cc.lib
+  ];
+
+  env = {
+    CI = "1";
+    EXPO_NO_TELEMETRY = "1";
+    ELECTRON_SKIP_BINARY_DOWNLOAD = "1";
+  };
+
+  postPatch = ''
+    substituteInPlace packages/desktop/src/features/auto-updater.ts \
+      --replace-fail 'isPackaged: () => app.isPackaged,' 'isPackaged: () => false,'
+  '';
+
+  dontNpmBuild = true;
+
+  buildPhase = ''
+    runHook preBuild
+
+    npm_config_build_from_source=true npm_config_nodedir=${nodejs} \
+      npm rebuild node-pty --workspace @getpaseo/server
+
+    npm run build:server
+    npm run build --workspace @getpaseo/expo-two-way-audio
+    (
+      cd packages/app
+      PASEO_WEB_PLATFORM=electron npm exec -- expo export --platform web
+    )
+    npm run build:main --workspace @getpaseo/desktop
+  ''
+  + lib.optionalString stdenv.hostPlatform.isDarwin ''
+    cp --recursive ${electron.dist} electron-dist
+    chmod --recursive u+w electron-dist
+    electron_dist="$PWD/electron-dist"
+
+    (
+      cd packages/desktop
+      CSC_IDENTITY_AUTO_DISCOVERY=false npm exec -- electron-builder \
+        --config electron-builder.yml \
+        --dir \
+        --mac \
+        --publish never \
+        --config.electronDist="$electron_dist" \
+        --config.electronVersion=${electron.version} \
+        --config.buildVersion=${version} \
+        --config.mac.identity=null \
+        --config.mac.hardenedRuntime=false \
+        --config.mac.notarize=false
+    )
+  ''
+  + ''
+    runHook postBuild
+  '';
+
+  installPhase = ''
+    runHook preInstall
+
+    mkdir --parents $out/bin
+  ''
+  + lib.optionalString stdenv.hostPlatform.isLinux ''
+    mkdir --parents $out/share/paseo-desktop
+    PASEO_TRACE_DESKTOP=1 node scripts/trace-daemon.mjs > desktop-files.txt
+
+    while IFS= read -r path; do
+      mkdir --parents "$out/share/paseo-desktop/$(dirname "$path")"
+      cp --archive "$path" "$out/share/paseo-desktop/$path"
+    done < desktop-files.txt
+
+    patchShebangs --build $out/share/paseo-desktop
+    cp package.json $out/share/paseo-desktop/
+    mkdir --parents $out/share/paseo-desktop/packages/app
+    cp --archive packages/app/dist $out/share/paseo-desktop/packages/app/
+
+    mkdir --parents $out/share/icons/hicolor/512x512/apps
+    install --mode=644 packages/desktop/assets/icon.png \
+      $out/share/icons/hicolor/512x512/apps/paseo-desktop.png
+
+    mkdir --parents $out/share/paseo-desktop/electron-app
+    printf '%s\n' '{ "name": "paseo-desktop", "version": "${version}", "main": "index.js" }' \
+      > $out/share/paseo-desktop/electron-app/package.json
+    printf '%s\n' 'require("../packages/desktop/dist/main.js");' \
+      > $out/share/paseo-desktop/electron-app/index.js
+
+    makeWrapper ${lib.getExe electron} $out/bin/paseo-desktop \
+      --add-flags "$out/share/paseo-desktop/electron-app" \
+      --add-flags "--class=paseo-desktop" \
+      --set EXPO_DEV_URL "paseo://app/" \
+      --set CHROME_DESKTOP "paseo-desktop.desktop"
+  ''
+  + lib.optionalString stdenv.hostPlatform.isDarwin ''
+    mkdir --parents $out/Applications
+    cp --recursive packages/desktop/release/mac*/Paseo.app $out/Applications/
+    makeWrapper $out/Applications/Paseo.app/Contents/MacOS/Paseo $out/bin/paseo-desktop
+  ''
+  + ''
+    runHook postInstall
+  '';
+
+  desktopItems = lib.optionals stdenv.hostPlatform.isLinux [
+    (makeDesktopItem {
+      name = "paseo-desktop";
+      desktopName = "Paseo";
+      genericName = "AI Coding Agents";
+      comment = meta.description;
+      exec = "paseo-desktop %u";
+      icon = "paseo-desktop";
+      categories = [ "Development" ];
+      mimeTypes = [ "x-scheme-handler/paseo" ];
+      startupWMClass = "Paseo";
+    })
+  ];
+
+  meta = meta // {
+    description = "Desktop app for orchestrating multiple coding agents";
+    mainProgram = "paseo-desktop";
+  };
+}
diff --git a/pkgs/by-name/pa/paseo/package.nix b/pkgs/by-name/pa/paseo/package.nix
index 727f12f151bf..30977726c312 100644
--- a/pkgs/by-name/pa/paseo/package.nix
+++ b/pkgs/by-name/pa/paseo/package.nix
@@ -1,6 +1,7 @@
 {
   autoPatchelfHook,
   buildNpmPackage,
+  callPackage,
   fetchFromGitHub,
   lib,
   libuv,
@@ -98,7 +99,18 @@ buildNpmPackage (finalAttrs: {
     runHook postInstall
   '';
 
-  passthru.updateScript = nix-update-script { };
+  passthru = {
+    desktop = callPackage ./desktop.nix {
+      inherit (finalAttrs)
+        meta
+        nodejs
+        npmDeps
+        src
+        version
+        ;
+    };
+    updateScript = nix-update-script { };
+  };
 
   meta = {
     description = "Orchestrate multiple coding agents from desktop and mobile";
