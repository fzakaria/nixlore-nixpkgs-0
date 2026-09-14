From: "brohamgoham" <80609236+brohamgoham@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 2/3] grok-bot: init at 0.51.0
Date: Mon, 14 Sep 2026 22:31:41 +0000
Message-ID: <563360.patch.d6b0408c49cc@nixpkgs.nixlore.dev>
In-Reply-To: <563360@nixpkgs.nixlore.dev>
References: <563360@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/563360/commits/d6b0408c49cc34d9adae24bfa20246da0f44e05b
X-GitHub-Login: brohamgoham
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Package the official Linux Debian artifacts using nixpkgs Electron 42.
Keep the desktop URI handlers and point Exec at the absolute Nix wrapper.
Include an update script for both x86_64-linux and aarch64-linux.

Based on Dreaming-Codes' package recipe in NixOS/nixpkgs#558990 and
commit 12f2bd5b76a20425fa17262663bb77cfd8121c8e, with the release update,
desktop launcher fix, and brohamgoham maintainership added here.

Co-authored-by: DreamingCodes <me@dreaming.codes>
Assisted-by: Codex (GPT-6)
---
 pkgs/by-name/gr/grok-bot/package.nix  | 105 ++++++++++++++++++++++++++
 pkgs/by-name/gr/grok-bot/sources.json |  14 ++++
 pkgs/by-name/gr/grok-bot/update.sh    |  42 +++++++++++
 3 files changed, 161 insertions(+)
 create mode 100644 pkgs/by-name/gr/grok-bot/package.nix
 create mode 100644 pkgs/by-name/gr/grok-bot/sources.json
 create mode 100755 pkgs/by-name/gr/grok-bot/update.sh

diff --git a/pkgs/by-name/gr/grok-bot/package.nix b/pkgs/by-name/gr/grok-bot/package.nix
new file mode 100644
index 000000000000..b5ad967e7d0d
--- /dev/null
+++ b/pkgs/by-name/gr/grok-bot/package.nix
@@ -0,0 +1,105 @@
+{
+  lib,
+  stdenv,
+  fetchurl,
+  dpkg,
+  autoPatchelfHook,
+  makeShellWrapper,
+  electron_42,
+  addDriverRunpath,
+  xdg-utils,
+  commandLineArgs ? "",
+}:
+
+let
+  sourcesJson = lib.importJSON ./sources.json;
+  sources = lib.mapAttrs (
+    _: info:
+    fetchurl {
+      inherit (info) url hash;
+    }
+  ) sourcesJson.sources;
+
+  source =
+    sources.${stdenv.hostPlatform.system}
+      or (throw "Unsupported system: ${stdenv.hostPlatform.system}");
+in
+stdenv.mkDerivation {
+  pname = "grok-bot";
+  inherit (sourcesJson) version;
+
+  src = source;
+
+  strictDeps = true;
+  __structuredAttrs = true;
+
+  nativeBuildInputs = [
+    dpkg
+    autoPatchelfHook
+    makeShellWrapper
+  ];
+
+  buildInputs = [
+    stdenv.cc.cc.lib
+  ];
+
+  dontConfigure = true;
+  dontBuild = true;
+  dontStrip = true;
+
+  unpackPhase = ''
+    runHook preUnpack
+    dpkg-deb -x "$src" .
+    runHook postUnpack
+  '';
+
+  installPhase = ''
+    runHook preInstall
+
+    mkdir -p "$out/share/grok-bot"
+    cp -a "opt/Grok Bot/resources/app.asar" "$out/share/grok-bot/"
+    cp -a "opt/Grok Bot/resources/app.asar.unpacked" "$out/share/grok-bot/"
+
+    cp -r usr/share/icons "$out/share/"
+    install -Dm644 usr/share/applications/grok-bot.desktop \
+      "$out/share/applications/grok-bot.desktop"
+    substituteInPlace "$out/share/applications/grok-bot.desktop" \
+      --replace-fail 'Exec=grok-bot %U' "Exec=$out/bin/grok-bot %U"
+
+    runHook postInstall
+  '';
+
+  preFixup = ''
+    makeShellWrapper ${lib.getExe electron_42} "$out/bin/grok-bot" \
+      --add-flags "$out/share/grok-bot/app.asar" \
+      --add-flags --class=grok-bot \
+      --add-flags --name=grok-bot \
+      --suffix PATH : ${lib.makeBinPath [ xdg-utils ]} \
+      --prefix LD_LIBRARY_PATH : ${addDriverRunpath.driverLink}/lib \
+      --prefix XDG_DATA_DIRS : "$out/share" \
+      --set-default CHROME_DESKTOP grok-bot.desktop \
+      --set-default ELECTRON_FORCE_IS_PACKAGED 1 \
+      --add-flags "\''${NIXOS_OZONE_WL:+\''${WAYLAND_DISPLAY:+--ozone-platform-hint=auto --enable-features=WaylandWindowDecorations --enable-wayland-ime=true}}" \
+      --add-flags ${lib.escapeShellArg commandLineArgs}
+
+    ln -s grok-bot "$out/bin/sand"
+  '';
+
+  passthru = {
+    inherit (sourcesJson) commitSha;
+    sources = sourcesJson.sources;
+    electron = electron_42;
+    updateScript = ./update.sh;
+  };
+
+  meta = {
+    description = "Grok Bot desktop agent";
+    homepage = "https://x.ai/bot";
+    downloadPage = "https://x.ai/bot";
+    license = lib.licenses.unfree;
+    maintainers = with lib.maintainers; [ brohamgoham ];
+    sourceProvenance = [ lib.sourceTypes.binaryNativeCode ];
+    platforms = lib.attrNames sourcesJson.sources;
+    mainProgram = "grok-bot";
+  };
+}
diff --git a/pkgs/by-name/gr/grok-bot/sources.json b/pkgs/by-name/gr/grok-bot/sources.json
new file mode 100644
index 000000000000..4fa3ef14b778
--- /dev/null
+++ b/pkgs/by-name/gr/grok-bot/sources.json
@@ -0,0 +1,14 @@
+{
+  "version": "0.51.0",
+  "commitSha": "e872793eb9471205c1f37e91891fedd0b827e3c1",
+  "sources": {
+    "x86_64-linux": {
+      "url": "https://downloads.cursor.com/grokbot/stable/e872793eb9471205c1f37e91891fedd0b827e3c1/linux/x64/grok-bot_0.51.0_amd64.deb",
+      "hash": "sha256-hXs8Klk2n1oWQ5Q/1Bobl/VF8Kyg9pWdJyp+YsTMWeA="
+    },
+    "aarch64-linux": {
+      "url": "https://downloads.cursor.com/grokbot/stable/e872793eb9471205c1f37e91891fedd0b827e3c1/linux/arm64/grok-bot_0.51.0_arm64.deb",
+      "hash": "sha256-EhhyQ6QD/TYTC9QUKcVj4PX3Uacxw2UIpgd3mBQYGvk="
+    }
+  }
+}
diff --git a/pkgs/by-name/gr/grok-bot/update.sh b/pkgs/by-name/gr/grok-bot/update.sh
new file mode 100755
index 000000000000..6fd42b19c9a3
--- /dev/null
+++ b/pkgs/by-name/gr/grok-bot/update.sh
@@ -0,0 +1,42 @@
+#!/usr/bin/env nix-shell
+#!nix-shell -i bash -p curl jq coreutils nix
+# shellcheck shell=bash
+set -euo pipefail
+
+cd -- "$(dirname "${BASH_SOURCE[0]}")"
+
+META=$(curl -fsSL "https://api2.cursor.sh/updates/api/download/stable/linux-x64/sand")
+VERSION=$(jq -r '.version' <<< "$META")
+COMMIT=$(jq -r '.commitSha' <<< "$META")
+CURRENT=$(jq -r '.version' sources.json)
+
+[[ "$VERSION" == "$CURRENT" ]] && { echo "Already up to date ($VERSION)"; exit 0; }
+
+SOURCES="{}"
+
+for pair in \
+  x86_64-linux:linux-x64 \
+  aarch64-linux:linux-arm64
+do
+  IFS=: read -r sys platform <<< "$pair"
+  meta=$(curl -fsSL "https://api2.cursor.sh/updates/api/download/stable/$platform/sand")
+  version=$(jq -r '.version' <<< "$meta")
+  commit=$(jq -r '.commitSha' <<< "$meta")
+
+  [[ "$version" != "$VERSION" ]] && { echo "Version mismatch: $sys has $version, expected $VERSION"; exit 1; }
+  [[ "$commit" != "$COMMIT" ]] && { echo "Commit mismatch: $sys has $commit, expected $COMMIT"; exit 1; }
+
+  url=$(jq -r '.debUrl' <<< "$meta")
+
+  { read -r hash; read -r _path; } < <(nix-prefetch-url --print-path "$url")
+
+  sri=$(nix-hash --type sha256 --to-sri "$hash")
+
+  SOURCES=$(jq -n --argjson src "$SOURCES" --arg sys "$sys" --arg url "$url" --arg hash "$sri" \
+    '$src + {($sys): {url: $url, hash: $hash}}')
+done
+
+jq -n --arg v "$VERSION" --arg c "$COMMIT" --argjson s "$SOURCES" \
+  '{version: $v, commitSha: $c, sources: $s}' > sources.json
+
+echo "Updated sources.json to $VERSION ($COMMIT)"
