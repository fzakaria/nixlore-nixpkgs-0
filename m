From: "Moraxyc" <i@qaq.li>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/7] folia-major: refactor electron packaging
Date: Sat, 31 Oct 2026 20:47:38 +0000
Message-ID: <581532.patch.26915a48f514@nixpkgs.nixlore.dev>
In-Reply-To: <581532@nixpkgs.nixlore.dev>
References: <581532@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/581532/commits/26915a48f5147ac03294624b0613bd8e21dbff22
X-GitHub-Login: Moraxyc
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Assisted-by: Claude Opus 5.5
---
 pkgs/by-name/fo/folia-major/package.nix | 127 +++++++++++-------------
 1 file changed, 57 insertions(+), 70 deletions(-)

diff --git a/pkgs/by-name/fo/folia-major/package.nix b/pkgs/by-name/fo/folia-major/package.nix
index 6b9e4888fb2f..eec745c2fb87 100644
--- a/pkgs/by-name/fo/folia-major/package.nix
+++ b/pkgs/by-name/fo/folia-major/package.nix
@@ -1,6 +1,6 @@
 {
   lib,
-  stdenvNoCC,
+  stdenv,
   buildNpmPackage,
   fetchFromGitHub,
   jq,
@@ -8,19 +8,21 @@
   makeWrapper,
   electron,
   ffmpeg_8,
-  copyDesktopItems,
-  makeDesktopItem,
   nix-update-script,
 }:
 
 let
   resourcesDir =
-    if stdenvNoCC.hostPlatform.isDarwin then
+    if stdenv.hostPlatform.isDarwin then
       "$out/Applications/Folia.app/Contents/Resources"
     else
       "$out/share/folia-major/resources";
-in
 
+  inherit (stdenv.hostPlatform.node) arch platform;
+
+  # electron-builder's ${os}-${arch}, used by extraResources in package.json
+  platformDir = "${if stdenv.hostPlatform.isDarwin then "mac" else platform}-${arch}";
+in
 buildNpmPackage (finalAttrs: {
   pname = "folia-major";
   version = "0.7.15";
@@ -38,9 +40,10 @@ buildNpmPackage (finalAttrs: {
   npmDepsHash = "sha256-7SXUneDyMmqMzyEI/oXTGVD4FOq1pQf/aSS995fz9oU=";
 
   nativeBuildInputs = [
+    jq
     makeWrapper
-    copyDesktopItems
-  ];
+  ]
+  ++ lib.optionals stdenv.hostPlatform.isDarwin [ imagemagick ];
 
   env = {
     ELECTRON_SKIP_BINARY_DOWNLOAD = "1";
@@ -48,89 +51,73 @@ buildNpmPackage (finalAttrs: {
     ELECTRON = "true";
   };
 
-  # workaround for https://github.com/electron/electron/issues/31121
   postPatch = ''
-    substituteInPlace electron/main.cjs \
-      --replace-fail "process.resourcesPath" "'${resourcesDir}'"
-
     substituteInPlace vite.config.ts \
       --replace-fail "git rev-parse --short HEAD" "echo unknown" \
       --replace-fail "git rev-parse --abbrev-ref HEAD" "echo main"
-
-    cat <<< $(${lib.getExe jq} 'del(.build.beforePack)' ./package.json) > ./package.json
-    cat <<< $(${lib.getExe jq} 'del(.build.generateUpdatesFilesForAllChannels)' ./package.json) > ./package.json
-
-    ${lib.optionalString stdenvNoCC.hostPlatform.isDarwin ''
-      ${lib.getExe imagemagick} build/icon.png build/icon.icns
-      cat <<< $(${lib.getExe jq} '.build.mac.icon = "build/icon.icns"' ./package.json) > ./package.json
-    ''}
+  ''
+  + lib.optionalString stdenv.hostPlatform.isLinux ''
+    # workaround for https://github.com/electron/electron/issues/31121
+    substituteInPlace electron/main.cjs \
+      --replace-fail "process.resourcesPath" "'${resourcesDir}'"
   '';
 
-  buildPhase = ''
-    runHook preBuild
-
-    npm run build
+  # beforePack downloads ffmpeg; stage it here instead
+  preBuild = ''
+    jq 'del(.build.beforePack, .build.generateUpdatesFilesForAllChannels)' package.json > package.json.tmp
+    mv package.json.tmp package.json
+  ''
+  + lib.optionalString stdenv.hostPlatform.isDarwin ''
+    # afterPack verifies a Koffi copy that only beforePack downloads
+    jq 'del(.build.afterPack) | .build.mac.icon = "build/icon.icns"' package.json > package.json.tmp
+    mv package.json.tmp package.json
+    magick build/icon.png build/icon.icns
+  ''
+  + ''
+    mkdir -p build/ffmpeg/${platformDir}
+    ln -s ${lib.getExe' ffmpeg_8 "ffmpeg"} build/ffmpeg/${platformDir}/ffmpeg
+  '';
 
+  postBuild = ''
     cp -r ${electron.dist} electron-dist
     chmod -R u+w electron-dist
+
     npm exec electron-builder -- \
       --dir \
       -c.electronDist=electron-dist \
       -c.electronVersion=${electron.version} \
-      -c.mac.identity=null
-
-    runHook postBuild
+      -c.npmRebuild=false \
+      ${lib.optionalString stdenv.hostPlatform.isDarwin "-c.mac.identity=null"}
   '';
 
   installPhase = ''
     runHook preInstall
-
-    ${
-      if stdenvNoCC.hostPlatform.isDarwin then
-        ''
-          mkdir -p $out/{Applications,bin}
-          cp -r release/mac*/Folia.app $out/Applications
-          makeWrapper $out/Applications/Folia.app/Contents/MacOS/Folia $out/bin/folia-major
-        ''
-      else
-        ''
-          mkdir -p $out/share/folia-major
-          cp -r release/*-unpacked/{locales,resources{,.pak}} $out/share/folia-major/
-
-          install -D build/icon.png $out/share/icons/hicolor/512x512/apps/folia-major.png
-
-          makeWrapper '${lib.getExe electron}' $out/bin/folia-major \
-            --add-flags $out/share/folia-major/resources/app.asar \
-            --add-flags "\''${NIXOS_OZONE_WL:+\''${WAYLAND_DISPLAY:+--ozone-platform-hint=auto --enable-features=WaylandWindowDecorations --enable-wayland-ime=true --wayland-text-input-version=3}}" \
-            --set-default ELECTRON_FORCE_IS_PACKAGED 1 \
-            --set-default ELECTRON_IS_DEV 0 \
-            --inherit-argv0
-        ''
-    }
-
-    mkdir -p ${resourcesDir}/ffmpeg-audio
-    ln -s ${lib.getExe' ffmpeg_8 "ffmpeg"} ${resourcesDir}/ffmpeg-audio/ffmpeg
-
+  ''
+  + lib.optionalString stdenv.hostPlatform.isDarwin ''
+    mkdir -p $out/{Applications,bin}
+    cp -r release/mac*/Folia.app $out/Applications
+    makeWrapper $out/Applications/Folia.app/Contents/MacOS/Folia $out/bin/folia-major
+  ''
+  + lib.optionalString stdenv.hostPlatform.isLinux ''
+    mkdir -p $out/share/folia-major
+    cp -r release/*-unpacked/resources $out/share/folia-major/
+
+    install -Dm644 build/icon.png $out/share/icons/hicolor/512x512/apps/folia-major.png
+    install -Dm644 packaging/linux/folia-major.desktop -t $out/share/applications
+    substituteInPlace $out/share/applications/folia-major.desktop \
+      --replace-fail "__APP_PATH__" "folia-major" \
+      --replace-fail "__ICON_PATH__" "folia-major"
+
+    makeWrapper ${lib.getExe electron} $out/bin/folia-major \
+      --add-flags $out/share/folia-major/resources/app.asar \
+      --add-flags "\''${NIXOS_OZONE_WL:+\''${WAYLAND_DISPLAY:+--ozone-platform-hint=auto --enable-features=WaylandWindowDecorations --enable-wayland-ime=true --wayland-text-input-version=3}}" \
+      --set-default ELECTRON_FORCE_IS_PACKAGED 1 \
+      --inherit-argv0
+  ''
+  + ''
     runHook postInstall
   '';
 
-  desktopItems = [
-    (makeDesktopItem {
-      name = "folia-major";
-      desktopName = "Folia";
-      exec = "folia-major";
-      terminal = false;
-      type = "Application";
-      icon = "folia-major";
-      startupWMClass = "folia";
-      comment = "Lyrics Reimagine";
-      categories = [
-        "AudioVideo"
-        "Player"
-      ];
-    })
-  ];
-
   passthru.updateScript = nix-update-script { extraArgs = [ "--use-github-releases" ]; };
 
   meta = {
