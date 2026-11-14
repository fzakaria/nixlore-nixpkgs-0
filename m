From: "Dilshad" <a-rustacean@outlook.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 2/2] chromium-bin: init at 160.0.8162.0
Date: Sat, 14 Nov 2026 07:33:50 +0000
Message-ID: <588002.patch.b51a4b66915a@nixpkgs.nixlore.dev>
In-Reply-To: <588002@nixpkgs.nixlore.dev>
References: <588002@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/588002/commits/b51a4b66915acf6140c3b00dffd545af79870897
X-GitHub-Login: a-rustacean
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/by-name/ch/chromium-bin/package.nix | 64 ++++++++++++++++++++++++
 pkgs/by-name/ch/chromium-bin/update.sh   | 30 +++++++++++
 2 files changed, 94 insertions(+)
 create mode 100644 pkgs/by-name/ch/chromium-bin/package.nix
 create mode 100755 pkgs/by-name/ch/chromium-bin/update.sh

diff --git a/pkgs/by-name/ch/chromium-bin/package.nix b/pkgs/by-name/ch/chromium-bin/package.nix
new file mode 100644
index 000000000000..adfc15cbec5d
--- /dev/null
+++ b/pkgs/by-name/ch/chromium-bin/package.nix
@@ -0,0 +1,64 @@
+{
+  fetchurl,
+  lib,
+  makeWrapper,
+  stdenvNoCC,
+  testers,
+  unzip,
+}:
+
+stdenvNoCC.mkDerivation (finalAttrs: {
+  pname = "chromium-bin";
+  version = "160.0.8162.0";
+
+  __structuredAttrs = true;
+  strictDeps = true;
+
+  # https://commondatastorage.googleapis.com/chromium-browser-snapshots/index.html
+  src = fetchurl {
+    url = "https://commondatastorage.googleapis.com/chromium-browser-snapshots/Mac_Arm/1744849/chrome-mac.zip";
+    hash = "sha256-wC3BIUsVhmXnHDxAbG2XcMVRUFwwg+K6ehgPNKy74Jo=";
+  };
+
+  nativeBuildInputs = [
+    makeWrapper
+    unzip
+  ];
+
+  dontPatch = true;
+  dontConfigure = true;
+  dontBuild = true;
+  dontFixup = true;
+
+  sourceRoot = "chrome-mac";
+
+  installPhase = ''
+    runHook preInstall
+
+    mkdir -p $out/Applications $out/bin
+    mv Chromium.app $out/Applications/
+
+    makeWrapper "$out/Applications/Chromium.app/Contents/MacOS/Chromium" "$out/bin/chromium"
+
+    runHook postInstall
+  '';
+
+  passthru = {
+    updateScript = ./update.sh;
+    tests.version = testers.testVersion {
+      package = finalAttrs.finalPackage;
+      command = "chromium --version";
+    };
+  };
+
+  meta = {
+    description = "Open source web browser from Google (binary release)";
+    homepage = "https://www.chromium.org/Home/";
+    downloadPage = "https://commondatastorage.googleapis.com/chromium-browser-snapshots/index.html";
+    license = lib.licenses.bsd3;
+    mainProgram = "chromium";
+    maintainers = with lib.maintainers; [ a-rustacean ];
+    platforms = [ "aarch64-darwin" ];
+    sourceProvenance = with lib.sourceTypes; [ binaryNativeCode ];
+  };
+})
diff --git a/pkgs/by-name/ch/chromium-bin/update.sh b/pkgs/by-name/ch/chromium-bin/update.sh
new file mode 100755
index 000000000000..3390361c9a00
--- /dev/null
+++ b/pkgs/by-name/ch/chromium-bin/update.sh
@@ -0,0 +1,30 @@
+#!/usr/bin/env nix-shell
+#!nix-shell -I nixpkgs=./. -i bash -p cacert common-updater-scripts curl git jq libplist nix unzip
+# shellcheck shell=bash
+
+set -euo pipefail
+
+attr=chromium-bin
+nix_file=./pkgs/by-name/ch/chromium-bin/package.nix
+base_url="https://commondatastorage.googleapis.com/chromium-browser-snapshots"
+arch=Mac_Arm
+
+revision="$(curl --fail --location --silent --show-error "$base_url/$arch/LAST_CHANGE")"
+url="$base_url/$arch/$revision/chrome-mac.zip"
+
+prefetch="$(nix --extra-experimental-features nix-command store prefetch-file --json --name chrome-mac.zip "$url")"
+hash="$(jq --raw-output .hash <<< "$prefetch")"
+zip="$(jq --raw-output .storePath <<< "$prefetch")"
+
+version="$(
+  unzip -p "$zip" chrome-mac/Chromium.app/Contents/Info.plist \
+    | plistutil -i - -f json -o - \
+    | jq --raw-output .CFBundleShortVersionString
+)"
+
+if [[ -z "$version" || "$version" = null ]]; then
+  echo "could not determine the Chromium version from $url" >&2
+  exit 1
+fi
+
+update-source-version "$attr" "$version" "$hash" "$url" --file="$nix_file"
