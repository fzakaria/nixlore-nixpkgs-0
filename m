From: "sotubani" <sotubani@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] hayase: 5.5.10 -> 6.4.21-unstable-2025-08-04
Date: Sat, 09 Aug 2025 23:33:55 +0000
Message-ID: <432386.patch.fe662639dca6@nixpkgs.nixlore.dev>
In-Reply-To: <432386@nixpkgs.nixlore.dev>
References: <432386@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/432386/commits/fe662639dca692f4f4ee0c4ab9ab85bc73c26c4c
X-GitHub-Login: ghost
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/by-name/ha/hayase/package.nix | 156 +++++++++++++++++++++++++++++
 pkgs/by-name/mi/miru/darwin.nix    |  39 --------
 pkgs/by-name/mi/miru/linux.nix     |  43 --------
 pkgs/by-name/mi/miru/package.nix   |  55 ----------
 pkgs/by-name/mi/miru/update.sh     |  52 ----------
 pkgs/top-level/aliases.nix         |   1 +
 6 files changed, 157 insertions(+), 189 deletions(-)
 create mode 100644 pkgs/by-name/ha/hayase/package.nix
 delete mode 100644 pkgs/by-name/mi/miru/darwin.nix
 delete mode 100644 pkgs/by-name/mi/miru/linux.nix
 delete mode 100644 pkgs/by-name/mi/miru/package.nix
 delete mode 100755 pkgs/by-name/mi/miru/update.sh

diff --git a/pkgs/by-name/ha/hayase/package.nix b/pkgs/by-name/ha/hayase/package.nix
new file mode 100644
index 000000000000..f5b69dc0fee9
--- /dev/null
+++ b/pkgs/by-name/ha/hayase/package.nix
@@ -0,0 +1,156 @@
+{
+  lib,
+  stdenv,
+  fetchFromGitHub,
+  autoPatchelfHook,
+  copyDesktopItems,
+  makeWrapper,
+  nodejs_22,
+  pnpm_10,
+  yq-go,
+  electron_37,
+  makeDesktopItem,
+  nix-update-script,
+  commandLineArgs ? "",
+}:
+
+let
+  cpu =
+    if stdenv.hostPlatform.isx86_64 then
+      "x64"
+    else if stdenv.hostPlatform.isAarch64 then
+      "arm64"
+    else
+      throw "Unsupported system: ${stdenv.hostPlatform.system}";
+
+  electron = electron_37;
+in
+stdenv.mkDerivation (finalAttrs: {
+  pname = "hayase";
+  version = "6.4.21-unstable-2025-08-04";
+
+  src = fetchFromGitHub {
+    owner = "hayase-app";
+    repo = "electron";
+    rev = "0d2f6e97d5285cfd5e86948eb39acbd1e26e86eb";
+    hash = "sha256-sA+BAIM2pgYu6CnP3kTWAFOb6+rV+5aukDGhVGAWWqI=";
+  };
+
+  pnpmDeps = pnpm_10.fetchDeps {
+    inherit (finalAttrs) pname version src;
+    fetcherVersion = 2;
+    hash = "sha256-Qy23pjT9ReybmRglp6OuUWq4y+nhxOEpuIKZPOk1Mnc=";
+  };
+
+  postPatch = ''
+    yq eval -i 'del(.linux.target[] | select(.target=="AppImage")) | (.linux.target[] | select(.target=="deb") | .target)="dir"' electron-builder.yml
+    yq eval -i '.linux.target[0].arch=["${cpu}"]' electron-builder.yml
+    yq eval -i '.mac.defaultArch="${cpu}" | .mac.target[0].arch=["${cpu}"]' electron-builder.yml
+    yq eval -i '.mac.hardenedRuntime=false | .mac.notarize=false | del(.mac.entitlementsInherit)' electron-builder.yml
+    yq eval -i '.mac.target[0].target = "dir"' electron-builder.yml
+    yq eval -i '.mac.identity = null' electron-builder.yml
+    substituteInPlace src/main/app.ts \
+      --replace-fail "is.dev" "false"
+  '';
+
+  nativeBuildInputs = [
+    pnpm_10.configHook
+    nodejs_22
+    electron
+    yq-go
+  ]
+  ++ lib.optionals (stdenv.hostPlatform.isLinux) [
+    autoPatchelfHook
+    copyDesktopItems
+    makeWrapper
+  ];
+
+  buildInputs = [ (lib.getLib stdenv.cc.cc) ];
+
+  env = {
+    ELECTRON_OVERRIDE_DIST_PATH = electron.dist;
+    ELECTRON_SKIP_BINARY_DOWNLOAD = "1";
+    ELECTRON_EXEC_PATH = lib.getExe electron;
+    NODE_ENV = "production";
+  };
+
+  buildPhase = ''
+    runHook preBuild
+
+    rm --recursive electron-dist
+    cp --recursive --no-preserve=mode ${electron.dist} electron-dist
+    pnpm exec electron-vite -- build --mode production
+    pnpm exec electron-builder -- \
+      --config electron-builder.yml \
+      --dir \
+      -p never \
+      --config.electronDist=${electron.dist} \
+      --config.electronVersion=${electron.version} \
+      --config.mac.identity=null
+
+    runHook postBuild
+  '';
+
+  desktopItems = [
+    (makeDesktopItem {
+      name = "hayase";
+      exec = "hayase";
+      icon = "hayase";
+      desktopName = "Hayase";
+      categories = [
+        "AudioVideo"
+        "Video"
+      ];
+      keywords = [ "anime" ];
+      mimeTypes = [ "x-scheme-handler/hayase" ];
+      terminal = false;
+      comment = "Hayase - Torrent streaming made simple";
+      startupWMClass = "Hayase";
+    })
+  ];
+
+  installPhase = ''
+    runHook preInstall
+  ''
+  + lib.optionalString stdenv.hostPlatform.isLinux ''
+    mkdir -p $out/share/hayase
+    ${
+      if stdenv.hostPlatform.isAarch64 then
+        "cp -r dist/linux-arm64-unpacked/{resources,LICENSE*} $out/share/hayase"
+      else
+        "cp -r dist/linux-unpacked/{resources,LICENSE*} $out/share/hayase"
+    }
+    makeWrapper ${lib.getExe electron} $out/bin/hayase \
+      --add-flags "$out/share/hayase/resources/app.asar" \
+      --add-flags "\''${NIXOS_OZONE_WL:+\''${WAYLAND_DISPLAY:+--ozone-platform-hint=auto --enable-features=WaylandWindowDecorations --enable-wayland-ime=true --wayland-text-input-version=3}}" \
+      --add-flags ${lib.escapeShellArg commandLineArgs} \
+      --inherit-argv0 \
+      --set-default ELECTRON_FORCE_IS_PACKAGED 1
+    install -D --mode=0644 build/icon.png "$out/share/icons/hicolor/512x512/apps/hayase.png"
+  ''
+  + lib.optionalString stdenv.hostPlatform.isDarwin ''
+    mkdir -p "$out/Applications" "$out/bin"
+    cp -r dist/mac/Hayase.app "$out/Applications/"
+    chmod 0755 "$out/Applications/Hayase.app/Contents/MacOS/Hayase"
+    ln -s "$out/Applications/Hayase.app/Contents/MacOS/Hayase" "$out/bin/hayase"
+  ''
+  + ''
+    runHook postInstall
+  '';
+
+  passthru.updateScript = nix-update-script { extraArgs = [ "--version=branch" ]; };
+
+  meta = {
+    description = "Stream anime torrents instantly, real-time with no waiting for downloads to finish";
+    homepage = "https://hayase.watch";
+    license = lib.licenses.bsl11;
+    mainProgram = "hayase";
+    maintainers = with lib.maintainers; [ d4ilyrun ];
+    platforms = [
+      "aarch64-linux"
+      "x86_64-linux"
+      "aarch64-darwin"
+      "x86_64-darwin"
+    ];
+  };
+})
diff --git a/pkgs/by-name/mi/miru/darwin.nix b/pkgs/by-name/mi/miru/darwin.nix
deleted file mode 100644
index 42aabead4c49..000000000000
--- a/pkgs/by-name/mi/miru/darwin.nix
+++ /dev/null
@@ -1,39 +0,0 @@
-{
-  stdenvNoCC,
-  fetchurl,
-  unzip,
-  makeWrapper,
-
-  pname,
-  version,
-  meta,
-  passthru,
-}:
-stdenvNoCC.mkDerivation rec {
-  inherit
-    pname
-    version
-    meta
-    passthru
-    ;
-
-  src = fetchurl {
-    url = "https://github.com/ThaUnknown/miru/releases/download/v${version}/mac-Miru-${version}-mac.zip";
-    hash = "sha256-V4Vo9fuQ0X7Q6CBM7Akh3+MrgQOBgCuC41khFatYWi4=";
-  };
-
-  sourceRoot = ".";
-
-  nativeBuildInputs = [
-    unzip
-    makeWrapper
-  ];
-
-  installPhase = ''
-    runHook preInstall
-    mkdir -p $out/{bin,Applications}
-    cp -r Miru.app $out/Applications/
-    makeWrapper $out/Applications/Miru.app/Contents/MacOS/Miru $out/bin/miru
-    runHook postInstall
-  '';
-}
diff --git a/pkgs/by-name/mi/miru/linux.nix b/pkgs/by-name/mi/miru/linux.nix
deleted file mode 100644
index b04d2df6b219..000000000000
--- a/pkgs/by-name/mi/miru/linux.nix
+++ /dev/null
@@ -1,43 +0,0 @@
-{
-  fetchurl,
-  makeWrapper,
-  appimageTools,
-
-  pname,
-  version,
-  meta,
-  passthru,
-}:
-
-appimageTools.wrapType2 rec {
-  inherit
-    pname
-    version
-    meta
-    passthru
-    ;
-
-  src = fetchurl {
-    url = "https://github.com/ThaUnknown/miru/releases/download/v${version}/linux-Miru-${version}.AppImage";
-    name = "${pname}-${version}.AppImage";
-    hash = "sha256-nLPqEI6u5NNQ/kPbXRWPG0pIwutKNK2J8JeTPN6wHlg=";
-  };
-
-  nativeBuildInputs = [ makeWrapper ];
-
-  extraInstallCommands =
-    let
-      contents = appimageTools.extractType2 { inherit pname version src; };
-    in
-    ''
-      mkdir -p "$out/share/applications"
-      mkdir -p "$out/share/lib/miru"
-      cp -r ${contents}/{locales,resources} "$out/share/lib/miru"
-      cp -r ${contents}/usr/* "$out"
-      cp "${contents}/${pname}.desktop" "$out/share/applications/"
-      # https://github.com/ThaUnknown/miru/issues/562
-      # Miru does not work under wayland currently, so force it to use X11
-      wrapProgram $out/bin/miru --set ELECTRON_OZONE_PLATFORM_HINT x11
-      substituteInPlace $out/share/applications/${pname}.desktop --replace 'Exec=AppRun' 'Exec=${pname}'
-    '';
-}
diff --git a/pkgs/by-name/mi/miru/package.nix b/pkgs/by-name/mi/miru/package.nix
deleted file mode 100644
index f4ad906c56d8..000000000000
--- a/pkgs/by-name/mi/miru/package.nix
+++ /dev/null
@@ -1,55 +0,0 @@
-{
-  stdenv,
-  lib,
-  callPackage,
-}:
-let
-  pname = "miru";
-  version = "5.5.10";
-  meta = {
-    description = "Stream anime torrents, real-time with no waiting for downloads";
-    homepage = "https://miru.watch";
-    license = lib.licenses.gpl3Plus;
-    maintainers = with lib.maintainers; [
-      d4ilyrun
-    ];
-    mainProgram = "miru";
-
-    platforms = [ "x86_64-linux" ] ++ lib.platforms.darwin;
-    sourceProvenance = [ lib.sourceTypes.binaryNativeCode ];
-
-    longDescription = ''
-      A pure JS BitTorrent streaming environment, with a built-in list manager.
-      Imagine qBit + Taiga + MPV, all in a single package, but streamed real-time.
-      Completely ad free with no tracking/data collection.
-
-      This app is meant to feel look, work and perform like a streaming website/app,
-      while providing all the advantages of torrenting, like file downloads,
-      higher download speeds, better video quality and quicker releases.
-
-      Unlike qBit's sequential, seeking into undownloaded data will prioritise downloading that data,
-      instead of flat out closing MPV.
-    '';
-  };
-  passthru = {
-    updateScript = ./update.sh;
-  };
-in
-if stdenv.hostPlatform.isDarwin then
-  callPackage ./darwin.nix {
-    inherit
-      pname
-      version
-      meta
-      passthru
-      ;
-  }
-else
-  callPackage ./linux.nix {
-    inherit
-      pname
-      version
-      meta
-      passthru
-      ;
-  }
diff --git a/pkgs/by-name/mi/miru/update.sh b/pkgs/by-name/mi/miru/update.sh
deleted file mode 100755
index e2d2cba736a6..000000000000
--- a/pkgs/by-name/mi/miru/update.sh
+++ /dev/null
@@ -1,52 +0,0 @@
-#!/usr/bin/env nix-shell
-#!nix-shell -i bash -p curl jq gnused
-
-set -euo pipefail
-
-ROOT="$(dirname "$(readlink -f "$0")")"
-if [[ ! "$(basename $ROOT)" == "miru" || ! -f "$ROOT/package.nix" ]]; then
-    echo "error: Not in the miru folder" >&2
-    exit 1
-fi
-
-PACKAGE_NIX="$ROOT/package.nix"
-LINUX_NIX="$ROOT/linux.nix"
-DARWIN_NIX="$ROOT/darwin.nix"
-
-MIRU_LATEST_VER="$(curl -s ${GITHUB_TOKEN:+-u ":$GITHUB_TOKEN"} "https://api.github.com/repos/ThaUnknown/miru/releases/latest" | jq -r .tag_name | sed 's/^v//')"
-MIRU_CURRENT_VER="$(grep -oP 'version = "\K[^"]+' "$PACKAGE_NIX")"
-
-if [[ "$MIRU_LATEST_VER" == "null" ]]; then
-    echo "error: could not fetch miru latest version from GitHub API" >&2
-    exit 1
-fi
-
-if [[ "$MIRU_LATEST_VER" == "$MIRU_CURRENT_VER" ]]; then
-    echo "miru is up-to-date"
-    exit 0
-fi
-
-get_hash() {
-    # $1: URL
-    nix-hash --to-sri --type sha256 "$(nix-prefetch-url --type sha256 "$1")"
-}
-
-replace_hash_in_file() {
-    # $1: file
-    # $2: new hash
-    sed -i "s#hash = \".*\"#hash = \"$2\"#g" "$1"
-}
-
-replace_version_in_file() {
-    # $1: file
-    # $2: new version
-    sed -i "s#version = \".*\";#version = \"$2\";#g" "$1"
-}
-
-MIRU_LINUX_HASH="$(get_hash "https://github.com/ThaUnknown/miru/releases/download/v${MIRU_LATEST_VER}/linux-Miru-${MIRU_LATEST_VER}.AppImage")"
-MIRU_DARWIN_HASH="$(get_hash "https://github.com/ThaUnknown/miru/releases/download/v${MIRU_LATEST_VER}/mac-Miru-${MIRU_LATEST_VER}-mac.zip")"
-
-replace_hash_in_file "$LINUX_NIX" "$MIRU_LINUX_HASH"
-replace_hash_in_file "$DARWIN_NIX" "$MIRU_DARWIN_HASH"
-
-replace_version_in_file "$PACKAGE_NIX" "$MIRU_LATEST_VER"
diff --git a/pkgs/top-level/aliases.nix b/pkgs/top-level/aliases.nix
index 003462e80623..55cbde59e983 100644
--- a/pkgs/top-level/aliases.nix
+++ b/pkgs/top-level/aliases.nix
@@ -1315,6 +1315,7 @@ mapAliases {
   minetestserver = luanti-server; # Added 2024-11-11
   minetest-touch = luanti-client; # Added 2024-08-12
   minizip2 = pkgs.minizip-ng; # Added 2022-12-28
+  miru = lib.warnOnInstantiate "'miru' has been renamed to 'hayase'" hayase; # Added 2025-08-04
   mmsd = throw "'mmsd' has been removed due to being unmaintained upstream. Consider using 'mmsd-tng' instead"; # Added 2025-06-07
   mod_dnssd = throw "'mod_dnssd' has been renamed to/replaced by 'apacheHttpdPackages.mod_dnssd'"; # Converted to throw 2024-10-17
   mod_fastcgi = throw "'mod_fastcgi' has been renamed to/replaced by 'apacheHttpdPackages.mod_fastcgi'"; # Converted to throw 2024-10-17
