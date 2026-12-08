From: "Aryan" <aryan.chaudhary.akb@gmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 2/3] galleria-bin: init at 0.27.9
Date: Tue, 08 Dec 2026 18:09:21 +0000
Message-ID: <599515.patch.8ec4a8600ddd@nixpkgs.nixlore.dev>
In-Reply-To: <599515@nixpkgs.nixlore.dev>
References: <599515@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/599515/commits/8ec4a8600dddc33464f1039842aba4ab22b6df68
X-GitHub-Login: ARYAN007H
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/by-name/ga/galleria-bin/package.nix | 57 ++++++++++++++++++++++++
 1 file changed, 57 insertions(+)
 create mode 100644 pkgs/by-name/ga/galleria-bin/package.nix

diff --git a/pkgs/by-name/ga/galleria-bin/package.nix b/pkgs/by-name/ga/galleria-bin/package.nix
new file mode 100644
index 000000000000..35c87cd2c869
--- /dev/null
+++ b/pkgs/by-name/ga/galleria-bin/package.nix
@@ -0,0 +1,57 @@
+{
+  appimageTools,
+  fetchurl,
+  lib,
+}:
+
+let
+  pname = "galleria-bin";
+  version = "0.27.9";
+
+  src = fetchurl {
+    url = "https://github.com/ARYAN007H/galleria/releases/download/v${version}/Galleria.Expressive_${version}_amd64.AppImage";
+    hash = "sha256-LiIYCuiJNYU9ZVTZ5I1bTzCLKTFp541EyMk3RZkxyQM=";
+  };
+
+  appimageContents = appimageTools.extract {
+    inherit pname version src;
+  };
+in
+appimageTools.wrapType2 {
+  inherit pname version src;
+
+  extraPkgs =
+    pkgs: with pkgs; [
+      alsa-lib
+      libGL
+      libxkbcommon
+      webkitgtk_4_1
+    ];
+
+  extraInstallCommands = ''
+    # Older nixpkgs names the launcher after pname-version; current ones use
+    # pname. Normalise to the plain command name in both cases.
+    if [ -e $out/bin/galleria-bin-${version} ]; then
+      mv $out/bin/galleria-bin-${version} $out/bin/galleria-bin
+    fi
+
+    install -m 444 -D ${appimageContents}/usr/share/applications/"Galleria Expressive.desktop" \
+      $out/share/applications/galleria.desktop
+    substituteInPlace $out/share/applications/galleria.desktop \
+      --replace-fail "Exec=galleria_expressive" "Exec=galleria-bin"
+
+    cp -r ${appimageContents}/usr/share/icons $out/share
+    install -m 444 -D ${appimageContents}/"Galleria Expressive.png" \
+      $out/share/pixmaps/galleria_expressive.png
+  '';
+
+  meta = {
+    description = "Offline-first photo library and RAW developer with a Material 3 Liquid Glass interface";
+    homepage = "https://github.com/ARYAN007H/galleria";
+    license = lib.licenses.asl20;
+    mainProgram = "galleria-bin";
+    platforms = [ "x86_64-linux" ];
+    sourceProvenance = [ lib.sourceTypes.binaryNativeCode ];
+    maintainers = [ lib.maintainers.aryan007h ];
+  };
+}
