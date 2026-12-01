From: "Eric Bell" <mail@ericbell.dev>
To: nixpkgs@nixlore.dev
Subject: [PATCH 29/87] jagex-launcher: init at 0.1.8
Date: Tue, 01 Dec 2026 15:28:37 +0000
Message-ID: <596149.patch.d3961a35fa90@nixpkgs.nixlore.dev>
In-Reply-To: <596149@nixpkgs.nixlore.dev>
References: <596149@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/596149/commits/d3961a35fa905c6ca3b67911be2adf2abfeaed86
X-GitHub-Login: RossSmyth
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/by-name/ja/jagex-launcher/package.nix | 64 ++++++++++++++++++++++
 pkgs/by-name/ja/jagex-launcher/update.sh   | 34 ++++++++++++
 2 files changed, 98 insertions(+)
 create mode 100644 pkgs/by-name/ja/jagex-launcher/package.nix
 create mode 100755 pkgs/by-name/ja/jagex-launcher/update.sh

diff --git a/pkgs/by-name/ja/jagex-launcher/package.nix b/pkgs/by-name/ja/jagex-launcher/package.nix
new file mode 100644
index 000000000000..0557aff7721e
--- /dev/null
+++ b/pkgs/by-name/ja/jagex-launcher/package.nix
@@ -0,0 +1,64 @@
+{
+  lib,
+  fetchurl,
+  appimageTools,
+  makeWrapper,
+}:
+
+let
+  pname = "jagex-launcher";
+  version = "0.1.8";
+
+  src = fetchurl {
+    url = "https://rs-launcher-updates.runescape.com/production/linux/x64/releases/${version}/jagex-launcher-beta-linux-x86_64.AppImage";
+    hash = "sha256-86ZSfIIwIvDHrBRIrZClpfUSKBasS3jMDjo/9nORmEs=";
+  };
+
+  appimageContents = appimageTools.extract {
+    inherit pname version src;
+    postExtract = ''
+      # Remove updater configuration to prevent auto-update loops in read-only store
+      rm $out/resources/app-update.yml
+    '';
+  };
+in
+appimageTools.wrapAppImage {
+  # `src` stays the fetched AppImage and the extracted contents are passed
+  # separately, like wrapType2 does internally. update-source-version relies on
+  # `src` being the fetcher to locate the version-dependent URL and hash.
+  inherit pname version src;
+
+  contents = appimageContents;
+
+  nativeBuildInputs = [ makeWrapper ];
+
+  passthru.updateScript = ./update.sh;
+  extraInstallCommands = ''
+    install -Dm644 ${appimageContents}/jagex-launcher.png \
+      $out/share/pixmaps/jagex-launcher.png
+
+    install -Dm644 ${appimageContents}/jagex-launcher.desktop \
+      $out/share/applications/${pname}.desktop
+
+    substituteInPlace $out/share/applications/${pname}.desktop \
+      --replace-fail 'Exec=AppRun' 'Exec=${pname}'
+
+    wrapProgram $out/bin/${pname} \
+      --set APPIMAGE_EXTRACT_AND_RUN 1 \
+      --add-flags "\''${NIXOS_OZONE_WL:+\''${WAYLAND_DISPLAY:+--ozone-platform=wayland --enable-features=WaylandWindowDecorations --enable-wayland-ime=true}}"
+  '';
+
+  meta = {
+    description = "Official Jagex Launcher for RuneScape game clients";
+    homepage = "https://www.runescape.com/";
+    downloadPage = "https://rs-launcher-updates.runescape.com/production/linux/x64/latest/";
+    license = lib.licenses.unfree;
+    sourceProvenance = with lib.sourceTypes; [ binaryNativeCode ];
+    mainProgram = "jagex-launcher";
+    maintainers = with lib.maintainers; [
+      orbsa
+      iedame
+    ];
+    platforms = [ "x86_64-linux" ];
+  };
+}
diff --git a/pkgs/by-name/ja/jagex-launcher/update.sh b/pkgs/by-name/ja/jagex-launcher/update.sh
new file mode 100755
index 000000000000..5e4028a3213d
--- /dev/null
+++ b/pkgs/by-name/ja/jagex-launcher/update.sh
@@ -0,0 +1,34 @@
+#!/usr/bin/env nix-shell
+#!nix-shell -I nixpkgs=./. -i bash -p common-updater-scripts curl
+
+set -euo pipefail
+
+# update-source-version and `nix eval -f .` both work relative to the current
+# directory, so make sure we are at the nixpkgs root.
+cd "$(dirname "$0")/../../../.."
+
+# jagex-launcher is unfree, which check-meta honours through this variable.
+export NIXPKGS_ALLOW_UNFREE=1
+
+package="jagex-launcher"
+
+# The launcher's electron-updater feed pins the current release. The AppImage
+# itself is only published under releases/<version>/, so there is no "latest"
+# redirect to read the version from.
+feedUrl="https://rs-launcher-updates.runescape.com/production/latest-linux.yml"
+latestVersion=$(curl -fsSL "$feedUrl" | sed -n 's/^version: *//p')
+
+if [[ -z "$latestVersion" ]]; then
+  echo "Could not parse the latest version from $feedUrl" >&2
+  exit 1
+fi
+
+currentVersion=$(nix eval --raw -f . "$package.version")
+
+if [[ "$currentVersion" == "$latestVersion" ]]; then
+  echo "$package is already up-to-date: $currentVersion"
+  exit 0
+fi
+
+echo "Updating $package from $currentVersion to $latestVersion"
+update-source-version "$package" "$latestVersion"
