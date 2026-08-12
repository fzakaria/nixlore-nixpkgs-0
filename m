From: "Moraxyc" <i@qaq.li>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/3] chatgpt: support linux
Date: Wed, 12 Aug 2026 02:09:00 +0000
Message-ID: <551713.patch.782f778de53d@nixpkgs.nixlore.dev>
In-Reply-To: <551713@nixpkgs.nixlore.dev>
References: <551713@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/551713/commits/782f778de53d5a92e132805c721cbc33b18ddfa9
X-GitHub-Login: Moraxyc
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Assisted-by: OpenAI Codex, GPT-5, GPT-6, GPT-6.1
Co-authored-by: Michael Daniels <mdaniels5757@gmail.com>
Co-authored-by: ooonea <35407790+ooonea@users.noreply.github.com>
---
 pkgs/by-name/ch/chatgpt/launcher.nix  |  67 +++++++
 pkgs/by-name/ch/chatgpt/package.nix   | 259 ++++++++++++++++++++++++--
 pkgs/by-name/ch/chatgpt/source.json   |  23 +++
 pkgs/by-name/ch/chatgpt/source.nix    |   7 -
 pkgs/by-name/ch/chatgpt/tmpfiles.conf |   1 +
 pkgs/by-name/ch/chatgpt/update.sh     | 110 +++++++++--
 6 files changed, 428 insertions(+), 39 deletions(-)
 create mode 100644 pkgs/by-name/ch/chatgpt/launcher.nix
 create mode 100644 pkgs/by-name/ch/chatgpt/source.json
 delete mode 100644 pkgs/by-name/ch/chatgpt/source.nix
 create mode 100644 pkgs/by-name/ch/chatgpt/tmpfiles.conf

diff --git a/pkgs/by-name/ch/chatgpt/launcher.nix b/pkgs/by-name/ch/chatgpt/launcher.nix
new file mode 100644
index 000000000000..403b9b45e3bc
--- /dev/null
+++ b/pkgs/by-name/ch/chatgpt/launcher.nix
@@ -0,0 +1,67 @@
+# Electron rewrites bundled plugin manifests, so they need a writable copy.
+{
+  coreutils,
+  flock,
+  writeShellApplication,
+}:
+
+writeShellApplication {
+  name = "chatgpt-launcher";
+
+  runtimeInputs = [
+    coreutils
+    flock
+  ];
+
+  text = ''
+    : "''${CHATGPT_EXECUTABLE:?}"
+    : "''${CHATGPT_RESOURCES_SOURCE:?}"
+    : "''${CHATGPT_RESOURCES_CACHE_KEY:?}"
+
+    cacheHome="''${XDG_CACHE_HOME:-''${HOME:?XDG_CACHE_HOME and HOME are unset}/.cache}"
+    cacheRoot="$cacheHome/chatgpt/bundled-plugins-v2"
+    resourcesPath="$cacheRoot/$CHATGPT_RESOURCES_CACHE_KEY"
+
+    mkdir -p "$cacheRoot"
+    exec {initLockFd}> "$cacheRoot.lock"
+    flock --exclusive "$initLockFd"
+
+    # tmpfiles may remove the directory before its lock is acquired.
+    while true; do
+      mkdir -p "$resourcesPath"
+      if exec {resourcesLockFd}< "$resourcesPath"; then
+        flock --shared "$resourcesLockFd"
+        [[ "$resourcesPath" -ef "/proc/self/fd/$resourcesLockFd" ]] && break
+        exec {resourcesLockFd}>&-
+      else
+        [[ ! -d "$resourcesPath" ]] || exit 1
+      fi
+    done
+
+    if [[ ! -f "$resourcesPath/.complete" ]]; then
+      ln -sfn -t "$resourcesPath" \
+        "$CHATGPT_RESOURCES_SOURCE"/{codex,codex-code-mode-host,cua_node,native,rg,tectonic}
+      mkdir -p "$resourcesPath/plugins"
+      chmod -R u+w "$resourcesPath/plugins"
+      cp -RT --preserve=mode "$CHATGPT_RESOURCES_SOURCE/plugins" "$resourcesPath/plugins"
+      chmod -R u+w "$resourcesPath/plugins"
+      sync --file-system "$resourcesPath"
+      touch "$resourcesPath/.complete"
+      sync --file-system "$resourcesPath"
+    fi
+    exec {initLockFd}>&-
+
+    export CODEX_ELECTRON_BUNDLED_PLUGINS_RESOURCES_PATH="$resourcesPath"
+
+    waylandFlags=()
+    if [[ -n "''${NIXOS_OZONE_WL:-}" && -n "''${WAYLAND_DISPLAY:-}" ]]; then
+      waylandFlags=(
+        --ozone-platform=wayland
+        --enable-features=WaylandWindowDecorations
+        --enable-wayland-ime=true
+      )
+    fi
+
+    exec "$CHATGPT_EXECUTABLE" "''${waylandFlags[@]}" "$@"
+  '';
+}
diff --git a/pkgs/by-name/ch/chatgpt/package.nix b/pkgs/by-name/ch/chatgpt/package.nix
index d9e32b3ae907..17ddda9505e5 100644
--- a/pkgs/by-name/ch/chatgpt/package.nix
+++ b/pkgs/by-name/ch/chatgpt/package.nix
@@ -1,49 +1,274 @@
 {
   lib,
-  stdenvNoCC,
+  stdenv,
+  callPackage,
   fetchurl,
+
+  # hooks
+  autoPatchelfHook,
+  makeWrapper,
+  versionCheckHook,
+  wrapGAppsHook3,
+  writableTmpDirAsHomeHook,
+
+  # native build inputs
+  asar,
+  dpkg,
+  patchelf,
   unzip,
-}:
 
+  # build inputs
+  alsa-lib,
+  at-spi2-atk,
+  at-spi2-core,
+  atk,
+  cairo,
+  cups,
+  dbus,
+  dconf,
+  expat,
+  gdk-pixbuf,
+  glib,
+  gtk3,
+  libgbm,
+  libnotify,
+  libusb1,
+  libx11,
+  libxcb,
+  libxcomposite,
+  libxdamage,
+  libxext,
+  libxfixes,
+  libxkbcommon,
+  libxrandr,
+  nspr,
+  nss,
+  pango,
+  qt6,
+  systemdLibs,
+
+  # runtime deps
+  bubblewrap,
+  coreutils,
+  gitMinimal,
+  libGL,
+  libpulseaudio,
+  libsecret,
+  lsb-release,
+  nodejs-slim,
+  pipewire,
+  ripgrep,
+  tectonic-unwrapped,
+  vulkan-loader,
+  xdg-utils,
+  # override to null to use bundled codex
+  codex,
+}:
 let
-  source = import ./source.nix;
+  inherit (stdenv.hostPlatform) isLinux isDarwin system;
+  inherit (stdenv.hostPlatform.node) arch platform;
 in
-stdenvNoCC.mkDerivation {
+stdenv.mkDerivation (finalAttrs: {
   pname = "chatgpt";
-  inherit (source) version;
+  inherit (finalAttrs.passthru.source) version;
 
-  src = fetchurl source.src;
+  src = fetchurl finalAttrs.passthru.source.src;
 
   strictDeps = true;
   __structuredAttrs = true;
 
+  postPatch = lib.optionalString isLinux ''
+    # autoPatchelf moves PT_INTERP beyond detect-libc's 2 KiB limit.
+    # Its process.report fallback crashes Electron.
+    asar extract usr/lib/chatgpt/resources/app.asar app
+    substituteInPlace app/node_modules/@parcel/watcher/index.js \
+      --replace-fail 'const family = familySync();' "const family = '${stdenv.hostPlatform.libc}';"
+    # Don't pack packages that were originally unpacked
+    unpackedDirs="$(
+      # Only descend into @scope directories
+      find usr/lib/chatgpt/resources/app.asar.unpacked/node_modules \
+        -mindepth 1 -maxdepth 2 \
+        ! -name '@*' -printf '%P\n' -prune |
+        paste -sd,
+    )"
+    asar pack app usr/lib/chatgpt/resources/app.asar \
+      --unpack-dir "node_modules/{$unpackedDirs}"
+  '';
+
   nativeBuildInputs = [
+    makeWrapper
+  ]
+  ++ lib.optionals isDarwin [
     unzip
+    patchelf
+  ]
+  ++ lib.optionals isLinux [
+    asar
+    autoPatchelfHook
+    dpkg
+    qt6.wrapQtAppsHook
+    wrapGAppsHook3
+  ];
+
+  buildInputs = lib.optionals isLinux [
+    alsa-lib
+    at-spi2-atk
+    at-spi2-core
+    atk
+    cairo
+    cups
+    dbus
+    dconf
+    expat
+    gdk-pixbuf
+    glib
+    gtk3
+    libgbm
+    libnotify
+    libusb1
+    libx11
+    libxcb
+    libxcomposite
+    libxdamage
+    libxext
+    libxfixes
+    libxkbcommon
+    libxrandr
+    nspr
+    nss
+    pango
+    qt6.qtbase
+    stdenv.cc.cc.lib
+    systemdLibs
+  ];
+
+  runtimeDependencies = lib.optionals isLinux [
+    libGL
+    libnotify
+    libpulseaudio
+    libsecret
+    pipewire
+    vulkan-loader
   ];
 
-  sourceRoot = ".";
+  dontWrapGApps = true;
+  dontWrapQtApps = true;
+
+  sourceRoot = if isLinux then "root" else ".";
 
   installPhase = ''
     runHook preInstall
+  ''
+  + (
+    if isDarwin then
+      ''
+        mkdir -p "$out/Applications" "$out/bin"
+        cp -a ChatGPT.app "$out/Applications"
+        makeWrapper "$out/Applications/ChatGPT.app/Contents/MacOS/ChatGPT" "$out/bin/ChatGPT"
+      ''
+    else
+      ''
+        mkdir -p "$out"
+        cp -r usr/* "$out"
+
+        # Remove the unused Qt 5 fallback shim.
+        rm -f "$out/lib/chatgpt/libqt5_shim.so"
 
-    mkdir -p "$out/Applications"
-    mkdir -p "$out/bin"
-    cp -a ChatGPT.app "$out/Applications"
-    ln -s "$out/Applications/ChatGPT.app/Contents/MacOS/ChatGPT" "$out/bin/ChatGPT"
+        # Keep only the native prebuild for this platform and architecture.
+        resources="$out/lib/chatgpt/resources"
+        find "$resources" -type d -name prebuilds -print0 | while IFS= read -r -d "" prebuildsPath; do
+          find "$prebuildsPath" -mindepth 1 -maxdepth 1 \
+            ! -name "*${platform}-${arch}" \
+            -exec rm -rf -- {} +
+        done
+      ''
+      + lib.optionalString stdenv.hostPlatform.isGnu ''
+        find "$resources" -type f -name '*.musl.node' -delete
+      ''
+      + ''
 
+        ln -sf ${lib.getExe tectonic-unwrapped} "$resources/tectonic/tectonic"
+        ln -sf ${lib.getExe ripgrep} "$resources/rg"
+        mkdir -p "$resources/cua_node/bin"
+        ln -sf ${lib.getExe nodejs-slim} "$resources/cua_node/bin/node"
+
+        install -Dm755 ${lib.getExe finalAttrs.passthru.launcher} "$out/bin/chatgpt"
+        install -Dm644 ${./tmpfiles.conf} "$out/share/user-tmpfiles.d/chatgpt.conf"
+      ''
+      + lib.optionalString (codex != null) ''
+        ln -sf ${lib.getExe codex} "$resources/codex"
+        ln -sf ${lib.getExe' codex "codex-code-mode-host"} "$resources/codex-code-mode-host"
+      ''
+      + ''
+        # The launcher assumes this bundled-plugin resource layout.
+        for resource in codex codex-code-mode-host cua_node native rg tectonic plugins; do
+          if [[ ! -e "$resources/$resource" ]]; then
+            echo "Missing ChatGPT bundled-plugin resource: $resources/$resource" >&2
+            exit 1
+          fi
+        done
+      ''
+  )
+  + ''
     runHook postInstall
   '';
 
-  passthru.updateScript = ./update.sh;
+  postFixup = lib.optionalString isLinux ''
+    wrapProgram "$out/bin/chatgpt" \
+      "''${gappsWrapperArgs[@]}" \
+      "''${qtWrapperArgs[@]}" \
+      --set CHATGPT_EXECUTABLE "$out/lib/chatgpt/ChatGPT" \
+      --set CHATGPT_RESOURCES_SOURCE "$out/lib/chatgpt/resources" \
+      --set CHATGPT_RESOURCES_CACHE_KEY "''${out##*/}" \
+      --prefix PATH : ${
+        lib.makeBinPath [
+          bubblewrap
+          coreutils
+          gitMinimal
+          lsb-release
+          nodejs-slim
+          nodejs-slim.npm
+          xdg-utils
+        ]
+      } \
+      --set-default CODEX_BROWSER_USE_NODE_PATH ${lib.getExe nodejs-slim} \
+      --set-default NODE_REPL_NODE_PATH ${lib.getExe nodejs-slim} \
+      ${lib.escapeShellArgs (
+        lib.optionals (codex != null) [
+          "--set-default"
+          "CODEX_CLI_PATH"
+          (lib.getExe codex)
+        ]
+      )}
+  '';
+
+  dontStrip = true;
+  dontPatchELF = isDarwin;
+  dontPatchShebangs = isDarwin;
+
+  doInstallCheck = true;
+  nativeInstallCheckInputs = [
+    versionCheckHook
+    writableTmpDirAsHomeHook
+  ];
+  versionCheckKeepEnvironment = [ "HOME" ];
+
+  passthru = {
+    updateScript = ./update.sh;
+    sources = lib.importJSON ./source.json;
+    source = finalAttrs.passthru.sources.${system} or (throw "chatgpt is not supported on ${system}");
+    launcher = callPackage ./launcher.nix { };
+  };
 
   meta = {
     description = "Desktop application for ChatGPT";
-    homepage = "https://openai.com/chatgpt/desktop/";
-    changelog = "https://help.openai.com/en/articles/9703738-macos-app-release-notes";
+    homepage = "https://developers.openai.com/codex/app";
+    changelog = "https://learn.chatgpt.com/docs/changelog?type=codex-app";
     license = lib.licenses.unfree;
     maintainers = with lib.maintainers; [ wattmto ];
-    platforms = lib.platforms.darwin;
+    broken = stdenv.hostPlatform.isMusl;
+    platforms = lib.attrNames finalAttrs.passthru.sources;
     sourceProvenance = with lib.sourceTypes; [ binaryNativeCode ];
-    mainProgram = "ChatGPT";
+    mainProgram = if isDarwin then "ChatGPT" else "chatgpt";
   };
-}
+})
diff --git a/pkgs/by-name/ch/chatgpt/source.json b/pkgs/by-name/ch/chatgpt/source.json
new file mode 100644
index 000000000000..580704533af9
--- /dev/null
+++ b/pkgs/by-name/ch/chatgpt/source.json
@@ -0,0 +1,23 @@
+{
+  "aarch64-darwin": {
+    "version": "26.924.51851",
+    "src": {
+      "url": "https://persistent.oaistatic.com/codex-app-prod/ChatGPT-darwin-arm64-26.924.51851.zip",
+      "hash": "sha256-jqsNtrgVAc9Xfx8/pCoMEUs/1vvFS0NdxbGNxgHVsN0="
+    }
+  },
+  "aarch64-linux": {
+    "version": "26.924.51851",
+    "src": {
+      "url": "https://persistent.oaistatic.com/codex-app-prod/linux/deb/pool/main/c/chatgpt/chatgpt_26.924.51851_arm64.deb",
+      "hash": "sha256-2l5GjF/OZEQRNMNR//v0OOOW7DrcanjDDpqk2/haMWg="
+    }
+  },
+  "x86_64-linux": {
+    "version": "26.924.51851",
+    "src": {
+      "url": "https://persistent.oaistatic.com/codex-app-prod/linux/deb/pool/main/c/chatgpt/chatgpt_26.924.51851_amd64.deb",
+      "hash": "sha256-fSW5n+ObA83D2DYx+yA9t3GGeIpTOHreDnBqJh6JaTU="
+    }
+  }
+}
diff --git a/pkgs/by-name/ch/chatgpt/source.nix b/pkgs/by-name/ch/chatgpt/source.nix
deleted file mode 100644
index cff4771c84e4..000000000000
--- a/pkgs/by-name/ch/chatgpt/source.nix
+++ /dev/null
@@ -1,7 +0,0 @@
-{
-  version = "26.803.81509";
-  src = {
-    url = "https://persistent.oaistatic.com/codex-app-prod/ChatGPT-darwin-arm64-26.803.81509.zip";
-    hash = "sha256-NMfmKWeK1dY6Y57GlKW4O4X04b18Ie4qvP77sEEJW5w=";
-  };
-}
diff --git a/pkgs/by-name/ch/chatgpt/tmpfiles.conf b/pkgs/by-name/ch/chatgpt/tmpfiles.conf
new file mode 100644
index 000000000000..05be7f0f21b2
--- /dev/null
+++ b/pkgs/by-name/ch/chatgpt/tmpfiles.conf
@@ -0,0 +1 @@
+e %C/chatgpt/bundled-plugins-v2 - - - 0
diff --git a/pkgs/by-name/ch/chatgpt/update.sh b/pkgs/by-name/ch/chatgpt/update.sh
index 37fc5cf5d264..fd5078d2be60 100755
--- a/pkgs/by-name/ch/chatgpt/update.sh
+++ b/pkgs/by-name/ch/chatgpt/update.sh
@@ -1,23 +1,103 @@
 #!/usr/bin/env nix-shell
-#!nix-shell -i bash -p curl libxml2
+#!nix-shell -i bash -p curl gzip jq libxml2
+# shellcheck shell=bash
 
-XML_URL="https://persistent.oaistatic.com/codex-app-prod/appcast.xml"
+set -o errexit
+set -o nounset
+set -o pipefail
 
-XML_DATA=$(curl -s $XML_URL)
+BASE_URL="https://persistent.oaistatic.com/codex-app-prod"
+DARWIN_APPCAST_URL="$BASE_URL/appcast.xml"
+LINUX_REPOSITORY_URL="$BASE_URL/linux/deb"
 
-LATEST_VERSION=$(echo "$XML_DATA" | xmllint --xpath '/rss/channel/item[1]/*[local-name()="shortVersionString"]/text()' -)
-DOWNLOAD_URL=$(echo "$XML_DATA" | xmllint --xpath 'string(//item[1]/enclosure/@url)' -)
+SOURCE_JSON=${SOURCE_JSON:-"$(dirname "${BASH_SOURCE[0]}")/source.json"}
 
-HASH=$(nix-prefetch-url $DOWNLOAD_URL | xargs nix --extra-experimental-features nix-command hash convert --hash-algo sha256)
+get_field() {
+  local field="$1"
+  local metadata="$2"
 
-SOURCE_NIX="$(dirname ${BASH_SOURCE[0]})/source.nix"
+  sed -n "s/^$field: //p" <<< "$metadata" | head -n 1
+}
+
+fetch_linux_metadata() {
+  local architecture="$1"
 
-cat > "${SOURCE_NIX}" << _EOF_
-{
-  version = "$LATEST_VERSION";
-  src = {
-    url = "$DOWNLOAD_URL";
-    hash = "$HASH";
-  };
+  curl --fail --location --silent --show-error \
+    "$LINUX_REPOSITORY_URL/dists/stable/main/binary-$architecture/Packages.gz" \
+    | gzip --decompress --stdout
 }
-_EOF_
+
+DARWIN_XML=$(curl --fail --location --silent --show-error "$DARWIN_APPCAST_URL")
+DARWIN_VERSION=$(xmllint --xpath '/rss/channel/item[1]/*[local-name()="shortVersionString"]/text()' - <<< "$DARWIN_XML")
+DARWIN_URL=$(xmllint --xpath 'string(//item[1]/enclosure/@url)' - <<< "$DARWIN_XML")
+
+for pair in \
+  "x86_64-linux amd64" \
+  "aarch64-linux arm64"; do
+  read -r system architecture <<< "$pair"
+  metadata=$(fetch_linux_metadata "$architecture")
+
+  [[ $(get_field Package "$metadata") == chatgpt ]]
+  [[ $(get_field Architecture "$metadata") == "$architecture" ]]
+
+  version=$(get_field Version "$metadata")
+  filename=$(get_field Filename "$metadata")
+
+  if [[ "$system" == x86_64-linux ]]; then
+    AMD64_VERSION=$version
+    AMD64_URL="$LINUX_REPOSITORY_URL/$filename"
+  else
+    ARM64_VERSION=$version
+    ARM64_URL="$LINUX_REPOSITORY_URL/$filename"
+  fi
+done
+
+if [[ -f "$SOURCE_JSON" ]] && jq -e \
+  --arg darwin_version "$DARWIN_VERSION" \
+  --arg darwin_url "$DARWIN_URL" \
+  --arg amd64_version "$AMD64_VERSION" \
+  --arg amd64_url "$AMD64_URL" \
+  --arg arm64_version "$ARM64_VERSION" \
+  --arg arm64_url "$ARM64_URL" \
+  '.["aarch64-darwin"].version == $darwin_version
+    and .["aarch64-darwin"].src.url == $darwin_url
+    and .["x86_64-linux"].version == $amd64_version
+    and .["x86_64-linux"].src.url == $amd64_url
+    and .["aarch64-linux"].version == $arm64_version
+    and .["aarch64-linux"].src.url == $arm64_url' \
+  "$SOURCE_JSON" >/dev/null; then
+  echo "chatgpt is already up to date" >&2
+  exit 0
+fi
+
+DARWIN_HASH=$(nix --extra-experimental-features nix-command hash convert \
+  --hash-algo sha256 "$(nix-prefetch-url "$DARWIN_URL")")
+AMD64_HASH=$(nix --extra-experimental-features nix-command hash convert \
+  --hash-algo sha256 "$(nix-prefetch-url "$AMD64_URL")")
+ARM64_HASH=$(nix --extra-experimental-features nix-command hash convert \
+  --hash-algo sha256 "$(nix-prefetch-url "$ARM64_URL")")
+
+jq -n \
+  --arg darwin_version "$DARWIN_VERSION" \
+  --arg darwin_url "$DARWIN_URL" \
+  --arg darwin_hash "$DARWIN_HASH" \
+  --arg amd64_version "$AMD64_VERSION" \
+  --arg amd64_url "$AMD64_URL" \
+  --arg amd64_hash "$AMD64_HASH" \
+  --arg arm64_version "$ARM64_VERSION" \
+  --arg arm64_url "$ARM64_URL" \
+  --arg arm64_hash "$ARM64_HASH" \
+  '{
+    "aarch64-darwin": {
+      "version": $darwin_version,
+      "src": { "url": $darwin_url, "hash": $darwin_hash }
+    },
+    "aarch64-linux": {
+      "version": $arm64_version,
+      "src": { "url": $arm64_url, "hash": $arm64_hash }
+    },
+    "x86_64-linux": {
+      "version": $amd64_version,
+      "src": { "url": $amd64_url, "hash": $amd64_hash }
+    }
+  }' > "$SOURCE_JSON"
