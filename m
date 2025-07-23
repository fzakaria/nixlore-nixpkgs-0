From: "Noa Virellia" <cmiki@amono.me>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] orbstack: init at 1.11.3
Date: Wed, 23 Jul 2025 08:01:21 +0000
Message-ID: <427676.patch.0574164fcd9c@nixpkgs.nixlore.dev>
In-Reply-To: <427676@nixpkgs.nixlore.dev>
References: <427676@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/427676/commits/0574164fcd9c263533fe9fd7bdacd43f8806cb09
X-GitHub-Login: pelikanade
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Co-authored-by: Sizhe Zhao <prc.zhao@outlook.com>
---
 pkgs/by-name/or/orbstack/package.nix | 81 ++++++++++++++++++++++++++++
 pkgs/by-name/or/orbstack/update.sh   | 24 +++++++++
 2 files changed, 105 insertions(+)
 create mode 100644 pkgs/by-name/or/orbstack/package.nix
 create mode 100755 pkgs/by-name/or/orbstack/update.sh

diff --git a/pkgs/by-name/or/orbstack/package.nix b/pkgs/by-name/or/orbstack/package.nix
new file mode 100644
index 000000000000..b3b0e52bad14
--- /dev/null
+++ b/pkgs/by-name/or/orbstack/package.nix
@@ -0,0 +1,81 @@
+{
+  lib,
+  stdenvNoCC,
+  fetchurl,
+  _7zz,
+}:
+let
+  inherit (stdenvNoCC.hostPlatform) system;
+  version = "1.11.3-19358";
+  version' = lib.replaceString "-" "_" version;
+  sources = {
+    aarch64-darwin = fetchurl {
+      url = "https://cdn-updates.orbstack.dev/arm64/OrbStack_v${version'}_arm64.dmg";
+      hash = "sha256-/zujkmctMdJUm3d7Rjjeic8QrvWSlEAUhjFgouBXeNw=";
+    };
+    x86_64-darwin = fetchurl {
+      url = "https://cdn-updates.orbstack.dev/amd64/OrbStack_v${version'}_amd64.dmg";
+      hash = "sha256-oLOTKekDU880p9DtzcR/muwzPuFA3vu789aEYNFbcx8=";
+    };
+  };
+in
+stdenvNoCC.mkDerivation {
+  pname = "orbstack";
+  inherit version;
+
+  src = sources.${system} or (throw "unsupported system ${system}");
+
+  # fix "ERROR: Dangerous symbolic link path was ignored"
+  unpackCmd = "7zz x -snld $curSrc";
+
+  nativeBuildInputs = [ _7zz ];
+
+  sourceRoot = ".";
+
+  installPhase = ''
+    runHook preInstall
+
+    # Fix "this app is damaged and can't be opened"
+    #
+    # When extracting an APFS .dmg with 7zz (7-Zip), it may incorrectly turn
+    # macOS extended attributes (like quarantine or macl) into real files:
+    #   Info.plist:com.apple.quarantine
+    #   Info.plist:com.apple.macl
+    #
+    # These bogus files corrupt the .app bundle and prevent it from launching.
+    # Delete them to restore proper behavior.
+    find OrbStack.app -name '*:com.apple.*' -delete
+
+    mkdir -p "$out/Applications"
+    cp -R OrbStack.app "$out/Applications"
+
+    mkdir -p "$out/bin"
+    for bindir in bin xbin; do
+      for binary in "$out/Applications/OrbStack.app/Contents/MacOS/$bindir"/*; do
+        if [[ -f "$binary" ]]; then
+          ln -s "$binary" "$out/bin/$(basename "$binary")"
+        fi
+      done
+    done
+
+    runHook postInstall
+  '';
+
+  passthru = {
+    inherit sources;
+    updateScript = ./update.sh;
+  };
+
+  meta = {
+    changelog = "https://docs.orbstack.dev/release-notes#${
+      builtins.replaceStrings [ "." ] [ "-" ] version
+    }";
+    description = "Fast, light, and easy way to run Docker containers and Linux machines";
+    homepage = "https://orbstack.dev/";
+    license = lib.licenses.unfree;
+    mainProgram = "orb";
+    maintainers = with lib.maintainers; [ asterismono ];
+    platforms = lib.platforms.darwin;
+    sourceProvenance = with lib.sourceTypes; [ binaryNativeCode ];
+  };
+}
diff --git a/pkgs/by-name/or/orbstack/update.sh b/pkgs/by-name/or/orbstack/update.sh
new file mode 100755
index 000000000000..a161903a77c7
--- /dev/null
+++ b/pkgs/by-name/or/orbstack/update.sh
@@ -0,0 +1,24 @@
+#!/usr/bin/env nix-shell
+#!nix-shell -i bash -p curl common-updater-scripts
+#shellcheck shell=bash
+
+set -eu -o pipefail
+
+update_arch() {
+  local arch="$1"
+  local system="$2"
+
+  local source_url
+  source_url="$(curl -L -I "https://orbstack.dev/download/stable/latest/$arch" | grep -i "location:" | awk '{print $2}' | tr -d '\r')"
+
+  local version
+  version="$(echo "$source_url" | grep -o '\([0-9]\+\.\)\{2\}[0-9]\+_[0-9]\+' | sed 's/_/-/')"
+
+  local hash
+  hash=$(nix --extra-experimental-features nix-command hash convert --to sri --hash-algo sha256 "$(nix-prefetch-url --type sha256 "$source_url")")
+
+  update-source-version orbstack "$version" "$hash" --system="$system" --source-key="sources.$system" --ignore-same-version
+}
+
+update_arch "arm64" "aarch64-darwin"
+update_arch "amd64" "x86_64-darwin"
