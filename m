From: "Darren Rambaud" <225436867+debtquity@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/2] zulip: add support for darwin
Date: Fri, 13 Nov 2026 01:05:18 +0000
Message-ID: <587454.patch.0f5f135a8bea@nixpkgs.nixlore.dev>
In-Reply-To: <587454@nixpkgs.nixlore.dev>
References: <587454@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/587454/commits/0f5f135a8bea0b19c6f8db09a80e7381325b1c5f
X-GitHub-Login: debtquity
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

* update installPhase to copy distributable to $out and wrap bundled
  executable to $out/bin/zulip so `nix run nixpkgs#zulip` works
* `cacert` fixes `unable to get local issuer certificate` issue
* for macos builds, electron-builder will attempt to fetch ext dep from
  github.com, `icons-bundle.tar.gz`. It previously works on a local
  build of derivation, and only fails when using _remote_ nix builder
  such as `nixpkgs-review-gha`:
    ```
    getaddrinfo ENOTFOUND github.com  failedTask=build stackTrace=RequestError: getaddrinfo ENOTFOUND github.com
    ```
  Prefetch this dependency with `fetchzip` and reference the toolset via
  env var, `ELECTRON_BUILDER_ICONS_TOOLSET_DIR` to fix this issue
* the `iconToolset` needs to be read/writable, else encounter:
  ```
  spawn EPERM     failedTask=build stackTrace=Error: spawn EPERM
  ```
  but after making a copy from `/nix/store/...` into local build
  directory, encountered a new error:
  ```
  ReferenceError: require is not defined in ES module scope, you can use import instead
  ```
  This appears to be caused by node running in context of build
  directory and inferring the `package.json` of project. Thus, need to
  add override via ephemeral `package.json` to indicate the icon toolset
  bundle is a set of common js scripts.
* skip app signing by setting `mac.identity` to null to fix:
  ```
  spawn EPERM     failedTask=build stackTrace=Error: spawn EPERM
  ...
  at MacPackager.doSignAfterPack (/nix/build/nix-6683-2305561434/source/node_modules/.pnpm/app-builder-lib@26.18.0_dmg-builder@26.18.0_electron-builder-squirrel-windows@26.18.0_supports-color@10.2.2/node_modules/app-builder-lib/src/platformPackager.ts:446:21)
  ```

Supersedes: #558123
---
 pkgs/by-name/zu/zulip/package.nix | 44 ++++++++++++++++++++++++++-----
 1 file changed, 37 insertions(+), 7 deletions(-)

diff --git a/pkgs/by-name/zu/zulip/package.nix b/pkgs/by-name/zu/zulip/package.nix
index cc3ae0452e6e..3356d3cc2297 100644
--- a/pkgs/by-name/zu/zulip/package.nix
+++ b/pkgs/by-name/zu/zulip/package.nix
@@ -3,11 +3,13 @@
   lib,
   fetchFromGitHub,
   fetchPnpmDeps,
+  fetchzip,
   nodejs,
   pnpm_12,
   pnpmConfigHook,
   python3,
   electron_45,
+  cacert,
   makeDesktopItem,
   makeBinaryWrapper,
   copyDesktopItems,
@@ -16,6 +18,12 @@
 let
   electron = electron_45;
   pnpm = pnpm_12;
+
+  iconsToolset = fetchzip {
+    url = "https://github.com/electron-userland/electron-builder-binaries/releases/download/icons@1.2.3/icons-bundle.tar.gz";
+    hash = "sha256-onqiTAO2NU+obW43RdqUOyR45PqqRFelOborKng0TCs=";
+  };
+  iconsToolsetDir = "icons-toolset";
 in
 stdenv.mkDerivation (finalAttrs: {
   pname = "zulip";
@@ -38,6 +46,10 @@ stdenv.mkDerivation (finalAttrs: {
     hash = "sha256-7U26LEHueQzNURp8sQuHwzc7zHD0mNXMCxPTeMf0s4Y=";
   };
 
+  buildInputs = lib.optionals stdenv.hostPlatform.isDarwin [
+    cacert
+  ];
+
   nativeBuildInputs = [
     nodejs
     pnpm
@@ -50,11 +62,23 @@ stdenv.mkDerivation (finalAttrs: {
   buildPhase = ''
     runHook preBuild
 
+    cp -r ${electron.dist} electron-dist
+    ${lib.optionalString stdenv.hostPlatform.isDarwin ''
+      # on darwin, `electron-dist` and `iconsToolsetDir` needs to be read/writable else encounter `EACCES: permission denied, open ...`
+      chmod -R u+w electron-dist
+
+      cp -r ${iconsToolset} ${iconsToolsetDir}
+      chmod -R u+rw ${iconsToolsetDir}
+      echo '{"type":"commonjs"}' >> ${iconsToolsetDir}/package.json
+    ''}
+
     pnpm exec electron-vite build
+    ${lib.optionalString stdenv.hostPlatform.isDarwin ''ELECTRON_BUILDER_ICONS_TOOLSET_DIR=$(readlink --canonicalize ${iconsToolsetDir}) \''}
     npm_package_config_node_gyp_nodedir=${electron.headers} \
       pnpm exec electron-builder --dir \
-      -c.electronDist=${electron.dist} \
-      -c.electronVersion=${electron.version}
+      -c.electronDist=electron-dist \
+      -c.electronVersion=${electron.version} \
+      ${lib.optionalString stdenv.hostPlatform.isDarwin "-c.mac.identity=null"}
 
     runHook postBuild
   '';
@@ -63,14 +87,20 @@ stdenv.mkDerivation (finalAttrs: {
     runHook preInstall
 
     mkdir -p "$out/share/lib/zulip"
-    cp -r dist/*-unpacked/resources/app.asar* "$out/share/lib/zulip/"
-
     install -m 444 -D app/resources/zulip.png $out/share/icons/hicolor/512x512/apps/zulip.png
-
+  ''
+  + lib.optionalString stdenv.hostPlatform.isLinux ''
+    cp -r dist/*-unpacked/resources/app.asar* "$out/share/lib/zulip/"
     makeBinaryWrapper '${lib.getExe electron}' "$out/bin/zulip" \
       --add-flags "$out/share/lib/zulip/app.asar" \
       --inherit-argv0
-
+  ''
+  + lib.optionalString stdenv.hostPlatform.isDarwin ''
+    mkdir -p $out/Applications
+    cp -r dist/mac*/Zulip.app $out/Applications
+    makeBinaryWrapper "$out/Applications/Zulip.app/Contents/MacOS/Zulip" "$out/bin/zulip"
+  ''
+  + ''
     runHook postInstall
   '';
 
@@ -99,7 +129,7 @@ stdenv.mkDerivation (finalAttrs: {
     changelog = "https://github.com/zulip/zulip-desktop/blob/v${finalAttrs.version}/changelog.md";
     license = lib.licenses.asl20;
     maintainers = with lib.maintainers; [ andersk ];
-    platforms = lib.platforms.linux;
+    platforms = lib.platforms.unix;
     mainProgram = "zulip";
   };
 })
