From: "Jake Park" <me@jakepark.me>
To: nixpkgs@nixlore.dev
Subject: [PATCH 2/2] motivewave: init at 7.0.22
Date: Tue, 14 Apr 2026 10:49:32 +0000
Message-ID: <509889.patch.8ca584561421@nixpkgs.nixlore.dev>
In-Reply-To: <509889@nixpkgs.nixlore.dev>
References: <509889@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/509889/commits/8ca58456142100b48af3ccf92a3e258619ca95aa
X-GitHub-Login: JakeHPark
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/by-name/mo/motivewave/package.nix | 138 +++++++++++++++++++++++++
 pkgs/by-name/mo/motivewave/update.sh   |  26 +++++
 2 files changed, 164 insertions(+)
 create mode 100644 pkgs/by-name/mo/motivewave/package.nix
 create mode 100644 pkgs/by-name/mo/motivewave/update.sh

diff --git a/pkgs/by-name/mo/motivewave/package.nix b/pkgs/by-name/mo/motivewave/package.nix
new file mode 100644
index 000000000000..ffa2435f89de
--- /dev/null
+++ b/pkgs/by-name/mo/motivewave/package.nix
@@ -0,0 +1,138 @@
+{
+  lib,
+  stdenv,
+  fetchurl,
+  dpkg,
+  autoPatchelfHook,
+  makeDesktopItem,
+  copyDesktopItems,
+  makeWrapper,
+  alsa-lib,
+  atk,
+  bc,
+  cairo,
+  ffmpeg,
+  fontconfig,
+  freetype,
+  gdk-pixbuf,
+  glib,
+  gtk3,
+  harfbuzz,
+  libGL,
+  libx11,
+  libxext,
+  libxi,
+  libxrender,
+  libxtst,
+  libxxf86vm,
+  libz,
+  pango,
+  xrandr,
+}:
+stdenv.mkDerivation (finalAttrs: {
+  pname = "motivewave";
+  version = "7.0.22";
+
+  buildNumber = "636";
+
+  src = fetchurl {
+    url = "https://downloads.motivewave.com/builds/${finalAttrs.buildNumber}/motivewave_${finalAttrs.version}_amd64.deb";
+    hash = "sha256-PZ94CSKn99LiIntt5hyPfxRNVUMVE8GHfuEml2oAr2M=";
+  };
+
+  nativeBuildInputs = [
+    dpkg
+    copyDesktopItems
+    autoPatchelfHook
+    makeWrapper
+  ];
+
+  buildInputs = [
+    stdenv.cc.cc
+    alsa-lib
+    atk
+    cairo
+    ffmpeg
+    fontconfig
+    freetype
+    gdk-pixbuf
+    glib
+    gtk3
+    harfbuzz
+    libGL
+    libx11
+    libxext
+    libxi
+    libxrender
+    libxtst
+    libxxf86vm
+    libz
+    pango
+  ];
+
+  autoPatchelfIgnoreMissingDeps = [
+    "libavcodec*.so.*"
+    "libavformat*.so.*"
+  ];
+
+  desktopItems = [
+    (makeDesktopItem {
+      name = "motivewave";
+      desktopName = "MotiveWave";
+      exec = "motivewave";
+      icon = "motivewave";
+      type = "Application";
+      genericName = "Trading/Charting Software";
+      comment = "Advanced trading and charting application";
+      categories = [
+        "Office"
+        "Finance"
+      ];
+      keywords = [
+        "Trading"
+        "Charting"
+      ];
+    })
+  ];
+
+  installPhase = ''
+    runHook preInstall
+
+    mv usr/share/motivewave/icons usr/share/icons
+    mkdir -p usr/share/icons/hicolor/256x256/apps
+    mv usr/share/icons/mwave_256x256.png usr/share/icons/hicolor/256x256/apps/motivewave.png
+    rm usr/share/applications/motivewave.desktop
+
+    substituteInPlace usr/share/motivewave/run.sh \
+      --replace-fail /usr/share/motivewave $out/share/motivewave
+
+    mkdir -p $out/bin
+    mv usr/share $out
+
+    # Setting GDK_CORE_DEVICE_EVENTS is necessary to fix the scroll wheel in JavaFX.
+    # See: https://stackoverflow.com/a/77535959
+    makeWrapper $out/share/motivewave/run.sh $out/bin/motivewave \
+      --set GDK_CORE_DEVICE_EVENTS 1 \
+      --prefix PATH : ${
+        lib.makeBinPath [
+          bc
+          xrandr
+        ]
+      } \
+        --prefix LD_LIBRARY_PATH : ${lib.makeLibraryPath finalAttrs.buildInputs}
+
+    runHook postInstall
+  '';
+
+  passthru.updateScript = ./update.sh;
+
+  meta = {
+    description = "Advanced trading and charting application";
+    homepage = "https://www.motivewave.com/";
+    license = with lib.licenses; [ unfree ];
+    maintainers = with lib.maintainers; [ jakehpark ];
+    platforms = [ "x86_64-linux" ];
+    mainProgram = "motivewave";
+    sourceProvenance = with lib.sourceTypes; [ binaryNativeCode ];
+  };
+})
diff --git a/pkgs/by-name/mo/motivewave/update.sh b/pkgs/by-name/mo/motivewave/update.sh
new file mode 100644
index 000000000000..a74efb729649
--- /dev/null
+++ b/pkgs/by-name/mo/motivewave/update.sh
@@ -0,0 +1,26 @@
+#!/usr/bin/env nix-shell
+#!nix-shell -I bash -p curl common-updater-scripts
+
+set -euo pipefail
+
+file="$(dirname "${BASH_SOURCE[0]}")/package.nix"
+
+# Should return a URL in this format:
+# https://downloads.motivewave.com/builds/buildNumber/motivewave_version_amd64.deb
+redirected="$(
+  curl -fsSLI -o /dev/null -w '%{url_effective}' "https://www.motivewave.com/update/download.do?file_type=LINUX"
+)"
+build_number="$(sed -nE 's#^.*/builds/([0-9]+)/.*#\1#p' <<<"$redirected")"
+version="$(sed -nE 's#^.*/motivewave_([0-9.]+)_amd64\.deb#\1#p' <<<"$redirected")"
+
+if [[ -z "$build_number" || -z "$version" ]]; then
+  echo "Failed to parse URL: $redirected" >&2
+  exit 1
+fi
+
+tmp="$(mktemp)"
+sed -E \
+  -e "s/buildNumber = \".*\";/buildNumber = \"$build_number\";/" \
+  "$file" > "$tmp"
+mv "$tmp" "$file"
+update-source-version motivewave "$version"
