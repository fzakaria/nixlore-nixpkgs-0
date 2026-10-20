From: "Username404-59" <w.iron.zombie@gmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] epic-games-launcher: init at 0.98.1+gd6c4f03
Date: Tue, 20 Oct 2026 12:07:30 +0000
Message-ID: <576374.patch.ebc6f39a6509@nixpkgs.nixlore.dev>
In-Reply-To: <576374@nixpkgs.nixlore.dev>
References: <576374@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/576374/commits/ebc6f39a6509dd0d989c26219f03724969f5a9a8
X-GitHub-Login: Username404-59
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 .../ep/epic-games-launcher/package.nix        | 53 +++++++++++++++++++
 pkgs/by-name/ep/epic-games-launcher/update.sh | 26 +++++++++
 2 files changed, 79 insertions(+)
 create mode 100644 pkgs/by-name/ep/epic-games-launcher/package.nix
 create mode 100644 pkgs/by-name/ep/epic-games-launcher/update.sh

diff --git a/pkgs/by-name/ep/epic-games-launcher/package.nix b/pkgs/by-name/ep/epic-games-launcher/package.nix
new file mode 100644
index 000000000000..110070e9d57f
--- /dev/null
+++ b/pkgs/by-name/ep/epic-games-launcher/package.nix
@@ -0,0 +1,53 @@
+{
+  lib,
+  appimageTools,
+  fetchurl,
+}:
+
+appimageTools.wrapType2 (finalAttrs: {
+  pname = "epic-games-launcher";
+  version = "0.98.1+gd6c4f03";
+
+  src = fetchurl {
+    url = "https://content-download-egs.distro.on.epicgames.com/Builds/EGLv2/${
+      builtins.replaceStrings [ "+" ] [ "%2B" ] finalAttrs.version
+    }/Linux/EpicGamesLauncher-x86_64.AppImage";
+    hash = "sha256-NV1DNkNd3gc4ijspaUbttQHx8fWeePwVAAPsyzDsaKo=";
+  };
+
+  extraPkgs =
+    pkgs: with pkgs; [
+      python3
+    ];
+
+  extraInstallCommands =
+    let
+      appImageContents = appimageTools.extract (with finalAttrs; { inherit pname version src; });
+    in
+    ''
+      install -Dm444 ${appImageContents}/${finalAttrs.pname}.desktop \
+        -t $out/share/applications
+
+      substituteInPlace $out/share/applications/${finalAttrs.pname}.desktop \
+        --replace-fail 'Exec=EpicGamesLauncher' 'Exec=${finalAttrs.meta.mainProgram}' \
+        --replace-fail 'Icon=EpicGamesLauncher' 'Icon=epic-games'
+
+      install -Dm444 \
+        ${appImageContents}/usr/share/icons/hicolor/128x128/apps/EpicGamesLauncher.png \
+        $out/share/icons/hicolor/128x128/apps/epic-games.png
+    '';
+
+  passthru.updateScript = ./update.sh;
+
+  meta = {
+    description = "Epic Games Launcher for Linux";
+    homepage = "https://launcher.epicgames.com/";
+    license = lib.licenses.unfree;
+    sourceProvenance = with lib.sourceTypes; [
+      binaryNativeCode
+    ];
+    platforms = [ "x86_64-linux" ];
+    mainProgram = "epic-games-launcher";
+    maintainers = with lib.maintainers; [ Username404-59 ];
+  };
+})
diff --git a/pkgs/by-name/ep/epic-games-launcher/update.sh b/pkgs/by-name/ep/epic-games-launcher/update.sh
new file mode 100644
index 000000000000..4f91b706ef78
--- /dev/null
+++ b/pkgs/by-name/ep/epic-games-launcher/update.sh
@@ -0,0 +1,26 @@
+#!/usr/bin/env nix-shell
+#!nix-shell -i bash -p curl common-updater-scripts gnused
+
+set -euo pipefail
+
+url="https://launcher-public-service-prod06.ol.epicgames.com/launcher/api/installer/download/EpicGamesLauncher-x86_64.AppImage"
+
+location="$(curl -fsSI "$url" | tr -d '\r' | sed -n 's/^[Ll]ocation: //p' | tail -n1)"
+
+if [[ -z "$location" ]]; then
+  echo "Could not find download redirect" >&2
+  exit 1
+fi
+
+version="$(printf '%s\n' "$location" |
+  sed -nE 's|.*/Builds/EGLv2/([^/]+)/Linux/.*|\1|p')"
+
+version="${version//%2B/+}"
+version="${version//%2b/+}"
+
+if [[ -z "$version" ]]; then
+  echo "Could not extract version from: $location" >&2
+  exit 1
+fi
+
+update-source-version "$UPDATE_NIX_PNAME" "$version"
