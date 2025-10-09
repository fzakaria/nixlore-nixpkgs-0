From: "V3RM1N" <v3rm1n0@proton.me>
To: nixpkgs@nixlore.dev
Subject: [PATCH 2/2] stoat-desktop: init at 1.1.12
Date: Thu, 09 Oct 2025 21:37:54 +0000
Message-ID: <450455.patch.e228980722f1@nixpkgs.nixlore.dev>
In-Reply-To: <450455@nixpkgs.nixlore.dev>
References: <450455@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/450455/commits/e228980722f15344f2b285ebfbe7349d6b57b59e
X-GitHub-Login: v3rm1n0
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/by-name/st/stoat-desktop/package.nix | 99 +++++++++++++++++++++++
 1 file changed, 99 insertions(+)
 create mode 100644 pkgs/by-name/st/stoat-desktop/package.nix

diff --git a/pkgs/by-name/st/stoat-desktop/package.nix b/pkgs/by-name/st/stoat-desktop/package.nix
new file mode 100644
index 000000000000..7fafd0cf3132
--- /dev/null
+++ b/pkgs/by-name/st/stoat-desktop/package.nix
@@ -0,0 +1,99 @@
+{
+  stdenvNoCC,
+  lib,
+  asar,
+  fetchurl,
+  fetchzip,
+  makeDesktopItem,
+  copyDesktopItems,
+  makeWrapper,
+  electron,
+}:
+
+stdenvNoCC.mkDerivation rec {
+  pname = "stoat-desktop";
+  version = "1.1.12";
+
+  src = fetchzip {
+    url = "https://github.com/stoatchat/for-desktop/releases/download/v${version}/Stoat-linux-x64-${version}.zip";
+    hash = "sha256-S3uJ4ADzDgrpKVxBdEpz73Q6bqOakzk9bObaoRZopbM=";
+    stripRoot = false;
+  };
+
+  dontConfigure = true;
+  dontBuild = true;
+
+  nativeBuildInputs = [
+    copyDesktopItems
+    makeWrapper
+    asar
+  ];
+
+  installPhase = ''
+    runHook preInstall
+    set -euo pipefail
+
+    mkdir -p "$out/bin" "$out/share/applications" "$out/share/stoat-desktop"
+
+    asarPath="$(find "$src" -type f -path '*/resources/app.asar' -print -quit || true)"
+    if [ -z "$asarPath" ]; then
+      echo "ERROR: could not find resources/app.asar in $src" >&2
+      exit 1
+    fi
+
+    resDir="$(dirname "$asarPath")"
+    appDir="$(dirname "$resDir")"
+
+    cp -a "$resDir" "$out/share/stoat-desktop/resources"
+    if [ -d "$appDir/locales" ]; then
+      cp -a "$appDir/locales" "$out/share/stoat-desktop/locales"
+    fi
+
+    mkdir -p "$out/share/icons/hicolor/scalable/apps"
+    install -m644 ${
+      fetchurl {
+        url = "https://raw.githubusercontent.com/stoatchat/assets/628eb2f8255c215148007f4227d2e0d5d1a67582/desktop/icon.svg";
+        hash = "sha256-EMDwnAtfTZqhw8hMGTbMjZUrnVkP+2HkyHlSy6pZmik=";
+      }
+    } "$out/share/icons/hicolor/scalable/apps/stoat-desktop.svg"
+
+    runHook postInstall
+  '';
+
+  desktopItems = [
+    (makeDesktopItem {
+      name = "Stoat";
+      exec = "stoat-desktop %u";
+      icon = "stoat-desktop";
+      desktopName = "Stoat";
+      genericName = meta.description;
+      categories = [
+        "Network"
+        "Chat"
+        "InstantMessaging"
+      ];
+      startupNotify = false;
+    })
+  ];
+
+  postFixup = ''
+    makeWrapper ${electron}/bin/electron "$out/bin/stoat-desktop" \
+      --add-flags "$out/share/stoat-desktop/resources/app.asar" \
+      --add-flags "\''${NIXOS_OZONE_WL:+\''${WAYLAND_DISPLAY:+--ozone-platform=wayland --enable-features=WaylandWindowDecorations --enable-wayland-ime=true}}"
+  '';
+
+  meta = {
+    description = "Open source user-first chat platform";
+    homepage = "https://stoat.chat/";
+    changelog = "https://github.com/stoatchat/for-desktop/releases/tag/v${version}";
+    license = lib.licenses.agpl3Only;
+    maintainers = with lib.maintainers; [
+      heyimnova
+      magistau
+      v3rm1n0
+    ];
+    platforms = lib.platforms.linux;
+    sourceProvenance = with lib.sourceTypes; [ binaryNativeCode ];
+    mainProgram = "stoat-desktop";
+  };
+}
