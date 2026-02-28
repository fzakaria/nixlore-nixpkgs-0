From: "Brandon Talbot" <bjtal91@gmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 2/5] polymath: init at 1.4.0.7
Date: Sat, 28 Feb 2026 05:28:33 +0000
Message-ID: <495100.patch.24fa67775eb4@nixpkgs.nixlore.dev>
In-Reply-To: <495100@nixpkgs.nixlore.dev>
References: <495100@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/495100/commits/24fa67775eb440ce85bcc4e38fbd31f1a667695c
X-GitHub-Login: DarkJaguar91
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/by-name/po/polymath/package.nix | 81 ++++++++++++++++++++++++++++
 1 file changed, 81 insertions(+)
 create mode 100644 pkgs/by-name/po/polymath/package.nix

diff --git a/pkgs/by-name/po/polymath/package.nix b/pkgs/by-name/po/polymath/package.nix
new file mode 100644
index 000000000000..96108ce75459
--- /dev/null
+++ b/pkgs/by-name/po/polymath/package.nix
@@ -0,0 +1,81 @@
+{
+  lib,
+  stdenv,
+  fetchurl,
+
+  dpkg,
+  autoPatchelfHook,
+  makeWrapper,
+
+  atk,
+  coreutils,
+  glib,
+  gnugrep,
+  libayatana-appindicator,
+  libusb1,
+  mpv,
+}:
+stdenv.mkDerivation rec {
+  pname = "polymath";
+  version = "1.4.0.7";
+
+  src = fetchurl {
+    url = "https://fluxkeyboard.com/updates/polymath/linux/deb/polymath_${version}_amd64.deb";
+    hash = "sha256-EYLBTd9r0s3Bxm4Gy8wbCNS0dyuXLI1jt6raSzrP/00=";
+  };
+
+  nativeBuildInputs = [
+    dpkg
+    makeWrapper
+    autoPatchelfHook
+  ];
+  buildInputs = [
+    atk
+    glib
+    libayatana-appindicator
+    libusb1
+    mpv
+  ];
+
+  dontBuild = true;
+
+  installPhase = ''
+    runHook preInstall
+
+    mkdir $out
+    mv usr/* $out/
+    rmdir usr
+    mv ./* $out/
+
+    # Move Pixmaps to icons folder
+    mkdir -p $out/share/icons/hicolor/512x512/apps
+    mv $out/share/pixmaps/polymath.png $out/share/icons/hicolor/512x512/apps/
+    rmdir $out/share/pixmaps
+
+    # patch launch binary
+    makeWrapper $out/opt/polymath/polymath $out/bin/polymath \
+        --prefix PATH : ${
+          lib.makeBinPath [
+            coreutils
+            gnugrep
+          ]
+        }
+
+    # Fix Paths in Desktop file
+    sed -i -e "s|Exec=.*|Exec=$out/bin/polymath|g" $out/share/applications/polymath.desktop
+    sed -i -e "s|Icon=.*|Icon=polymath|g" $out/share/applications/polymath.desktop
+
+    runHook postInstall
+  '';
+
+  meta = {
+    description = "Flux Keyboard Software: Polymath";
+    homepage = "https://fluxkeyboard.com/";
+    sourceProvenance = with lib.sourceTypes; [ binaryNativeCode ];
+    license = lib.licenses.unfree;
+    maintainers = with lib.maintainers; [
+      darkjaguar91
+    ];
+    platforms = [ "x86_64-linux" ];
+  };
+}
