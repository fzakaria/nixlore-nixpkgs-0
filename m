From: "Rolando Cobis" <cobiscalleja@gmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/2] chatgpt: add Linux support
Date: Thu, 08 Oct 2026 19:00:32 +0000
Message-ID: <571829.patch.c8e66864d4a2@nixpkgs.nixlore.dev>
In-Reply-To: <571829@nixpkgs.nixlore.dev>
References: <571829@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/571829/commits/c8e66864d4a25f6b93038d40719659f8b48102f5
X-GitHub-Login: cRolandoJr
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Assisted-by: ChatGPT (OpenAI GPT-6)
---
 maintainers/maintainer-list.nix         |   6 +
 pkgs/by-name/ch/chatgpt/darwin.nix      |  49 ++++++++
 pkgs/by-name/ch/chatgpt/linux.nix       | 153 ++++++++++++++++++++++++
 pkgs/by-name/ch/chatgpt/package.nix     |  49 +-------
 pkgs/by-name/ch/chatgpt/source.nix      |   7 --
 pkgs/by-name/ch/chatgpt/update-linux.sh |  52 ++++++++
 pkgs/by-name/ch/chatgpt/update.sh       |  21 ++--
 7 files changed, 273 insertions(+), 64 deletions(-)
 create mode 100644 pkgs/by-name/ch/chatgpt/darwin.nix
 create mode 100644 pkgs/by-name/ch/chatgpt/linux.nix
 delete mode 100644 pkgs/by-name/ch/chatgpt/source.nix
 create mode 100755 pkgs/by-name/ch/chatgpt/update-linux.sh

diff --git a/maintainers/maintainer-list.nix b/maintainers/maintainer-list.nix
index f3254c6d38d6..190ea8bf8cb7 100644
--- a/maintainers/maintainer-list.nix
+++ b/maintainers/maintainer-list.nix
@@ -6033,6 +6033,12 @@
     githubId = 4162215;
     keys = [ { fingerprint = "CE97 9DEE 904C 26AA 3716  78C2 96A4 38F9 EE72 572F"; } ];
   };
+  crolandojr = {
+    name = "Rolando Cobis";
+    email = "cobiscalleja@gmail.com";
+    github = "cRolandoJr";
+    githubId = 128267567;
+  };
   croots = {
     name = "Cameron Roots";
     github = "croots";
diff --git a/pkgs/by-name/ch/chatgpt/darwin.nix b/pkgs/by-name/ch/chatgpt/darwin.nix
new file mode 100644
index 000000000000..6fb7bdcd30bc
--- /dev/null
+++ b/pkgs/by-name/ch/chatgpt/darwin.nix
@@ -0,0 +1,49 @@
+{
+  lib,
+  stdenvNoCC,
+  fetchurl,
+  unzip,
+}:
+
+stdenvNoCC.mkDerivation {
+  pname = "chatgpt";
+  version = "26.930.41038";
+
+  src = fetchurl {
+    url = "https://persistent.oaistatic.com/codex-app-prod/ChatGPT-darwin-arm64-26.930.41038.zip";
+    hash = "sha256-9s9NLptpru+jOt2kvNGi0wY1f1JToaxgSXAIcMKN0Mc=";
+  };
+
+  strictDeps = true;
+  __structuredAttrs = true;
+
+  nativeBuildInputs = [
+    unzip
+  ];
+
+  sourceRoot = ".";
+
+  installPhase = ''
+    runHook preInstall
+
+    mkdir -p "$out/Applications"
+    mkdir -p "$out/bin"
+    cp -a ChatGPT.app "$out/Applications"
+    ln -s "$out/Applications/ChatGPT.app/Contents/MacOS/ChatGPT" "$out/bin/ChatGPT"
+
+    runHook postInstall
+  '';
+
+  passthru.updateScript = ./update.sh;
+
+  meta = {
+    description = "Desktop application for ChatGPT";
+    homepage = "https://openai.com/chatgpt/desktop/";
+    changelog = "https://help.openai.com/en/articles/9703738-macos-app-release-notes";
+    license = lib.licenses.unfree;
+    maintainers = with lib.maintainers; [ wattmto ];
+    platforms = lib.platforms.darwin;
+    sourceProvenance = with lib.sourceTypes; [ binaryNativeCode ];
+    mainProgram = "ChatGPT";
+  };
+}
diff --git a/pkgs/by-name/ch/chatgpt/linux.nix b/pkgs/by-name/ch/chatgpt/linux.nix
new file mode 100644
index 000000000000..daafedd26b5e
--- /dev/null
+++ b/pkgs/by-name/ch/chatgpt/linux.nix
@@ -0,0 +1,153 @@
+{
+  asar,
+  glibc,
+  lib,
+  stdenvNoCC,
+  fetchurl,
+  autoPatchelfHook,
+  dpkg,
+  makeWrapper,
+  libgcc,
+  alsa-lib,
+  at-spi2-atk,
+  atk,
+  cairo,
+  cups,
+  dbus,
+  expat,
+  gdk-pixbuf,
+  glib,
+  gtk3,
+  libgbm,
+  libglvnd,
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
+  udev,
+  libusb1,
+  openssl,
+  tpm2-tss,
+  stdenv,
+}:
+
+stdenvNoCC.mkDerivation {
+  pname = "chatgpt";
+  version = "26.1002.52244";
+
+  src = fetchurl {
+    url = "https://persistent.oaistatic.com/codex-app-prod/linux/deb/latest/chatgpt_amd64.deb";
+    hash = "sha256-lJjkFxMaJ4vONb//YnXSUsDTMvF6/AMT4LeCdJ9NNIo=";
+  };
+
+  strictDeps = true;
+  __structuredAttrs = true;
+
+  nativeBuildInputs = [
+    autoPatchelfHook
+    dpkg
+    makeWrapper
+    asar
+  ];
+
+  buildInputs = [
+    libgcc
+    alsa-lib
+    at-spi2-atk
+    atk
+    cairo
+    cups
+    dbus
+    expat
+    gdk-pixbuf
+    glib
+    gtk3
+    libgbm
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
+    udev
+    libusb1
+    openssl
+    tpm2-tss
+    libglvnd
+  ];
+
+  autoPatchelfIgnoreMissingDeps = [
+    "libc.musl-x86_64.so.1"
+
+    "libQt5Core.so.5"
+    "libQt5Gui.so.5"
+    "libQt5Widgets.so.5"
+
+    "libQt6Core.so.6"
+    "libQt6Gui.so.6"
+    "libQt6Widgets.so.6"
+
+  ];
+
+  dontUnpack = true;
+
+  installPhase = ''
+    runHook preInstall
+
+    dpkg --fsys-tarfile $src | tar --extract
+
+    substituteInPlace \
+      usr/lib/chatgpt/resources/cua_node/lib/node_modules/detect-libc/lib/filesystem.js \
+      --replace-fail "/usr/bin/ldd" "${glibc.bin}/bin/ldd"
+
+    asar extract usr/lib/chatgpt/resources/app.asar app-asar
+
+    substituteInPlace \
+      app-asar/node_modules/@parcel/watcher/node_modules/detect-libc/lib/filesystem.js \
+      --replace-fail "/usr/bin/ldd" "${glibc.bin}/bin/ldd"
+
+    asar pack app-asar usr/lib/chatgpt/resources/app.asar
+
+    mkdir -p $out
+    mv usr/* $out/
+
+    runHook postInstall
+  '';
+
+  postFixup = ''
+    wrapProgram $out/bin/chatgpt \
+      --prefix LD_LIBRARY_PATH : ${
+        lib.makeLibraryPath [
+          libglvnd
+          stdenv.cc.cc.lib
+        ]
+      }
+  '';
+
+  passthru.updateScript = ./update-linux.sh;
+
+  meta = {
+    description = "Desktop application for ChatGPT";
+    homepage = "https://openai.com/chatgpt/desktop/";
+    license = lib.licenses.unfree;
+    maintainers = with lib.maintainers; [
+      wattmto
+      crolandojr
+    ];
+    platforms = [ "x86_64-linux" ];
+    sourceProvenance = with lib.sourceTypes; [ binaryNativeCode ];
+    mainProgram = "chatgpt";
+  };
+}
diff --git a/pkgs/by-name/ch/chatgpt/package.nix b/pkgs/by-name/ch/chatgpt/package.nix
index d9e32b3ae907..ba709207f8b2 100644
--- a/pkgs/by-name/ch/chatgpt/package.nix
+++ b/pkgs/by-name/ch/chatgpt/package.nix
@@ -1,49 +1,6 @@
 {
-  lib,
-  stdenvNoCC,
-  fetchurl,
-  unzip,
+  stdenv,
+  callPackage,
 }:
 
-let
-  source = import ./source.nix;
-in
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
+callPackage (if stdenv.hostPlatform.isDarwin then ./darwin.nix else ./linux.nix) { }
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
diff --git a/pkgs/by-name/ch/chatgpt/update-linux.sh b/pkgs/by-name/ch/chatgpt/update-linux.sh
new file mode 100755
index 000000000000..605bf4b8855f
--- /dev/null
+++ b/pkgs/by-name/ch/chatgpt/update-linux.sh
@@ -0,0 +1,52 @@
+#!/usr/bin/env nix-shell
+#!nix-shell -i bash -p curl dpkg coreutils common-updater-scripts
+#shellcheck shell=bash
+
+set -euo pipefail
+
+URL="https://persistent.oaistatic.com/codex-app-prod/linux/deb/latest/chatgpt_amd64.deb"
+PACKAGE_NIX="$(dirname "${BASH_SOURCE[0]}")/linux.nix"
+
+TMP_DIR="$(mktemp -d)"
+trap 'rm -rf "$TMP_DIR"' EXIT
+
+echo "Downloading ChatGPT Linux..."
+
+if [[ -n "${CHATGPT_DEB_FILE:-}" ]]; then
+  cp -- "$CHATGPT_DEB_FILE" "$TMP_DIR/chatgpt.deb"
+else
+  curl --fail --location --show-error --silent \
+    "$URL" \
+    --output "$TMP_DIR/chatgpt.deb"
+fi
+
+PACKAGE="$(dpkg-deb --field "$TMP_DIR/chatgpt.deb" Package)"
+VERSION="$(dpkg-deb --field "$TMP_DIR/chatgpt.deb" Version)"
+ARCH="$(dpkg-deb --field "$TMP_DIR/chatgpt.deb" Architecture)"
+
+if [[ "$PACKAGE" != "chatgpt" || "$ARCH" != "amd64" || -z "$VERSION" ]]; then
+  echo "Unexpected Debian package metadata" >&2
+  exit 1
+fi
+
+HASH="$(nix --extra-experimental-features nix-command hash file \
+  --type sha256 "$TMP_DIR/chatgpt.deb")"
+
+echo "Version: $VERSION"
+echo "Hash: $HASH"
+
+CURRENT_VERSION="$(nix-instantiate --system x86_64-linux --eval --raw -A chatgpt.version)"
+CURRENT_HASH="$(nix-instantiate --system x86_64-linux --eval --raw -A chatgpt.src.drvAttrs.outputHash)"
+
+if [[ "$VERSION" == "$CURRENT_VERSION" && "$HASH" == "$CURRENT_HASH" ]]; then
+  echo "ChatGPT Linux is already up to date."
+  exit 0
+fi
+
+update-source-version \
+  chatgpt \
+  "$VERSION" \
+  "$HASH" \
+  --system=x86_64-linux \
+  --file="$PACKAGE_NIX" \
+  --ignore-same-version
diff --git a/pkgs/by-name/ch/chatgpt/update.sh b/pkgs/by-name/ch/chatgpt/update.sh
index 37fc5cf5d264..ccf5458e7fe7 100755
--- a/pkgs/by-name/ch/chatgpt/update.sh
+++ b/pkgs/by-name/ch/chatgpt/update.sh
@@ -1,5 +1,5 @@
 #!/usr/bin/env nix-shell
-#!nix-shell -i bash -p curl libxml2
+#!nix-shell -i bash -p curl libxml2 common-updater-scripts
 
 XML_URL="https://persistent.oaistatic.com/codex-app-prod/appcast.xml"
 
@@ -10,14 +10,13 @@ DOWNLOAD_URL=$(echo "$XML_DATA" | xmllint --xpath 'string(//item[1]/enclosure/@u
 
 HASH=$(nix-prefetch-url $DOWNLOAD_URL | xargs nix --extra-experimental-features nix-command hash convert --hash-algo sha256)
 
-SOURCE_NIX="$(dirname ${BASH_SOURCE[0]})/source.nix"
+PACKAGE_NIX="$(dirname "${BASH_SOURCE[0]}")/darwin.nix"
 
-cat > "${SOURCE_NIX}" << _EOF_
-{
-  version = "$LATEST_VERSION";
-  src = {
-    url = "$DOWNLOAD_URL";
-    hash = "$HASH";
-  };
-}
-_EOF_
+update-source-version \
+  chatgpt \
+  "$LATEST_VERSION" \
+  "$HASH" \
+  "$DOWNLOAD_URL" \
+  --system=aarch64-darwin \
+  --file="$PACKAGE_NIX" \
+  --ignore-same-version
