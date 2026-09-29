From: "Seong Yong-ju" <sei40kr@gmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] connectiq-sdk: init at 9.2.0
Date: Tue, 29 Sep 2026 20:38:03 +0000
Message-ID: <568374.patch.7d34d581dbde@nixpkgs.nixlore.dev>
In-Reply-To: <568374@nixpkgs.nixlore.dev>
References: <568374@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/568374/commits/7d34d581dbde9522dceaf99b7932115f8dcd0287
X-GitHub-Login: sei40kr
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Garmin Connect IQ SDK command-line tools (monkeyc, monkeydoc,
barrelbuild, ...). The simulator and monkeymotion are removed because
they link against webkit2gtk-4.0 and libsoup-2.4, which are no longer
available in nixpkgs.

Assisted-by: Claude Code (Claude Opus 5.5)
---
 pkgs/by-name/co/connectiq-sdk/package.nix | 92 +++++++++++++++++++++++
 pkgs/by-name/co/connectiq-sdk/update.sh   | 26 +++++++
 2 files changed, 118 insertions(+)
 create mode 100644 pkgs/by-name/co/connectiq-sdk/package.nix
 create mode 100755 pkgs/by-name/co/connectiq-sdk/update.sh

diff --git a/pkgs/by-name/co/connectiq-sdk/package.nix b/pkgs/by-name/co/connectiq-sdk/package.nix
new file mode 100644
index 000000000000..b3a399a454ca
--- /dev/null
+++ b/pkgs/by-name/co/connectiq-sdk/package.nix
@@ -0,0 +1,92 @@
+{
+  lib,
+  stdenv,
+  fetchurl,
+  unzip,
+  autoPatchelfHook,
+  makeWrapper,
+  bashNonInteractive,
+  coreutils,
+  jre,
+  versionCheckHook,
+}:
+
+let
+  # Build date and commit suffix of the upstream archive name
+  build = "2026-06-09-92a1605b2";
+in
+stdenv.mkDerivation (finalAttrs: {
+  pname = "connectiq-sdk";
+  version = "9.2.0";
+
+  src = fetchurl {
+    url = "https://developer.garmin.com/downloads/connect-iq/sdks/connectiq-sdk-lin-${finalAttrs.version}-${build}.zip";
+    hash = "sha256-SQfYRVtlHFoAqGXjZMxPGSHAVbknnHyGNMenpnc7VZM=";
+  };
+
+  sourceRoot = ".";
+
+  nativeBuildInputs = [
+    unzip
+    autoPatchelfHook
+    makeWrapper
+  ];
+
+  buildInputs = [
+    bashNonInteractive
+    (lib.getLib stdenv.cc.cc)
+  ];
+
+  dontBuild = true;
+
+  installPhase = ''
+    runHook preInstall
+
+    # The simulator and monkeymotion GUIs link against webkit2gtk-4.0 and
+    # libsoup-2.4, which are no longer available in nixpkgs.
+    rm bin/*.bat bin/connectiq bin/simulator bin/monkeymotion
+    rm -r share/simulator share/monkeymotion
+
+    mkdir -p $out/share/connectiq-sdk $out/bin
+    cp -r . $out/share/connectiq-sdk
+
+    for tool in barrelbuild barreltest era mdd monkeyc monkeydo monkeydoc monkeygraph monkeym; do
+      # Some launchers (e.g. monkeym) are shipped without the executable bit
+      chmod +x $out/share/connectiq-sdk/bin/$tool
+      wrapProgram $out/share/connectiq-sdk/bin/$tool \
+        --prefix PATH : ${
+          lib.makeBinPath [
+            coreutils
+            jre
+          ]
+        }
+      ln -s $out/share/connectiq-sdk/bin/$tool $out/bin/$tool
+    done
+
+    runHook postInstall
+  '';
+
+  doInstallCheck = true;
+  nativeInstallCheckInputs = [ versionCheckHook ];
+
+  passthru.updateScript = ./update.sh;
+
+  meta = {
+    description = "Garmin Connect IQ SDK for building apps for Garmin wearables";
+    longDescription = ''
+      Command-line tools of the Garmin Connect IQ SDK, including the Monkey C
+      compiler (monkeyc). The SDK root is installed to share/connectiq-sdk.
+      Device definitions still have to be downloaded separately via the
+      Connect IQ SDK Manager into ~/.Garmin/ConnectIQ/Devices.
+    '';
+    homepage = "https://developer.garmin.com/connect-iq/sdk/";
+    license = lib.licenses.unfree;
+    sourceProvenance = with lib.sourceTypes; [
+      binaryBytecode
+      binaryNativeCode
+    ];
+    maintainers = with lib.maintainers; [ sei40kr ];
+    mainProgram = "monkeyc";
+    platforms = [ "x86_64-linux" ];
+  };
+})
diff --git a/pkgs/by-name/co/connectiq-sdk/update.sh b/pkgs/by-name/co/connectiq-sdk/update.sh
new file mode 100755
index 000000000000..24afc4186569
--- /dev/null
+++ b/pkgs/by-name/co/connectiq-sdk/update.sh
@@ -0,0 +1,26 @@
+#!/usr/bin/env nix-shell
+#!nix-shell -i bash -p curl jq gnused common-updater-scripts
+
+set -euo pipefail
+
+nixpkgs="$(git rev-parse --show-toplevel)"
+file="pkgs/by-name/co/connectiq-sdk/package.nix"
+cd "$nixpkgs"
+
+latest="$(
+  curl -fsSL https://developer.garmin.com/downloads/connect-iq/sdks/sdks.json |
+    jq -c 'map(select(.linux != null)) | max_by(.version | split(".") | map(tonumber))'
+)"
+version="$(jq -r .version <<<"$latest")"
+archive="$(jq -r .linux <<<"$latest")"
+build="${archive#connectiq-sdk-lin-"$version"-}"
+build="${build%.zip}"
+
+current="$(nix-instantiate --eval --raw -A connectiq-sdk.version)"
+if [[ "$version" == "$current" ]]; then
+  echo "connectiq-sdk is already up to date ($current)" >&2
+  exit 0
+fi
+
+sed -i "s|build = \".*\";|build = \"$build\";|" "$file"
+update-source-version connectiq-sdk "$version" --file="$file"
