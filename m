From: "Andreas Mielke" <gentoo-os@amielke.de>
To: nixpkgs@nixlore.dev
Subject: [PATCH 2/2] chatgpt: add Linux support
Date: Wed, 12 Aug 2026 12:00:46 +0000
Message-ID: <551852.patch.532a0b6c6aa6@nixpkgs.nixlore.dev>
In-Reply-To: <551852@nixpkgs.nixlore.dev>
References: <551852@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/551852/commits/532a0b6c6aa61d75b22ef0ebc9063925f6c56cd5
X-GitHub-Login: amielke
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Assisted-by: ChatGPT (GPT-5.6 Sol)
---
 pkgs/by-name/ch/chatgpt/chatgpt-launcher.sh |  87 ++++++++
 pkgs/by-name/ch/chatgpt/package.nix         | 214 +++++++++++++++++---
 pkgs/by-name/ch/chatgpt/source-linux.nix    |  19 ++
 pkgs/by-name/ch/chatgpt/update-linux.sh     |  50 +++++
 4 files changed, 341 insertions(+), 29 deletions(-)
 create mode 100644 pkgs/by-name/ch/chatgpt/chatgpt-launcher.sh
 create mode 100644 pkgs/by-name/ch/chatgpt/source-linux.nix
 create mode 100755 pkgs/by-name/ch/chatgpt/update-linux.sh

diff --git a/pkgs/by-name/ch/chatgpt/chatgpt-launcher.sh b/pkgs/by-name/ch/chatgpt/chatgpt-launcher.sh
new file mode 100644
index 000000000000..cb696b415521
--- /dev/null
+++ b/pkgs/by-name/ch/chatgpt/chatgpt-launcher.sh
@@ -0,0 +1,87 @@
+#!/bin/bash
+
+# SPDX-FileCopyrightText: 2026 Arch Linux Contributors
+# SPDX-License-Identifier: 0BSD
+
+set -euo pipefail
+
+app_root="@APP_ROOT@"
+app_version="@APP_VERSION@"
+
+user_flags=()
+ozone_flags=()
+
+config_home="${XDG_CONFIG_HOME:-}"
+if [[ -z "${config_home}" && -n "${HOME:-}" ]]; then
+  config_home="${HOME}/.config"
+fi
+
+if [[ -n "${config_home}" && -f "${config_home}/codex-flags.conf" ]]; then
+  while IFS= read -r flag_line || [[ -n "${flag_line}" ]]; do
+    flag_line="${flag_line%%#*}"
+    read -r -a flag_parts <<<"${flag_line}"
+    user_flags+=("${flag_parts[@]}")
+  done <"${config_home}/codex-flags.conf"
+fi
+
+# The bundled plugins live in the immutable Nix store. ChatGPT copies their
+# file modes into ~/.codex, which makes its staging directories read-only.
+# Use OpenAI's resource-path override with a small writable per-version cache.
+cache_home="${XDG_CACHE_HOME:-${HOME}/.cache}"
+cache_base="${cache_home}/openai-codex-desktop/${app_version}"
+cache_resources="${cache_base}/resources"
+
+source_plugins="${app_root}/resources/plugins/openai-bundled"
+target_plugins="${cache_resources}/plugins/openai-bundled"
+
+refresh_cache=false
+
+if [[ ! -f "${target_plugins}/.bundle-id" ]]; then
+  refresh_cache=true
+elif ! cmp -s \
+  "${source_plugins}/.bundle-id" \
+  "${target_plugins}/.bundle-id"; then
+  refresh_cache=true
+fi
+
+if [[ "${refresh_cache}" == true ]]; then
+  tmp_cache="${cache_base}.tmp.$$"
+
+  rm -rf "${tmp_cache}"
+  mkdir -p "${tmp_cache}/resources/plugins"
+
+  cp -a \
+    "${source_plugins}" \
+    "${tmp_cache}/resources/plugins/"
+
+  chmod -R u+w "${tmp_cache}"
+
+  if [[ -d "${cache_base}" ]]; then
+    chmod -R u+w "${cache_base}" 2>/dev/null || true
+    rm -rf "${cache_base}"
+  fi
+
+  mv "${tmp_cache}" "${cache_base}"
+fi
+
+export CODEX_ELECTRON_BUNDLED_PLUGINS_RESOURCES_PATH="${cache_resources}"
+
+# Use native Wayland rendering in Wayland sessions. Chromium's automatic Ozone
+# selection can otherwise fall back to XWayland.
+if [[ "${XDG_SESSION_TYPE:-}" == wayland || -n "${WAYLAND_DISPLAY:-}" ]]; then
+  ozone_flags=(--ozone-platform=wayland)
+fi
+
+# Explicit user settings override the automatic Wayland selection.
+for flag in "${user_flags[@]}" "$@"; do
+  case "${flag}" in
+    --ozone-platform=*|--ozone-platform-hint=*)
+      ozone_flags=()
+      ;;
+  esac
+done
+
+exec "${app_root}/ChatGPT" \
+  "${ozone_flags[@]}" \
+  "${user_flags[@]}" \
+  "$@"
diff --git a/pkgs/by-name/ch/chatgpt/package.nix b/pkgs/by-name/ch/chatgpt/package.nix
index 9799e446af64..fc994961c729 100644
--- a/pkgs/by-name/ch/chatgpt/package.nix
+++ b/pkgs/by-name/ch/chatgpt/package.nix
@@ -1,47 +1,203 @@
 {
   lib,
+  stdenv,
   stdenvNoCC,
   fetchurl,
   _7zz,
   undmg,
+  autoPatchelfHook,
+  dpkg,
+  makeWrapper,
+  alsa-lib,
+  at-spi2-core,
+  cairo,
+  dbus,
+  expat,
+  gdk-pixbuf,
+  glib,
+  gtk3,
+  cups,
+  libdrm,
+  libglvnd,
+  libnotify,
+  libusb1,
+  libxcb,
+  libxkbcommon,
+  mesa,
+  nspr,
+  nss,
+  openssl,
+  pango,
+  systemd,
+  libx11,
+  libxcomposite,
+  libxdamage,
+  libxext,
+  libxfixes,
+  libxrandr,
+  xdg-utils,
+  xz,
 }:
 
 let
-  source = import ./source.nix;
+  darwinSource = import ./source.nix;
+  linuxSource = import ./source-linux.nix;
+
+  commonMeta = {
+    description = "Desktop application for ChatGPT";
+    homepage = "https://" + "openai.com/chatgpt/desktop/";
+    license = lib.licenses.unfree;
+    maintainers = with lib.maintainers; [ amielke wattmto ];
+    sourceProvenance = with lib.sourceTypes; [ binaryNativeCode ];
+  };
 in
-stdenvNoCC.mkDerivation {
-  pname = "chatgpt";
-  inherit (source) version;
+if stdenv.hostPlatform.isDarwin then
+  stdenvNoCC.mkDerivation {
+    pname = "chatgpt";
+    inherit (darwinSource) version;
 
-  src = fetchurl source.src;
+    src = fetchurl darwinSource.src;
 
-  nativeBuildInputs = [
-    undmg
-  ];
+    nativeBuildInputs = [
+      undmg
+    ];
 
-  sourceRoot = ".";
+    sourceRoot = ".";
 
-  installPhase = ''
-    runHook preInstall
+    installPhase = ''
+      runHook preInstall
 
-    mkdir -p "$out/Applications"
-    mkdir -p "$out/bin"
-    cp -a ChatGPT.app "$out/Applications"
-    ln -s "$out/Applications/ChatGPT.app/Contents/MacOS/ChatGPT" "$out/bin/ChatGPT"
+      mkdir -p "$out/Applications"
+      mkdir -p "$out/bin"
+      cp -a ChatGPT.app "$out/Applications"
+      ln -s "$out/Applications/ChatGPT.app/Contents/MacOS/ChatGPT" "$out/bin/ChatGPT"
 
-    runHook postInstall
-  '';
+      runHook postInstall
+    '';
 
-  passthru.updateScript = ./update.sh;
+    passthru.updateScript = ./update.sh;
 
-  meta = {
-    description = "Desktop application for ChatGPT";
-    homepage = "https://openai.com/chatgpt/desktop/";
-    changelog = "https://help.openai.com/en/articles/9703738-macos-app-release-notes";
-    license = lib.licenses.unfree;
-    maintainers = with lib.maintainers; [ wattmto ];
-    platforms = lib.platforms.darwin;
-    sourceProvenance = with lib.sourceTypes; [ binaryNativeCode ];
-    mainProgram = "ChatGPT";
-  };
-}
+
+    meta = commonMeta // {
+      changelog = "https://" + "help.openai.com/en/articles/9703738-macos-app-release-notes";
+      platforms = lib.platforms.darwin;
+      mainProgram = "ChatGPT";
+    };
+  }
+else
+  let
+    source =
+      linuxSource.sources.${stdenv.hostPlatform.system}
+        or (throw "chatgpt: unsupported Linux platform ${stdenv.hostPlatform.system}");
+  in
+  stdenv.mkDerivation {
+    pname = "chatgpt";
+    inherit (linuxSource) version;
+
+    src = fetchurl source;
+
+    nativeBuildInputs = [
+      autoPatchelfHook
+      dpkg
+      makeWrapper
+    ];
+
+    autoPatchelfIgnoreMissingDeps = [
+      "libc.musl-x86_64.so.1"
+      "libQt5Core.so.5"
+      "libQt5Gui.so.5"
+      "libQt5Widgets.so.5"
+      "libQt6Core.so.6"
+      "libQt6Gui.so.6"
+      "libQt6Widgets.so.6"
+    ];
+
+    buildInputs = [
+      alsa-lib
+      at-spi2-core
+      cairo
+      dbus
+      expat
+      gdk-pixbuf
+      glib
+      gtk3
+      cups
+      libdrm
+      libglvnd
+      libnotify
+      libusb1
+      libxcb
+      libxkbcommon
+      mesa
+      nspr
+      nss
+      openssl
+      pango
+      systemd
+      libx11
+      libxcomposite
+      libxdamage
+      libxext
+      libxfixes
+      libxrandr
+      xz
+      stdenv.cc.cc.lib
+    ];
+
+    unpackPhase = ''
+      runHook preUnpack
+
+      dpkg-deb -x "$src" source
+
+      runHook postUnpack
+    '';
+
+    dontBuild = true;
+
+    installPhase = ''
+      runHook preInstall
+
+      mkdir -p "$out/bin" "$out/lib" "$out/share"
+
+      cp -r source/usr/lib/chatgpt "$out/lib/"
+
+      if [ -d source/usr/share ]; then
+        cp -r source/usr/share/. "$out/share/"
+      fi
+
+      install -Dm644 \
+        source/usr/share/pixmaps/chatgpt.png \
+        "$out/share/icons/hicolor/1024x1024/apps/chatgpt.png"
+
+      install -Dm755 ${./chatgpt-launcher.sh} "$out/bin/chatgpt"
+
+      substituteInPlace "$out/bin/chatgpt" \
+        --replace-fail "@APP_ROOT@" "$out/lib/chatgpt" \
+        --replace-fail "@APP_VERSION@" "${linuxSource.version}"
+
+      wrapProgram "$out/bin/chatgpt" \
+        --prefix PATH : ${lib.makeBinPath [ xdg-utils ]}
+
+      ln -s chatgpt "$out/bin/codex-desktop"
+
+      if [ -d "$out/share/applications" ]; then
+        for desktop in "$out"/share/applications/*.desktop; do
+          [ -e "$desktop" ] || continue
+          substituteInPlace "$desktop" \
+            --replace-warn "/usr/bin/chatgpt" "$out/bin/chatgpt"
+        done
+      fi
+
+      runHook postInstall
+    '';
+
+    passthru.updateScript = ./update-linux.sh;
+
+    meta = commonMeta // {
+      platforms = [
+        "x86_64-linux"
+        "aarch64-linux"
+      ];
+      mainProgram = "chatgpt";
+    };
+  }
diff --git a/pkgs/by-name/ch/chatgpt/source-linux.nix b/pkgs/by-name/ch/chatgpt/source-linux.nix
new file mode 100644
index 000000000000..a35774c1b797
--- /dev/null
+++ b/pkgs/by-name/ch/chatgpt/source-linux.nix
@@ -0,0 +1,19 @@
+{
+  version = "26.803.81509";
+
+  sources = {
+    x86_64-linux = {
+      url =
+        "https://"
+        + "persistent.oaistatic.com/codex-app-prod/linux/deb/latest/chatgpt_amd64.deb";
+      hash = "sha256-qb+Ro2j598Tuo4CCqfuPtGuNAFtxmm13FdLloZgsOOs=";
+    };
+
+    aarch64-linux = {
+      url =
+        "https://"
+        + "persistent.oaistatic.com/codex-app-prod/linux/deb/latest/chatgpt_arm64.deb";
+      hash = "sha256-84/MGU7KmrAyfcEMkjQGgernfF11Fk33ADhM4q2sy8E=";
+    };
+  };
+}
diff --git a/pkgs/by-name/ch/chatgpt/update-linux.sh b/pkgs/by-name/ch/chatgpt/update-linux.sh
new file mode 100755
index 000000000000..94073026d1e0
--- /dev/null
+++ b/pkgs/by-name/ch/chatgpt/update-linux.sh
@@ -0,0 +1,50 @@
+#!/usr/bin/env nix-shell
+#!nix-shell -i bash -p curl dpkg nix
+
+set -euo pipefail
+
+BASE_URL="https://persistent.oaistatic.com/codex-app-prod/linux/deb/latest"
+
+TMPDIR="$(mktemp -d)"
+trap 'rm -rf "$TMPDIR"' EXIT
+
+AMD64_URL="$BASE_URL/chatgpt_amd64.deb"
+ARM64_URL="$BASE_URL/chatgpt_arm64.deb"
+
+curl -L "$AMD64_URL" -o "$TMPDIR/chatgpt_amd64.deb"
+curl -L "$ARM64_URL" -o "$TMPDIR/chatgpt_arm64.deb"
+
+VERSION="$(dpkg-deb -f "$TMPDIR/chatgpt_amd64.deb" Version)"
+ARM_VERSION="$(dpkg-deb -f "$TMPDIR/chatgpt_arm64.deb" Version)"
+
+if [[ "$VERSION" != "$ARM_VERSION" ]]; then
+  echo "Version mismatch: amd64=$VERSION arm64=$ARM_VERSION" >&2
+  exit 1
+fi
+
+AMD64_HASH="$(nix hash file --type sha256 --sri "$TMPDIR/chatgpt_amd64.deb")"
+ARM64_HASH="$(nix hash file --type sha256 --sri "$TMPDIR/chatgpt_arm64.deb")"
+
+SOURCE_NIX="$(dirname "${BASH_SOURCE[0]}")/source-linux.nix"
+
+cat > "$SOURCE_NIX" <<EOF2
+{
+  version = "$VERSION";
+
+  sources = {
+    x86_64-linux = {
+      url =
+        "https://"
+        + "persistent.oaistatic.com/codex-app-prod/linux/deb/latest/chatgpt_amd64.deb";
+      hash = "$AMD64_HASH";
+    };
+
+    aarch64-linux = {
+      url =
+        "https://"
+        + "persistent.oaistatic.com/codex-app-prod/linux/deb/latest/chatgpt_arm64.deb";
+      hash = "$ARM64_HASH";
+    };
+  };
+}
+EOF2
