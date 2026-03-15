From: =?utf-8?q?Murphy_S=C3=BCnnenwold?= <git@murphy.science>
To: nixpkgs@nixlore.dev
Subject: [PATCH 3/3] mapillary-desktop-uploader: init at 5.0.3
Date: Sun, 15 Mar 2026 17:13:02 +0000
Message-ID: <500152.patch.d75596bcecb9@nixpkgs.nixlore.dev>
In-Reply-To: <500152@nixpkgs.nixlore.dev>
References: <500152@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/500152/commits/d75596bcecb96efc3d3889d8e660ba54684fbc5e
X-GitHub-Login: StrangeGirlMurph
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 .../ma/mapillary-desktop-uploader/package.nix | 44 +++++++++++++++++++
 .../ma/mapillary-desktop-uploader/update.sh   |  7 +++
 2 files changed, 51 insertions(+)
 create mode 100644 pkgs/by-name/ma/mapillary-desktop-uploader/package.nix
 create mode 100755 pkgs/by-name/ma/mapillary-desktop-uploader/update.sh

diff --git a/pkgs/by-name/ma/mapillary-desktop-uploader/package.nix b/pkgs/by-name/ma/mapillary-desktop-uploader/package.nix
new file mode 100644
index 000000000000..7b5c6b92f2fb
--- /dev/null
+++ b/pkgs/by-name/ma/mapillary-desktop-uploader/package.nix
@@ -0,0 +1,44 @@
+{
+  lib,
+  fetchurl,
+  appimageTools,
+}:
+
+let
+  pname = "mapillary-desktop-uploader";
+  version = "5.0.3";
+
+  src = fetchurl {
+    url = "https://tools.mapillary.com/uploader/download/mapillary-uploader-${version}.AppImage";
+    hash = "sha256-hpWdfeuhYylO+SFD3BsKI0s/xtObCDd5OcuJ6i/aEuI=";
+  };
+
+  appimageContents = appimageTools.extract {
+    inherit pname version src;
+  };
+in
+appimageTools.wrapType2 {
+  inherit pname version src;
+
+  extraInstallCommands = ''
+    install -m 444 -D ${appimageContents}/${pname}.desktop -t $out/share/applications/
+    substituteInPlace $out/share/applications/${pname}.desktop \
+      --replace-warn 'Exec=AppRun --no-sandbox %U' 'Exec=${pname} %U' \
+      --replace-warn 'Exec=AppRun' 'Exec=${pname}'
+
+    install -m 444 -D ${appimageContents}/usr/share/icons/hicolor/512x512/apps/${pname}.png \
+      $out/share/icons/hicolor/512x512/apps/${pname}.png
+  '';
+
+  passthru.updateScript = ./update.sh;
+
+  meta = {
+    description = "Upload imagery to the Mapillary platform";
+    longDescription = "Upload large amounts of street-level imagery directly from the comfort of your desktop.";
+    homepage = "https://www.mapillary.com/desktop-uploader";
+    license = lib.licenses.unfree;
+    maintainers = with lib.maintainers; [ StrangeGirlMurph ];
+    platforms = [ "x86_64-linux" ];
+    mainProgram = "mapillary-desktop-uploader";
+  };
+}
diff --git a/pkgs/by-name/ma/mapillary-desktop-uploader/update.sh b/pkgs/by-name/ma/mapillary-desktop-uploader/update.sh
new file mode 100755
index 000000000000..0693ddd43389
--- /dev/null
+++ b/pkgs/by-name/ma/mapillary-desktop-uploader/update.sh
@@ -0,0 +1,7 @@
+#!/usr/bin/env nix-shell
+#!nix-shell -i bash -p curl common-updater-scripts
+
+set -eu -o pipefail
+
+version="$(curl -sI https://tools.mapillary.com/uploader/download/linux | grep -Fi 'location:' | sed -n 's/.*mapillary-uploader-\([0-9.]\+\)\.AppImage.*/\1/p')"
+update-source-version mapillary-desktop-uploader "$version"
