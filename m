From: "foxtrottt" <dawn.spinal795@passmail.net>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/3] Initial addition of 'greenlight' package
Date: Mon, 18 May 2026 06:10:18 +0000
Message-ID: <521456.patch.c249d24e4ac8@nixpkgs.nixlore.dev>
In-Reply-To: <521456@nixpkgs.nixlore.dev>
References: <521456@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/521456/commits/c249d24e4ac8da3e7bba77f80c7f4cf5cbf31600
X-GitHub-Login: duckysocks22
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/by-name/gr/greenlight/package.nix | 35 ++++++++++++++++++++++++++
 1 file changed, 35 insertions(+)
 create mode 100644 pkgs/by-name/gr/greenlight/package.nix

diff --git a/pkgs/by-name/gr/greenlight/package.nix b/pkgs/by-name/gr/greenlight/package.nix
new file mode 100644
index 000000000000..2fc9bc801a87
--- /dev/null
+++ b/pkgs/by-name/gr/greenlight/package.nix
@@ -0,0 +1,35 @@
+{ lib, 
+appimageTools,
+fetchurl,
+pname ? "greenlight",
+version ? "2.4.1",
+src-appimage ? fetchurl { url = "https://github.com/unknownskl/greenlight/releases/download/v${version}/Greenlight-${version}.AppImage"; hash = "sha256-CYf0BCkQB4ms9bj9fPgEgdjHA/JvKaCxgC6wb7/bc1c=";}, }:
+let
+  src = src-appimage;
+  appimageContents = appimageTools.extractType1 { inherit pname src version; };
+in
+appimageTools.wrapType2 rec {
+  inherit pname version src;
+
+  extraInstallCommands = ''
+    # 1. Create the target directories in your package output
+    mkdir -p $out/share/applications
+    mkdir -p $out/share/icons/hicolor/512x512/apps
+    cp ${appimageContents}/greenlight-desktop.desktop $out/share/applications/${pname}.desktop
+    cp ${appimageContents}/usr/share/icons/hicolor/512x512/apps/greenlight-desktop.png $out/share/icons/hicolor/512x512/apps/${pname}.png
+    substituteInPlace $out/share/applications/${pname}.desktop \
+      --replace-fail 'Exec=AppRun' 'Exec=${meta.mainProgram}' \
+      --replace-fail 'Icon=greenlight-desktop' 'Icon=${pname}'
+  '';
+  meta = {
+    description = "Viewer for electronic invoices";
+    homepage = "https://github.com/unknownskl/greenlight";
+    downloadPage = "https://github.com/unknownskl/greenlight/releases";
+    license = lib.licenses.mit;
+    sourceProvenance = with lib.sourceTypes; [ binaryNativeCode ];
+    maintainers = with lib.maintainers; [ foxtrottt ];
+    platforms = [ "x86_64-linux" ];
+    mainProgram = pname;
+  };
+}
+
