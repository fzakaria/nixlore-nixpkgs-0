From: "ign1x" <ign1x@ign1x.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] chatgpt: support Linux at 26.924.22138
Date: Sat, 26 Sep 2026 09:24:13 +0000
Message-ID: <567112.patch.bf17b9ee9fed@nixpkgs.nixlore.dev>
In-Reply-To: <567112@nixpkgs.nixlore.dev>
References: <567112@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/567112/commits/bf17b9ee9fed2d94340c368de939c44e0c6170c8
X-GitHub-Login: Ign1x
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Package the official APT release on x86_64-linux and retain the existing macOS package.

Assisted-by: Codex (OpenAI GPT-6)
---
 maintainers/maintainer-list.nix         |   5 +
 pkgs/by-name/ch/chatgpt/linux.nix       | 130 ++++++++++++++++++++++++
 pkgs/by-name/ch/chatgpt/package.nix     |  83 ++++++++-------
 pkgs/by-name/ch/chatgpt/update-linux.sh |  30 ++++++
 4 files changed, 209 insertions(+), 39 deletions(-)
 create mode 100644 pkgs/by-name/ch/chatgpt/linux.nix
 create mode 100755 pkgs/by-name/ch/chatgpt/update-linux.sh

diff --git a/maintainers/maintainer-list.nix b/maintainers/maintainer-list.nix
index 44e6466a4f63..df915213a47e 100644
--- a/maintainers/maintainer-list.nix
+++ b/maintainers/maintainer-list.nix
@@ -12029,6 +12029,11 @@
     githubId = 55025025;
     name = "Feather Lin";
   };
+  ign1x = {
+    github = "Ign1x";
+    githubId = 115052661;
+    name = "Ign1x";
+  };
   igor-ramazanov = {
     email = "personal@igorramazanov.tech";
     github = "igor-ramazanov";
diff --git a/pkgs/by-name/ch/chatgpt/linux.nix b/pkgs/by-name/ch/chatgpt/linux.nix
new file mode 100644
index 000000000000..e7d9b43a3ead
--- /dev/null
+++ b/pkgs/by-name/ch/chatgpt/linux.nix
@@ -0,0 +1,130 @@
+{
+  alsa-lib,
+  at-spi2-atk,
+  at-spi2-core,
+  atk,
+  autoPatchelfHook,
+  cairo,
+  cups,
+  dbus,
+  dpkg,
+  expat,
+  fetchurl,
+  gdk-pixbuf,
+  glib,
+  gtk3,
+  lib,
+  libGL,
+  libdrm,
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
+  makeWrapper,
+  nspr,
+  nss,
+  openssl,
+  pango,
+  qt6Packages,
+  stdenv,
+  systemd,
+  tpm2-tss,
+}:
+stdenv.mkDerivation (finalAttrs: {
+  pname = "chatgpt";
+  version = "26.924.22138";
+  strictDeps = true;
+  __structuredAttrs = true;
+
+  src = fetchurl {
+    url = "https://persistent.oaistatic.com/codex-app-prod/linux/deb/pool/main/c/chatgpt/chatgpt_${finalAttrs.version}_amd64.deb";
+    hash = "sha256-zjuxqoLM3+MDetov2NGHeW6koNXtAx0OTsitzotwFOc=";
+  };
+
+  nativeBuildInputs = [
+    autoPatchelfHook
+    dpkg
+    makeWrapper
+  ];
+  buildInputs = [
+    alsa-lib
+    at-spi2-atk
+    at-spi2-core
+    atk
+    cairo
+    cups
+    dbus
+    expat
+    gdk-pixbuf
+    glib
+    gtk3
+    libGL
+    libdrm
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
+    openssl
+    pango
+    qt6Packages.qtbase
+    stdenv.cc.cc.lib
+    systemd
+    tpm2-tss
+  ];
+
+  dontUnpack = true;
+  dontStrip = true;
+  dontWrapQtApps = true;
+  # Qt5 and musl shims are bundled for other Linux environments.
+  autoPatchelfIgnoreMissingDeps = [
+    "libc.musl-x86_64.so.1"
+    "libQt5Core.so.5"
+    "libQt5Gui.so.5"
+    "libQt5Widgets.so.5"
+  ];
+
+  installPhase = ''
+    runHook preInstall
+
+    dpkg-deb -x "$src" "$out"
+    mv "$out/usr/lib" "$out/lib"
+    mv "$out/usr/share" "$out/share"
+    mkdir -p "$out/bin"
+    makeWrapper "$out/lib/chatgpt/ChatGPT" "$out/bin/chatgpt"
+    substituteInPlace "$out/share/applications/chatgpt.desktop" \
+      --replace-fail 'Exec=chatgpt' "Exec=$out/bin/chatgpt"
+    rm "$out/usr/bin/chatgpt"
+    rmdir "$out/usr/bin" "$out/usr"
+
+    runHook postInstall
+  '';
+
+  passthru.updateScript = ./update-linux.sh;
+
+  meta = {
+    description = "Desktop application for ChatGPT";
+    homepage = "https://openai.com/chatgpt/desktop/";
+    downloadPage = "https://persistent.oaistatic.com/codex-app-prod/linux/deb";
+    license = lib.licenses.unfree;
+    maintainers = with lib.maintainers; [ ign1x ];
+    mainProgram = "chatgpt";
+    platforms = [ "x86_64-linux" ];
+    sourceProvenance = with lib.sourceTypes; [ binaryNativeCode ];
+  };
+})
diff --git a/pkgs/by-name/ch/chatgpt/package.nix b/pkgs/by-name/ch/chatgpt/package.nix
index d9e32b3ae907..47e3659fe376 100644
--- a/pkgs/by-name/ch/chatgpt/package.nix
+++ b/pkgs/by-name/ch/chatgpt/package.nix
@@ -1,5 +1,7 @@
 {
+  callPackage,
   lib,
+  stdenv,
   stdenvNoCC,
   fetchurl,
   unzip,
@@ -8,42 +10,45 @@
 let
   source = import ./source.nix;
 in
-stdenvNoCC.mkDerivation {
-  pname = "chatgpt";
-  inherit (source) version;
-
-  src = fetchurl source.src;
-
-  strictDeps = true;
-  __structuredAttrs = true;
-
-  nativeBuildInputs = [
-    unzip
-  ];
-
-  sourceRoot = ".";
-
-  installPhase = ''
-    runHook preInstall
-
-    mkdir -p "$out/Applications"
-    mkdir -p "$out/bin"
-    cp -a ChatGPT.app "$out/Applications"
-    ln -s "$out/Applications/ChatGPT.app/Contents/MacOS/ChatGPT" "$out/bin/ChatGPT"
-
-    runHook postInstall
-  '';
-
-  passthru.updateScript = ./update.sh;
-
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
+if stdenv.hostPlatform.isLinux then
+  callPackage ./linux.nix { }
+else
+  stdenvNoCC.mkDerivation {
+    pname = "chatgpt";
+    inherit (source) version;
+
+    src = fetchurl source.src;
+
+    strictDeps = true;
+    __structuredAttrs = true;
+
+    nativeBuildInputs = [
+      unzip
+    ];
+
+    sourceRoot = ".";
+
+    installPhase = ''
+      runHook preInstall
+
+      mkdir -p "$out/Applications"
+      mkdir -p "$out/bin"
+      cp -a ChatGPT.app "$out/Applications"
+      ln -s "$out/Applications/ChatGPT.app/Contents/MacOS/ChatGPT" "$out/bin/ChatGPT"
+
+      runHook postInstall
+    '';
+
+    passthru.updateScript = ./update.sh;
+
+    meta = {
+      description = "Desktop application for ChatGPT";
+      homepage = "https://openai.com/chatgpt/desktop/";
+      changelog = "https://help.openai.com/en/articles/9703738-macos-app-release-notes";
+      license = lib.licenses.unfree;
+      maintainers = with lib.maintainers; [ wattmto ];
+      platforms = lib.platforms.darwin;
+      sourceProvenance = with lib.sourceTypes; [ binaryNativeCode ];
+      mainProgram = "ChatGPT";
+    };
+  }
diff --git a/pkgs/by-name/ch/chatgpt/update-linux.sh b/pkgs/by-name/ch/chatgpt/update-linux.sh
new file mode 100755
index 000000000000..b4f7706dc93d
--- /dev/null
+++ b/pkgs/by-name/ch/chatgpt/update-linux.sh
@@ -0,0 +1,30 @@
+#!/usr/bin/env nix-shell
+#!nix-shell -i bash -p curl coreutils common-updater-scripts
+set -euo pipefail
+
+packages_url='https://persistent.oaistatic.com/codex-app-prod/linux/deb/dists/stable/main/binary-amd64/Packages'
+read -r version filename digest < <(
+  curl --fail --silent --show-error --location "$packages_url" |
+    awk '
+      /^Package: / { matched = ($2 == "chatgpt") }
+      matched && /^Version: / { version = $2 }
+      matched && /^Filename: / { filename = $2 }
+      matched && /^SHA256: / { digest = $2 }
+      /^$/ {
+        if (matched && version != "" && filename != "" && digest != "")
+          print version, filename, digest
+        matched = 0; version = ""; filename = ""; digest = ""
+      }
+      END {
+        if (matched && version != "" && filename != "" && digest != "")
+          print version, filename, digest
+      }
+    ' | sort -V -k1,1 | tail -1
+)
+
+[[ "$version" =~ ^[0-9]+(\.[0-9]+)+$ ]] || exit 1
+[[ "$filename" == "pool/main/c/chatgpt/chatgpt_${version}_amd64.deb" ]] || exit 1
+[[ "$digest" =~ ^[[:xdigit:]]{64}$ ]] || exit 1
+
+hash="$(nix hash convert --hash-algo sha256 --to sri "$digest")"
+update-source-version chatgpt "$version" "$hash"
