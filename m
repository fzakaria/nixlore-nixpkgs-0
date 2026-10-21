From: "Krishna Khong" <krishnakhong@gmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 2/2] fluxer-bin: init at 2026.1120.163638
Date: Wed, 21 Oct 2026 15:50:09 +0000
Message-ID: <576896.patch.9eb0a70eaf47@nixpkgs.nixlore.dev>
In-Reply-To: <576896@nixpkgs.nixlore.dev>
References: <576896@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/576896/commits/9eb0a70eaf47fd4b1732ee153fde943aacb1031f
X-GitHub-Login: cashewna
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Binary package for the Fluxer desktop stable channel.

Upstream's Linux desktop build links against a custom-patched Electron
44.4.1, so a source build is not practical; the AppImage is wrapped and
its desktop entry and icons are installed.
---
 pkgs/by-name/fl/fluxer-bin/package.nix | 94 ++++++++++++++++++++++++++
 pkgs/by-name/fl/fluxer-bin/update.sh   | 32 +++++++++
 2 files changed, 126 insertions(+)
 create mode 100644 pkgs/by-name/fl/fluxer-bin/package.nix
 create mode 100755 pkgs/by-name/fl/fluxer-bin/update.sh

diff --git a/pkgs/by-name/fl/fluxer-bin/package.nix b/pkgs/by-name/fl/fluxer-bin/package.nix
new file mode 100644
index 000000000000..793a1ada5b02
--- /dev/null
+++ b/pkgs/by-name/fl/fluxer-bin/package.nix
@@ -0,0 +1,94 @@
+{
+  lib,
+  stdenv,
+  fetchurl,
+  appimageTools,
+  imagemagick,
+}:
+
+let
+  pname = "fluxer-bin";
+  version = "2026.1120.163638";
+
+  sources = {
+    x86_64-linux = {
+      arch = "x64";
+      hash = "sha256-SE/3fd9RWGVD2ZED0S69YOWinjGWFTunH6gYbM6AjLY=";
+    };
+    aarch64-linux = {
+      arch = "arm64";
+      hash = "sha256-RXHlw0I4cCkH26UPGKcanfdRSS1zRMDp3YyjaLDzq3w=";
+    };
+  };
+
+  source = sources.${stdenv.hostPlatform.system} or sources.x86_64-linux;
+
+  src = fetchurl {
+    name = "${pname}-${version}.AppImage";
+    url = "https://pkgs.fluxer.com/desktop/stable/linux/${source.arch}/${version}/appimage";
+    inherit (source) hash;
+  };
+
+  upstreamName = "fluxer";
+  desktopName = "app.fluxer.FluxerDesktop";
+  optBinary = "/opt/Fluxer/fluxer";
+
+  appimageContents = appimageTools.extract { inherit pname version src; };
+in
+appimageTools.wrapType2 {
+  inherit pname version src;
+
+  nativeBuildInputs = [ imagemagick ];
+
+  extraPkgs =
+    pkgs: with pkgs; [
+      libnotify # desktop notifications
+      libappindicator # tray icon
+      libdbusmenu-gtk3 # libappindicator dependency
+      speechd-minimal # Chromium text-to-speech
+
+      libva.out
+    ];
+
+  profile = ''
+    export FLUXER_DISABLE_DESKTOP_FILE=1
+  '';
+
+  extraInstallCommands = ''
+    install -Dm444 ${appimageContents}/${desktopName}.desktop -t $out/share/applications
+
+    substituteInPlace $out/share/applications/${desktopName}.desktop \
+      --replace-fail 'Exec=AppRun' 'Exec=${pname}' \
+      --replace-fail '"${optBinary}"' '${pname}'
+
+    install -Dm444 \
+      ${appimageContents}/usr/share/icons/hicolor/1024x1024/apps/${upstreamName}.png \
+      $out/share/icons/hicolor/1024x1024/apps/${upstreamName}.png
+
+    for size in 16 24 32 48 64 128 256 512; do
+      dir=$out/share/icons/hicolor/''${size}x''${size}/apps
+      mkdir -p "$dir"
+      magick \
+        ${appimageContents}/usr/share/icons/hicolor/1024x1024/apps/${upstreamName}.png \
+        -resize ''${size}x''${size} "$dir/${upstreamName}.png"
+    done
+  '';
+
+  passthru.updateScript = ./update.sh;
+
+  meta = {
+    description = "Free and open source instant messaging and VoIP chat app (stable channel)";
+    longDescription = ''
+      Fluxer is a self-hostable chat platform with messaging, voice, video and
+      communities. This packages the stable channel.
+    '';
+    homepage = "https://fluxer.app";
+    downloadPage = "https://fluxer.app/download";
+    changelog = "https://fluxer.app/blog";
+    license = lib.licenses.agpl3Plus;
+    sourceProvenance = with lib.sourceTypes; [ binaryNativeCode ];
+    maintainers = with lib.maintainers; [ cashewna ];
+    platforms = lib.attrNames sources;
+    mainProgram = pname;
+  };
+}
diff --git a/pkgs/by-name/fl/fluxer-bin/update.sh b/pkgs/by-name/fl/fluxer-bin/update.sh
new file mode 100755
index 000000000000..4fdc7d20df5f
--- /dev/null
+++ b/pkgs/by-name/fl/fluxer-bin/update.sh
@@ -0,0 +1,32 @@
+#!/usr/bin/env nix-shell
+#!nix-shell -i bash -p curl jq common-updater-scripts nix
+set -euo pipefail
+
+declare -A arch_for=(
+  [x86_64-linux]=x64
+  [aarch64-linux]=arm64
+)
+
+version=
+declare -A hash_for=()
+
+for system in "${!arch_for[@]}"; do
+  latest=$(curl -sSfL "https://pkgs.fluxer.com/desktop/stable/linux/${arch_for[$system]}/latest.json")
+
+  current_version=$(jq -er '.version' <<<"$latest")
+  current_hash=$(nix hash convert --hash-algo sha256 --to sri \
+    "$(jq -er '.files.appimage.sha256' <<<"$latest")")
+
+  if [[ -n $version && $version != "$current_version" ]]; then
+    echo "error: $system published $current_version, expected $version" >&2
+    exit 1
+  fi
+
+  version=$current_version
+  hash_for[$system]=$current_hash
+done
+
+for system in "${!arch_for[@]}"; do
+  update-source-version fluxer-bin "$version" "${hash_for[$system]}" \
+    --system="$system" --ignore-same-version
+done
