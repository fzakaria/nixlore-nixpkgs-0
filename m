From: "Vinicius Deolindo" <git@vini.cat>
To: nixpkgs@nixlore.dev
Subject: [PATCH 2/2] linear: init at 1.30.2
Date: Sat, 16 May 2026 21:00:50 +0000
Message-ID: <521092.patch.69b0df04a0a1@nixpkgs.nixlore.dev>
In-Reply-To: <521092@nixpkgs.nixlore.dev>
References: <521092@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/521092/commits/69b0df04a0a1c4f7c025a066a997d432f4df3b8f
X-GitHub-Login: iniw
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/by-name/li/linear/package.nix | 48 ++++++++++++++++++++++++++++++
 pkgs/by-name/li/linear/update.sh   | 18 +++++++++++
 2 files changed, 66 insertions(+)
 create mode 100644 pkgs/by-name/li/linear/package.nix
 create mode 100755 pkgs/by-name/li/linear/update.sh

diff --git a/pkgs/by-name/li/linear/package.nix b/pkgs/by-name/li/linear/package.nix
new file mode 100644
index 000000000000..a0c8816a50bd
--- /dev/null
+++ b/pkgs/by-name/li/linear/package.nix
@@ -0,0 +1,48 @@
+{
+  lib,
+  stdenvNoCC,
+  fetchurl,
+  _7zz,
+}:
+
+stdenvNoCC.mkDerivation (finalAttrs: {
+  pname = "linear";
+  version = "1.30.2";
+
+  src = fetchurl {
+    url = "https://releases.linear.app/Linear-${finalAttrs.version}-universal.dmg";
+    hash = "sha256-udtN7sOnbT1B684q/JhPFGq8mYvhc5CbTxuJi6NYFac=";
+  };
+
+  strictDeps = true;
+  __structuredAttrs = true;
+
+  nativeBuildInputs = [ _7zz ];
+
+  sourceRoot = "Linear";
+
+  # -snld prevents "ERROR: Dangerous symbolic link path was ignored".
+  # -xr'!*:com.apple.*' prevents macOS extended attributes from being
+  # extracted as regular files, which corrupts the .app bundle.
+  unpackCmd = "7zz x -snld -xr'!*:com.apple.*' $curSrc";
+
+  installPhase = ''
+    runHook preInstall
+
+    mkdir -p "$out/Applications"
+    cp -R Linear.app "$out/Applications"
+
+    runHook postInstall
+  '';
+
+  passthru.updateScript = ./update.sh;
+
+  meta = {
+    description = "App to manage software development and track bugs";
+    homepage = "https://linear.app/";
+    license = lib.licenses.unfree;
+    maintainers = with lib.maintainers; [ iniw ];
+    platforms = lib.platforms.darwin;
+    sourceProvenance = with lib.sourceTypes; [ binaryNativeCode ];
+  };
+})
diff --git a/pkgs/by-name/li/linear/update.sh b/pkgs/by-name/li/linear/update.sh
new file mode 100755
index 000000000000..c6ee30c2ac3a
--- /dev/null
+++ b/pkgs/by-name/li/linear/update.sh
@@ -0,0 +1,18 @@
+#!/usr/bin/env nix-shell
+#!nix-shell -i bash -p coreutils curl gnugrep common-updater-scripts
+#shellcheck shell=bash
+
+set -eu -o pipefail
+
+source_url="https://releases.linear.app/mac"
+
+version="$(curl -L -I "$source_url" | grep -ioE 'filename="Linear-[0-9]+(\.[0-9]+)*-universal\.dmg"' | grep -oE '[0-9]+(\.[0-9]+)*')"
+
+if [[ -z $version ]]; then
+  echo "Could not find the latest Linear version in release headers" >&2
+  exit 1
+fi
+
+hash=$(nix --extra-experimental-features nix-command hash convert --to sri --hash-algo sha256 "$(nix-prefetch-url --type sha256 "https://releases.linear.app/Linear-${version}-universal.dmg")")
+
+update-source-version linear "$version" "$hash" --ignore-same-version
