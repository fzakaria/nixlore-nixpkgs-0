From: "dfjay" <mail@dfjay.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] draw-things: init at 26.1008.0
Date: Fri, 14 Aug 2026 23:15:38 +0000
Message-ID: <552816.patch.e2eb380b6db9@nixpkgs.nixlore.dev>
In-Reply-To: <552816@nixpkgs.nixlore.dev>
References: <552816@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/552816/commits/e2eb380b6db956f2d3133790e1b344434153777b
X-GitHub-Login: dfjay
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Assisted-by: Claude Code (Claude Opus 5.5)
---
 pkgs/by-name/dr/draw-things/package.nix | 55 +++++++++++++++++++++++++
 pkgs/by-name/dr/draw-things/update.sh   | 44 ++++++++++++++++++++
 2 files changed, 99 insertions(+)
 create mode 100644 pkgs/by-name/dr/draw-things/package.nix
 create mode 100755 pkgs/by-name/dr/draw-things/update.sh

diff --git a/pkgs/by-name/dr/draw-things/package.nix b/pkgs/by-name/dr/draw-things/package.nix
new file mode 100644
index 000000000000..8168606f9cf9
--- /dev/null
+++ b/pkgs/by-name/dr/draw-things/package.nix
@@ -0,0 +1,55 @@
+{
+  lib,
+  stdenvNoCC,
+  fetchurl,
+  unzip,
+}:
+
+stdenvNoCC.mkDerivation (finalAttrs: {
+  pname = "draw-things";
+  version = "26.1008.0";
+
+  src = fetchurl rec {
+    # The CDN path carries the first eight hex digits of the archive's SHA-256.
+    url = "https://static.drawthings.ai/DrawThings-${finalAttrs.version}-${lib.substring 0 8 sha256}.zip";
+    sha256 = "28cb682b04a46a78879c659c15bfd9df1390306a7402e7fbd32a4fff6f4ea77e";
+  };
+
+  sourceRoot = ".";
+
+  strictDeps = true;
+  __structuredAttrs = true;
+
+  nativeBuildInputs = [ unzip ];
+
+  installPhase = ''
+    runHook preInstall
+
+    mkdir -p "$out/Applications" "$out/bin"
+    mv "Draw Things.app" "$out/Applications/"
+    ln -s "$out/Applications/Draw Things.app/Contents/MacOS/DrawThings" \
+      "$out/bin/draw-things"
+
+    runHook postInstall
+  '';
+
+  passthru.updateScript = ./update.sh;
+
+  meta = {
+    description = "On-device Stable Diffusion image generator";
+    longDescription = ''
+      Draw Things runs Stable Diffusion and other diffusion models locally on
+      Apple silicon, without an account or a network round trip. It covers
+      text-to-image, image-to-image, inpainting, outpainting, ControlNet and
+      LoRA, and can import models in the usual Core ML, Diffusers and
+      safetensors formats.
+    '';
+    homepage = "https://drawthings.ai/";
+    changelog = "https://releases.drawthings.ai/";
+    sourceProvenance = with lib.sourceTypes; [ binaryNativeCode ];
+    license = lib.licenses.unfree;
+    mainProgram = "draw-things";
+    maintainers = with lib.maintainers; [ dfjay ];
+    platforms = lib.platforms.darwin;
+  };
+})
diff --git a/pkgs/by-name/dr/draw-things/update.sh b/pkgs/by-name/dr/draw-things/update.sh
new file mode 100755
index 000000000000..5d45142e40ca
--- /dev/null
+++ b/pkgs/by-name/dr/draw-things/update.sh
@@ -0,0 +1,44 @@
+#!/usr/bin/env nix-shell
+#!nix-shell -I nixpkgs=./. -i bash -p bash curl gnugrep gnused coreutils nix
+
+set -euo pipefail
+
+DIR="$(dirname "$(readlink -f "$0")")"
+BASEDIR="$DIR/../../../.."
+
+# Upstream publishes no version index; the downloads page lists every build.
+latestUrl=$(curl -fsSL "https://drawthings.ai/downloads" |
+    grep -oE 'https://static\.drawthings\.ai/DrawThings-[0-9.]+-[0-9a-f]{8}\.zip' |
+    sort -Vu | tail -1)
+
+if [[ -z "$latestUrl" ]]; then
+    echo "no download link found on https://drawthings.ai/downloads" >&2
+    exit 1
+fi
+
+latestVersion=${latestUrl##*/DrawThings-}
+latestVersion=${latestVersion%%-*}
+
+currentVersion=$(nix-instantiate --eval -E "with import $BASEDIR {}; lib.getVersion draw-things" | tr -d '"')
+
+echo "latest  version: $latestVersion"
+echo "current version: $currentVersion"
+
+if [[ "$latestVersion" == "$currentVersion" ]]; then
+    echo "package is up-to-date"
+    exit 0
+fi
+
+hash=$(nix-hash --type sha256 --to-base16 "$(nix-prefetch-url "$latestUrl")")
+
+if [[ "${latestUrl##*-}" != "${hash:0:8}.zip" ]]; then
+    echo "$latestUrl is no longer named after its SHA-256 (${hash:0:8})" >&2
+    exit 1
+fi
+
+sed -i \
+    -e "s|^  version = \"[^\"]*\";|  version = \"$latestVersion\";|" \
+    -e "s|^    sha256 = \"[^\"]*\";|    sha256 = \"$hash\";|" \
+    "$DIR/package.nix"
+
+echo "updated to $latestVersion"
