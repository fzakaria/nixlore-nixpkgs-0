From: "Ulysses Zhan" <UlyssesZhan@gmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] z-library-desktop: 3.2.1 -> 3.3.2
Date: Thu, 03 Dec 2026 08:06:51 +0000
Message-ID: <596957.patch.760ed2a8d81f@nixpkgs.nixlore.dev>
In-Reply-To: <596957@nixpkgs.nixlore.dev>
References: <596957@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/596957/commits/760ed2a8d81fab0928e45655b6b0744368a87582
X-GitHub-Login: UlyssesZh
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Signed-off-by: Ulysses Zhan <UlyssesZhan@gmail.com>
---
 pkgs/by-name/z-/z-library-desktop/Info.plist  | 91 ------------------
 pkgs/by-name/z-/z-library-desktop/package.nix | 94 ++++++++++++++-----
 2 files changed, 68 insertions(+), 117 deletions(-)
 delete mode 100644 pkgs/by-name/z-/z-library-desktop/Info.plist

diff --git a/pkgs/by-name/z-/z-library-desktop/Info.plist b/pkgs/by-name/z-/z-library-desktop/Info.plist
deleted file mode 100644
index be7a0239b65e..000000000000
--- a/pkgs/by-name/z-/z-library-desktop/Info.plist
+++ /dev/null
@@ -1,91 +0,0 @@
-<?xml version="1.0" encoding="UTF-8"?>
-<!DOCTYPE plist PUBLIC "-//Apple//DTD PLIST 1.0//EN" "http://www.apple.com/DTDs/PropertyList-1.0.dtd">
-<plist version="1.0">
-  <dict>
-    <key>CFBundleDisplayName</key>
-    <string>Z-Library</string>
-    <key>CFBundleExecutable</key>
-    <string>Z-Library</string>
-    <key>CFBundleIconFile</key>
-    <string>icon.icns</string>
-    <key>CFBundleIdentifier</key>
-    <string>zlibrary</string>
-    <key>CFBundleInfoDictionaryVersion</key>
-    <string>6.0</string>
-    <key>CFBundleName</key>
-    <string>Z-Library</string>
-    <key>CFBundlePackageType</key>
-    <string>APPL</string>
-    <key>CFBundleShortVersionString</key>
-    <string>@version@</string>
-    <key>CFBundleVersion</key>
-    <string>@version@</string>
-    <key>LSApplicationCategoryType</key>
-    <string>public.app-category.developer-tools</string>
-    <key>LSEnvironment</key>
-    <dict>
-      <key>MallocNanoZone</key>
-      <string>0</string>
-    </dict>
-    <key>LSMinimumSystemVersion</key>
-    <string>10.13</string>
-    <key>NSAppTransportSecurity</key>
-    <dict>
-      <key>NSAllowsArbitraryLoads</key>
-      <true/>
-      <key>NSAllowsLocalNetworking</key>
-      <true/>
-      <key>NSExceptionDomains</key>
-      <dict>
-        <key>127.0.0.1</key>
-        <dict>
-          <key>NSIncludesSubdomains</key>
-          <false/>
-          <key>NSTemporaryExceptionAllowsInsecureHTTPLoads</key>
-          <true/>
-          <key>NSTemporaryExceptionAllowsInsecureHTTPSLoads</key>
-          <false/>
-          <key>NSTemporaryExceptionMinimumTLSVersion</key>
-          <string>1.0</string>
-          <key>NSTemporaryExceptionRequiresForwardSecrecy</key>
-          <false/>
-        </dict>
-        <key>localhost</key>
-        <dict>
-          <key>NSIncludesSubdomains</key>
-          <false/>
-          <key>NSTemporaryExceptionAllowsInsecureHTTPLoads</key>
-          <true/>
-          <key>NSTemporaryExceptionAllowsInsecureHTTPSLoads</key>
-          <false/>
-          <key>NSTemporaryExceptionMinimumTLSVersion</key>
-          <string>1.0</string>
-          <key>NSTemporaryExceptionRequiresForwardSecrecy</key>
-          <false/>
-        </dict>
-      </dict>
-    </dict>
-    <key>NSBluetoothAlwaysUsageDescription</key>
-    <string>This app needs access to Bluetooth</string>
-    <key>NSBluetoothPeripheralUsageDescription</key>
-    <string>This app needs access to Bluetooth</string>
-    <key>NSCameraUsageDescription</key>
-    <string>This app needs access to the camera</string>
-    <key>NSHighResolutionCapable</key>
-    <true/>
-    <key>NSHumanReadableCopyright</key>
-    <string>Copyright © 2024 Deniz Terzi</string>
-    <key>NSMainNibFile</key>
-    <string>MainMenu</string>
-    <key>NSMicrophoneUsageDescription</key>
-    <string>This app needs access to the microphone</string>
-    <key>NSPrincipalClass</key>
-    <string>AtomApplication</string>
-    <key>NSQuitAlwaysKeepsWindows</key>
-    <false/>
-    <key>NSRequiresAquaSystemAppearance</key>
-    <false/>
-    <key>NSSupportsAutomaticGraphicsSwitching</key>
-    <true/>
-  </dict>
-</plist>
diff --git a/pkgs/by-name/z-/z-library-desktop/package.nix b/pkgs/by-name/z-/z-library-desktop/package.nix
index 0913c311ca74..c3021e352888 100644
--- a/pkgs/by-name/z-/z-library-desktop/package.nix
+++ b/pkgs/by-name/z-/z-library-desktop/package.nix
@@ -3,15 +3,13 @@
   stdenv,
   fetchurl,
   fetchFromGitHub,
+  buildNpmPackage,
   makeBinaryWrapper,
-  replaceVars,
+  desktopToDarwinBundle,
   dpkg,
   asar,
   electron,
   darwin,
-  libsecret,
-  pkg-config,
-  buildNpmPackage,
   removeReferencesTo,
   xcbuild,
   tor,
@@ -21,11 +19,11 @@
 
 stdenv.mkDerivation (finalAttrs: {
   pname = "z-library-desktop";
-  version = "3.2.1";
+  version = "3.3.2";
 
   src = fetchurl {
-    url = "https://web.archive.org/web/20260927191559/https://dln1.ncdn.ec/general-files/soft/desktop/Z-Library_3.2.1_amd64.deb";
-    hash = "sha256-1zmcFIoZWuKUgS4YhyYrsIYISEFD1diEqtNbZvs4lC4=";
+    url = "https://web.archive.org/web/20261205043345/https://s3proxy-alp.cdn-zlib.sk/swfs_second_public_files/soft/desktop/Z-Library_3.3.2_amd64.deb";
+    hash = "sha256-YvA9RvRbsbmrq0W6fiqAbI/HlAqzIDLADCMW8KiPtCg=";
   };
 
   nativeBuildInputs = [
@@ -33,7 +31,10 @@ stdenv.mkDerivation (finalAttrs: {
     makeBinaryWrapper
     asar
   ]
-  ++ lib.optional stdenv.hostPlatform.isDarwin darwin.autoSignDarwinBinariesHook;
+  ++ lib.optionals stdenv.hostPlatform.isDarwin [
+    darwin.autoSignDarwinBinariesHook
+    desktopToDarwinBundle
+  ];
 
   buildPhase = ''
     runHook preBuild
@@ -53,6 +54,8 @@ stdenv.mkDerivation (finalAttrs: {
     mkdir -p $phome/resources
     cp -r opt/Z-Library/resources/app $phome/resources
     app=$phome/resources/app
+    cp opt/Z-Library/resources/zstd.dict $app
+    cp ${finalAttrs.passthru.zstd-napi}/binding.node $app/node_modules/zstd-napi/build/Release/binding.node
 
     rm -rf $app/dist-electron/{configs,tor,xray}
 
@@ -62,14 +65,17 @@ stdenv.mkDerivation (finalAttrs: {
       --replace-fail 'path.join(process.resourcesPath, "proxies"' \
       'path.join(app.getAppPath(), "proxies"' \
       --replace-fail 'LD_PRELOAD: path.join(dirname, "./linux-64/libevent-2.1.so.7"),' \
-      '...process.env,'
+      '...process.env,' \
+      --replace-fail 'dirname = path.join(process.resourcesPath);' \
+      'dirname = app.getAppPath();'
 
+    mkdir -p $app/proxies/{torProxy/configs,xray-proxy/xray}
+    cp {opt/Z-Library/resources,$app}/proxies/torProxy/configs/torrc_template
+    cp -r {opt/Z-Library/resources,$app}/proxies/xray-proxy/xray/configs
     ${lib.optionalString stdenv.hostPlatform.isLinux ''
-      # Supports tor and xray on linux only, where binaries are searched in fixed dirs.
-      # Use shipped config files and nixpkgs packaged binaries.
-      mkdir -p $app/proxies/{torProxy/{configs,linux-64/pluggable_transports},xray-proxy/xray/linux-64}
-      cp {opt/Z-Library/resources,$app}/proxies/torProxy/configs/torrc_template
-      cp -r {opt/Z-Library/resources,$app}/proxies/xray-proxy/xray/configs
+      # tor and xray binaries are searched in fixed dirs
+      # on darwin the app always raises error; upstream distribution for macOS does not support Tor anyway
+      mkdir -p $app/proxies/{torProxy/linux-64/pluggable_transports,xray-proxy/xray/linux-64}
       ln -s ${lib.getExe tor} $app/proxies/torProxy/linux-64/tor
       ln -s ${lib.getExe obfs4} $app/proxies/torProxy/linux-64/pluggable_transports/lyrebird
       ln -s ${lib.getExe xray} $app/proxies/xray-proxy/xray/linux-64/xray
@@ -88,22 +94,58 @@ stdenv.mkDerivation (finalAttrs: {
     runHook postInstall
   '';
 
-  postInstall = lib.optionalString stdenv.hostPlatform.isDarwin ''
-    mkdir -p $out/Applications/Z-Library.app/Contents/{MacOS,Resources}
-    ln -s $out/bin/z-library $out/Applications/Z-Library.app/Contents/MacOS/Z-Library
-    ln -s $phome/resources/app/dist/icon.icns $out/Applications/Z-Library.app/Contents/Resources/icon.icns
-    install -Dm444 ${
-      # Adapted from the dmg package from upstream.
-      # Note that the upstream distributed version for macOS is actually older than those for other systems,
-      # but here we packaged it for macOS using the deb package, so it has the same version as the Linux version.
-      replaceVars ./Info.plist { inherit (finalAttrs) version; }
-    } $out/Applications/Z-Library.app/Contents/Info.plist
-  '';
+  passthru = {
+    zstd-napi = buildNpmPackage (zstdAttrs: {
+      pname = "zstd-napi";
+      version = "0.0.13"; # node_modules/zstd-napi/package.json in the desktop app's resources/app.asar
+
+      src = fetchFromGitHub {
+        owner = "drakedevel";
+        repo = "zstd-napi";
+        tag = "v${zstdAttrs.version}";
+        fetchSubmodules = true;
+        hash = "sha256-u3iQkZV5pYG8lGzc4xNmxT0gXEGyGCBEPQeqS3KnjmM=";
+      };
+
+      npmDepsHash = "sha256-5rojEOGujwSGJ60gCZP8VGMMAqiF7srV99oUSwkACYw=";
+
+      nativeBuildInputs = [
+        removeReferencesTo
+      ]
+      ++ lib.optional stdenv.hostPlatform.isDarwin xcbuild;
+
+      env.ZSTD_NAPI_ENABLE_GCOV = "0";
+
+      # Build native code in the build phase, after selecting Electron's headers.
+      npmRebuildFlags = [ "--ignore-scripts" ];
 
-  passthru.updateScript = ./update.rb;
+      preBuild = ''
+        export npm_config_nodedir=${electron.headers}
+      '';
+
+      installPhase = ''
+        runHook preInstall
+
+        install -Dm755 build/Release/binding.node $out/binding.node
+
+        runHook postInstall
+      '';
+
+      postFixup = ''
+        remove-references-to -t ${electron.headers} $out/binding.node
+      '';
+
+      meta.license = lib.licenses.asl20;
+    });
+
+    # nixpkgs-update: no auto update
+    # download page is guarded behind JS challenge lately
+    updateScript = ./update.rb;
+  };
 
   meta = {
     homepage = "https://z-library.sk";
+    downloadPage = "https://library-access.sk";
     description = "Client for the online library Z-Library";
     license = lib.licenses.unfree; # Maintainers on AUR emailed the dev to confirm: https://pastebin.com/ss4Nr8pW
     platforms = lib.platforms.all;
