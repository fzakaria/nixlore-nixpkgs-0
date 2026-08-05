From: "Sebastian Preisner" <preisner@puzzle-itc.de>
To: nixpkgs@nixlore.dev
Subject: [PATCH 2/2] orca-ide: init at 1.4.173
Date: Wed, 05 Aug 2026 19:06:13 +0000
Message-ID: <549631.patch.55ded189c635@nixpkgs.nixlore.dev>
In-Reply-To: <549631@nixpkgs.nixlore.dev>
References: <549631@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/549631/commits/55ded189c6350b2620723d4cc2ae776c43e05060
X-GitHub-Login: kreativmonkey
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Assisted-by: Claude Code (claude-sonnet-5)
---
 pkgs/by-name/or/orca-ide/package.nix | 61 ++++++++++++++++++++++++++++
 pkgs/by-name/or/orca-ide/update.sh   | 28 +++++++++++++
 2 files changed, 89 insertions(+)
 create mode 100644 pkgs/by-name/or/orca-ide/package.nix
 create mode 100755 pkgs/by-name/or/orca-ide/update.sh

diff --git a/pkgs/by-name/or/orca-ide/package.nix b/pkgs/by-name/or/orca-ide/package.nix
new file mode 100644
index 000000000000..958ae4eba051
--- /dev/null
+++ b/pkgs/by-name/or/orca-ide/package.nix
@@ -0,0 +1,61 @@
+{
+  lib,
+  stdenv,
+  appimageTools,
+  fetchurl,
+  makeWrapper,
+}:
+let
+  pname = "orca-ide";
+  version = "1.4.173";
+  sources = {
+    x86_64-linux = {
+      url = "https://github.com/stablyai/orca/releases/download/v${version}/orca-linux.AppImage";
+      hash = "sha256-+pAiq3aewtqNTPpj34F8tUtIg2D81Edc+Yxa1Pb8dUQ=";
+    };
+    aarch64-linux = {
+      url = "https://github.com/stablyai/orca/releases/download/v${version}/orca-linux-arm64.AppImage";
+      hash = "sha256-TdvTWiDb6gBti3RW2hGPeu0Ehe4XiEzTr1MtFv69U6Y=";
+    };
+  };
+  src = fetchurl (
+    sources.${stdenv.hostPlatform.system}
+      or (throw "orca-ide: unsupported system ${stdenv.hostPlatform.system}")
+  );
+  appimageContents = appimageTools.extract { inherit pname version src; };
+in
+appimageTools.wrapType2 {
+  inherit pname version src;
+  nativeBuildInputs = [ makeWrapper ];
+
+  extraInstallCommands = ''
+    install -m 444 -D ${appimageContents}/orca-ide.desktop \
+      -t $out/share/applications
+    substituteInPlace $out/share/applications/orca-ide.desktop \
+      --replace-fail "Exec=AppRun --no-sandbox %U" "Exec=orca-ide %U"
+    install -m 444 -D ${appimageContents}/orca-ide.png \
+      $out/share/icons/hicolor/512x512/apps/orca-ide.png
+    wrapProgram $out/bin/${pname} \
+      --add-flags "\''${NIXOS_OZONE_WL:+\''${WAYLAND_DISPLAY:+--ozone-platform-hint=auto --enable-features=WaylandWindowDecorations --enable-wayland-ime=true}}"
+  '';
+
+  extraPkgs = pkgs: [ pkgs.procps ];
+
+  passthru.updateScript = ./update.sh;
+
+  meta = {
+    description = "ADE for working with a fleet of parallel AI coding agents in isolated git worktrees";
+    homepage = "https://onorca.dev/";
+    changelog = "https://github.com/stablyai/orca/releases/tag/v${version}";
+    license = lib.licenses.mit;
+    sourceProvenance = [ lib.sourceTypes.binaryNativeCode ];
+    maintainers = with lib.maintainers; [
+      kreativmonkey
+    ];
+    mainProgram = pname;
+    platforms = [
+      "x86_64-linux"
+      "aarch64-linux"
+    ];
+  };
+}
diff --git a/pkgs/by-name/or/orca-ide/update.sh b/pkgs/by-name/or/orca-ide/update.sh
new file mode 100755
index 000000000000..dd5943591348
--- /dev/null
+++ b/pkgs/by-name/or/orca-ide/update.sh
@@ -0,0 +1,28 @@
+#!/usr/bin/env nix-shell
+#!nix-shell -i bash -p curl jq common-updater-scripts
+#shellcheck shell=bash
+
+set -eu -o pipefail
+
+release_data=$(curl -sSfL "https://api.github.com/repos/stablyai/orca/releases/latest")
+version=$(jq -r '.tag_name[1:]' <<<"$release_data")
+
+# GitHub records a SHA-256 digest for every release asset at upload time, so the
+# hashes can be read from the API instead of downloading ~390 MiB of AppImages.
+asset_hash() {
+    local digest
+    digest=$(jq -r --arg name "$1" '.assets[] | select(.name == $name) | .digest' <<<"$release_data")
+    if [[ $digest != sha256:* ]]; then
+        echo "orca-ide: no sha256 digest published for asset '$1'" >&2
+        return 1
+    fi
+    nix-hash --to-sri --type sha256 "${digest#sha256:}"
+}
+
+hash_x86_64=$(asset_hash "orca-linux.AppImage")
+hash_aarch64=$(asset_hash "orca-linux-arm64.AppImage")
+
+update-source-version orca-ide "$version" "$hash_x86_64" \
+    --system=x86_64-linux --ignore-same-version
+update-source-version orca-ide "$version" "$hash_aarch64" \
+    --system=aarch64-linux --ignore-same-version
