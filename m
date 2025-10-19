From: "zimward" <zimward@zimward.moe>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] ltspice: init at 24.1.10
Date: Sun, 19 Oct 2025 13:13:01 +0000
Message-ID: <453532.patch.7942113f43d0@nixpkgs.nixlore.dev>
In-Reply-To: <453532@nixpkgs.nixlore.dev>
References: <453532@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/453532/commits/7942113f43d0df1cb750d6fa48c620da43b34f38
X-GitHub-Login: zimward
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/by-name/lt/ltspice/ltspice.sh  | 19 ++++++
 pkgs/by-name/lt/ltspice/package.nix | 91 +++++++++++++++++++++++++++++
 2 files changed, 110 insertions(+)
 create mode 100644 pkgs/by-name/lt/ltspice/ltspice.sh
 create mode 100644 pkgs/by-name/lt/ltspice/package.nix

diff --git a/pkgs/by-name/lt/ltspice/ltspice.sh b/pkgs/by-name/lt/ltspice/ltspice.sh
new file mode 100644
index 000000000000..d03f7339b651
--- /dev/null
+++ b/pkgs/by-name/lt/ltspice/ltspice.sh
@@ -0,0 +1,19 @@
+#!/usr/bin/env bash
+
+# Original Authors: fenugrec <fenugrec users sourceforge net> and Max Stabel <max dot stabel03 at gmail dot com>
+
+CONFIG_DIR="${XDG_CONFIG_HOME:-$HOME/.config}/ltspice"
+
+if [[ ! -d $CONFIG_DIR ]]; then
+   mkdir -p "$CONFIG_DIR"
+fi
+if [[ ! -f "$CONFIG_DIR/LTspice.ini" ]]; then
+   # disable sending telemetry
+   echo -e "[Options]\nCaptureAnalytics=false" > "$CONFIG_DIR/LTspice.ini"
+fi
+
+WINEPREFIX="${WINEPREFIX-"${XDG_DATA_HOME-"$HOME/.local/share"}"/ltspice}"
+if [[ ! -d $WINEPREFIX ]]; then
+   mkdir -p "$WINEPREFIX"
+fi
+WINEARCH=win64 WINEPREFIX=$WINEPREFIX WINEDLLOVERRIDES=winemenubuilder.exe=d wine start.exe /unix @outpath@/libexec/ltspice/LTspice.exe -ini $CONFIG_DIR/LTspice.ini "$@"
diff --git a/pkgs/by-name/lt/ltspice/package.nix b/pkgs/by-name/lt/ltspice/package.nix
new file mode 100644
index 000000000000..ff4e0e9f7a0d
--- /dev/null
+++ b/pkgs/by-name/lt/ltspice/package.nix
@@ -0,0 +1,91 @@
+{
+  lib,
+  stdenvNoCC,
+  fetchurl,
+  msitools,
+  icoutils,
+  imagemagick,
+  wine64,
+  makeDesktopItem,
+  copyDesktopItems,
+}:
+stdenvNoCC.mkDerivation (finalAttrs: {
+  pname = "ltspice";
+  version = "24.1.10";
+  src = fetchurl {
+    url = "https://web.archive.org/web/20251028221949/https://ltspice.analog.com/software/LTspice64.msi";
+    hash = "sha256-LSK84ogbBk9kP7LKg8rzCGDqq36XfsK4Kzn2Zwea8C4=";
+  };
+  dontUnpack = true;
+  dontConfigure = true;
+
+  nativeBuildInputs = [
+    msitools
+    icoutils
+    imagemagick
+    copyDesktopItems
+  ];
+
+  postPatch = ''
+    cp ${./ltspice.sh} ./ltspice.sh
+    substituteInPlace ./ltspice.sh \
+      --replace-fail wine ${lib.getExe wine64} \
+      --replace-fail @outpath@ $out
+  '';
+
+  buildPhase = ''
+    runHook preBuild
+    msiextract $src
+    mv -f "APPDIR:."/* .
+    mv -f "LocalAppDataFolder/LTspice"/* .
+    wrestool -x -t 14 LTspice.exe | magick ICO:- ltspice.png
+    rm Remove.exe updater.exe
+    runHook postBuild
+  '';
+
+  installPhase = ''
+    runHook preInstall
+    mkdir -p $out
+    install -Dm644 ltspice.png $out/share/pixmaps/ltspice.png
+
+    install -m755 -d $out/libexec/ltspice
+    install -m755 *.exe $out/libexec/ltspice
+    install -m655 *.zip $out/libexec/ltspice
+
+    install -Dm755 ltspice.sh $out/bin/ltspice
+    runHook postInstall
+  '';
+  desktopItems = [
+    (makeDesktopItem {
+      name = "ltspice";
+      desktopName = "LTspice";
+      comment = finalAttrs.meta.description;
+      exec = "${finalAttrs.meta.mainProgram} %f";
+      icon = "ltspice";
+      mimeTypes = [
+        "application/raw"
+        "application/asc"
+        "application/res"
+        "application/asy"
+        "application/bead"
+        "application/bjt"
+        "application/cap"
+        "application/dio"
+        "application/ind"
+        "application/jft"
+        "application/mos"
+      ];
+    })
+  ];
+
+  meta = {
+    description = "SPICE simulator, schematic capture and waveform viewer";
+    homepage = "https://www.analog.com/en/resources/design-tools-and-calculators/ltspice-simulator.html";
+    license = lib.licenses.unfree;
+    mainProgram = "ltspice";
+    maintainers = [ lib.maintainers.zimward ];
+    #technically windows too, but for that the builder would need some conditionals
+    platforms = [ "x86_64-linux" ];
+    sourceProvenance = [ lib.sourceTypes.binaryNativeCode ];
+  };
+})
