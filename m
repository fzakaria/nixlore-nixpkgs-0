From: "Niklas Thorild" <niklas@thorild.se>
To: nixpkgs@nixlore.dev
Subject: [PATCH 2/2] qidi-studio-bin: init at 2.02.00.61
Date: Tue, 16 Sep 2025 13:45:09 +0000
Message-ID: <443439.patch.84e5cc9501ea@nixpkgs.nixlore.dev>
In-Reply-To: <443439@nixpkgs.nixlore.dev>
References: <443439@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/443439/commits/84e5cc9501ea6d24a4a1eeb723a8f51b920145ac
X-GitHub-Login: niklasthorild
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/by-name/qi/qidi-studio-bin/package.nix | 53 +++++++++++++++++++++
 1 file changed, 53 insertions(+)
 create mode 100644 pkgs/by-name/qi/qidi-studio-bin/package.nix

diff --git a/pkgs/by-name/qi/qidi-studio-bin/package.nix b/pkgs/by-name/qi/qidi-studio-bin/package.nix
new file mode 100644
index 000000000000..3acb608a37f4
--- /dev/null
+++ b/pkgs/by-name/qi/qidi-studio-bin/package.nix
@@ -0,0 +1,53 @@
+{
+  appimageTools,
+  fetchurl,
+  webkitgtk_4_1,
+  lib,
+  makeWrapper,
+}:
+let
+  pname = "qidi-studio";
+  version = "2.02.00.61";
+
+  src = fetchurl {
+    url = "https://github.com/QIDITECH/QIDIStudio/releases/download/v${version}/QIDIStudio_${version}_Ubuntu24.AppImage";
+    hash = "sha256-5oRDxd4xUWQvi5h+DYyLAno9niozoxXxPYlfAgHWTPw=";
+  };
+
+  appimageContents = appimageTools.extract {
+    inherit version pname src;
+  };
+in
+appimageTools.wrapType2 {
+  inherit pname version src;
+  extraPkgs = pkgs: [
+    webkitgtk_4_1
+  ];
+
+  nativeBuildInputs = [ makeWrapper ];
+
+  extraInstallCommands = ''
+    install -m 444 -D ${appimageContents}/QIDIStudio.desktop $out/share/applications/QIDIStudio.desktop
+    install -m 444 -D ${appimageContents}/QIDIStudio.png \
+      $out/share/icons/hicolor/scalable/apps/QIDIStudio.png
+    substituteInPlace $out/share/applications/QIDIStudio.desktop \
+      --replace-fail 'Exec=AppRun' 'Exec=${pname}'
+    wrapProgram "$out/bin/${pname}" \
+      --set-default WEBKIT_DISABLE_COMPOSITING_MODE 0 \
+      --set-default WEBKIT_DISABLE_DMABUF_RENDERER 0 \
+  '';
+
+  meta = {
+    description = "Slicer for QIDI 3D Printers, based on Bambu Studio";
+    longDescription = ''
+      QIDI Studio is a professional 3D printer slicing software，which is perfectly compatible with all printers and 3D printing filaments of QIDI Technology.
+      Multi-platform support, simple inerface, easy to use, complate functions, easy to learn 3D printing.  
+    '';
+    homepage = "https://github.com/QIDITECH/QIDIStudio";
+    license = lib.licenses.agpl3Plus;
+    maintainers = with lib.maintainers; [ niklasthorild ];
+    mainProgram = "qidi-studio";
+    platforms = [ "x86_64-linux" ];
+    sourceProvenance = with lib.sourceTypes; [ binaryNativeCode ];
+  };
+}
