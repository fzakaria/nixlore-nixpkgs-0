From: "Sean Missingham" <sean@missingham.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] filen-desktop: 3.0.41 -> 3.0.47, (Overhaul) Build from source not binary
Date: Wed, 27 Aug 2025 18:00:47 +0000
Message-ID: <437604.patch.0c61a5ac88ab@nixpkgs.nixlore.dev>
In-Reply-To: <437604@nixpkgs.nixlore.dev>
References: <437604@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/437604/commits/0c61a5ac88abfa3cb22402ada8f71ee524ac2d13
X-GitHub-Login: smissingham
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

- Build from npm source instead of unpacking binary
- Add support for Darwin
- Volume mount now works on both NixOS and Darwin

Fixes https://github.com/NixOS/nixpkgs/issues/412631
Supersedes https://github.com/NixOS/nixpkgs/pull/436090
---
 pkgs/by-name/fi/filen-desktop/package.nix | 129 ++++++++++++++++------
 1 file changed, 95 insertions(+), 34 deletions(-)

diff --git a/pkgs/by-name/fi/filen-desktop/package.nix b/pkgs/by-name/fi/filen-desktop/package.nix
index 48f966e3ecab..2148b063f931 100644
--- a/pkgs/by-name/fi/filen-desktop/package.nix
+++ b/pkgs/by-name/fi/filen-desktop/package.nix
@@ -1,54 +1,115 @@
 {
   lib,
+  pkgs,
   stdenv,
-  fetchurl,
-  appimageTools,
+  buildNpmPackage,
+  fetchFromGitHub,
   makeDesktopItem,
+  desktopToDarwinBundle,
 }:
 let
-  pname = "filen-desktop";
-  version = "3.0.47";
-
-  arch = builtins.head (builtins.split "-" stdenv.hostPlatform.system);
-
-  src = fetchurl {
-    url = "https://github.com/FilenCloudDienste/filen-desktop/releases/download/v${version}/Filen_linux_${arch}.AppImage";
-    hash = "sha256-keaD5PUjkoFrFTCuap4DvmYq5X3Tjnq+njtiLgAZ9W8=";
-  };
-
+  packageName = "filen-desktop";
+  packageVersion = "3.0.47";
+  desktopName = "Filen Desktop";
   desktopItem = makeDesktopItem {
-    name = "filen-desktop";
-    desktopName = "Filen Desktop";
+    name = packageName;
+    exec = packageName;
+    icon = packageName;
+    startupWMClass = packageName;
+    desktopName = desktopName;
     comment = "Encrypted Cloud Storage";
-    icon = "filen-desktop";
-    exec = "filen-desktop %u";
-    categories = [ "Office" ];
+    categories = [
+      "Network"
+      "FileTransfer"
+      "Utility"
+    ];
+    keywords = [
+      "cloud"
+      "storage"
+      "encrypted"
+    ];
   };
 
-  appimageContents = appimageTools.extract { inherit pname version src; };
+  iconPrefix = if stdenv.hostPlatform.isDarwin then "darwin" else "linux";
+  iconSuffix = if stdenv.hostPlatform.isDarwin then "icns" else "png";
 in
-appimageTools.wrapType2 {
-  inherit pname version src;
-
-  extraInstallCommands = ''
-    mkdir -p $out/share
-    cp -rt $out/share ${desktopItem}/share/applications ${appimageContents}/usr/share/icons
-    chmod -R +w $out/share
-    find $out/share/icons -type f -iname "*.png" -execdir mv {} "$pname.png" \;
+buildNpmPackage {
+  pname = packageName;
+  version = packageVersion;
+  makeCacheWritable = true;
+
+  src = fetchFromGitHub {
+    owner = "FilenCloudDienste";
+    repo = packageName;
+    rev = "v${packageVersion}";
+    hash = "sha256-WS9JqErfsRtt6zF+LrKkpiscJ25MRXmRxmIm3GH6xf0=";
+  };
+
+  npmDepsHash = "sha256-+Ul2z6faZvAeCHq35janVTUNoqTQ5JNDeLbCV220nFU=";
+  npmBuildScript = "build";
+
+  ELECTRON_SKIP_BINARY_DOWNLOAD = "1";
+  PLAYWRIGHT_SKIP_BROWSER_DOWNLOAD = "1";
+
+  nativeBuildInputs = [
+    pkgs.pkg-config
+    pkgs.electron
+    pkgs.makeWrapper
+  ]
+  ++ lib.optionals stdenv.isDarwin [
+    desktopToDarwinBundle
+  ];
+
+  buildInputs = [
+    pkgs.pixman
+    pkgs.cairo
+    pkgs.pango
+  ];
+
+  # Override package-lock.json electron version to use what's given by nixpkgs
+  postPatch = ''
+    substituteInPlace package.json \
+      --replace-fail '"electron": "^34.1.1"' '"electron": "*"'
+  '';
+
+  # Set up icon assets in path required by desktopItem
+  preInstall = ''
+    mkdir -p $out/share/pixmaps
+    cp $src/assets/icons/app/${iconPrefix}.${iconSuffix} $out/share/pixmaps/${packageName}.${iconSuffix}
+    cp $src/assets/icons/app/${iconPrefix}Notification.${iconSuffix} $out/share/pixmaps/${packageName}-notification.${iconSuffix}
+  '';
+
+  # Create binary wrapper and desktopItem
+  # desktopItem auto-creates the .app bundle for Darwin
+  postInstall = ''
+    makeWrapper ${pkgs.electron}/bin/electron $out/bin/${packageName} \
+      --set-default ELECTRON_IS_DEV 0 \
+      --add-flags $out/lib/node_modules/@filen/desktop/dist/index.js \
+      --prefix LD_LIBRARY_PATH : "${lib.makeLibraryPath [ pkgs.stdenv.cc.cc.lib ]}"
+
+    mkdir -p $out/share/applications
+    cp ${desktopItem}/share/applications/* $out/share/applications/
+  '';
+
+  # Write correct darwin icons to .app contents
+  postFixup = lib.optionalString stdenv.hostPlatform.isDarwin ''
+    cp -rf $out/share/pixmaps/* "$out/Applications/${desktopName}.app/Contents/Resources"
   '';
 
   meta = {
-    homepage = "https://filen.io/products/desktop";
-    downloadPage = "https://github.com/FilenCloudDienste/filen-desktop/releases/";
-    description = "Filen Desktop Client for Linux";
+    homepage = "https://filen.io/products";
+    downloadPage = "https://filen.io/products/desktop";
+    description = "Filen Desktop Client";
     longDescription = ''
       Encrypted Cloud Storage built for your Desktop.
-      Sync your data, mount network drives, collaborate with others and access files natively — powered by robust encryption and seamless integration.
+      Sync your data, mount network drives, collaborate with others and access files natively powered by robust encryption and seamless integration.
     '';
-    mainProgram = "filen-desktop";
-    platforms = [ "x86_64-linux" ];
+    mainProgram = packageName;
+    platforms = lib.platforms.linux ++ lib.platforms.darwin;
     license = lib.licenses.agpl3Only;
-    maintainers = with lib.maintainers; [ smissingham ];
-    sourceProvenance = with lib.sourceTypes; [ binaryNativeCode ];
+    maintainers = with lib.maintainers; [
+      smissingham
+      kashw2
+    ];
   };
 }
