From: "Gaetan Pawlowski" <gaetan@gaetinux.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 2/2] kdrive: init at 3.8.7.1
Date: Thu, 10 Sep 2026 20:48:22 +0000
Message-ID: <561995.patch.ce437d2c369f@nixpkgs.nixlore.dev>
In-Reply-To: <561995@nixpkgs.nixlore.dev>
References: <561995@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/561995/commits/ce437d2c369fafd3af086be3307f9d3d1b4aa992
X-GitHub-Login: gaetinux
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Assisted-by: ChatGPT (GPT-5.6 Sol)
---
 pkgs/by-name/kd/kdrive/package.nix | 43 ++++++++++++++++++++++++++++++
 1 file changed, 43 insertions(+)
 create mode 100644 pkgs/by-name/kd/kdrive/package.nix

diff --git a/pkgs/by-name/kd/kdrive/package.nix b/pkgs/by-name/kd/kdrive/package.nix
new file mode 100644
index 000000000000..b1ca9b2ff841
--- /dev/null
+++ b/pkgs/by-name/kd/kdrive/package.nix
@@ -0,0 +1,43 @@
+{
+  lib,
+  fetchurl,
+  appimageTools,
+}:
+
+appimageTools.wrapType2 rec {
+  pname = "kdrive";
+  version = "3.8.7.1";
+
+  src = fetchurl {
+    url = "https://download.storage.infomaniak.com/drive/desktopclient/kDrive-${version}-amd64.AppImage";
+    name = "kdrive-${version}.AppImage";
+    hash = "sha256-jWV/D6WKBj4xXtZ2tBaLINMEcKpcy0FgrlsF+hqqQ3o=";
+  };
+
+  extraInstallCommands =
+    let
+      contents = appimageTools.extract { inherit pname version src; };
+    in
+    ''
+      install -m 444 -D \
+        ${contents}/usr/share/applications/kDrive_client.desktop \
+        $out/share/applications/kDrive_client.desktop
+
+      install -m 444 -D \
+        ${contents}/usr/share/icons/hicolor/64x64/apps/kdrive-win.png \
+        $out/share/icons/hicolor/64x64/apps/kdrive-win.png
+
+      substituteInPlace $out/share/applications/kDrive_client.desktop \
+        --replace-fail 'Exec=kDrive' 'Exec=kdrive'
+    '';
+
+  meta = {
+    description = "Desktop synchronization client for Infomaniak cloud storage";
+    homepage = "https://www.infomaniak.com/en/apps/download-kdrive";
+    license = lib.licenses.gpl3Plus;
+    maintainers = [ lib.maintainers.gaetinux ];
+    mainProgram = "kdrive";
+    platforms = [ "x86_64-linux" ];
+    sourceProvenance = [ lib.sourceTypes.binaryNativeCode ];
+  };
+}
