From: "qxrein" <manavrj.07@gmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] helix: init at 0.7.3.1
Date: Sat, 13 Dec 2025 08:58:20 +0000
Message-ID: <470387.patch.02e6106046f5@nixpkgs.nixlore.dev>
In-Reply-To: <470387@nixpkgs.nixlore.dev>
References: <470387@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/470387/commits/02e6106046f561041448f49322b7baadcf0878b1
X-GitHub-Login: qxrein
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 .../networking/browsers/default.nix           | 31 +++++++++++++++++++
 1 file changed, 31 insertions(+)
 create mode 100644 pkgs/applications/networking/browsers/default.nix

diff --git a/pkgs/applications/networking/browsers/default.nix b/pkgs/applications/networking/browsers/default.nix
new file mode 100644
index 000000000000..29091dec4435
--- /dev/null
+++ b/pkgs/applications/networking/browsers/default.nix
@@ -0,0 +1,31 @@
+{
+  lib,
+  fetchurl,
+  appimageTools,
+}:
+let
+  pname = "helium";
+  version = "0.7.3.1";
+  src = fetchurl {
+    url = "https://github.com/imputnet/helium-linux/releases/download/${version}/helium-${version}-x86_64.AppImage";
+    sha256 = "sha256-rYxAOGgjEP7/LZS3z3C3XodsV+TkDl3p3VbdSozHFfY=";
+  };
+  appimageContents = appimageTools.extractType2 { inherit pname version src; };
+in appimageTools.wrapType2 {
+  inherit pname version src;
+  extraInstallCommands = ''
+    install -m 444 -D ${appimageContents}/helium.desktop $out/share/applications/helium.desktop
+    install -m 444 -D ${appimageContents}/helium.png $out/share/pixmaps/helium.png
+    substituteInPlace $out/share/applications/helium.desktop \
+      --replace 'Exec=AppRun' 'Exec=${pname}'
+  '';
+  meta = with lib; {
+    description = "Privacy-focused Chromium-based browser with ad-blocking by default";
+    homepage = "https://helium.computer/";
+    license = licenses.gpl3;
+    maintainers = with maintainers; [ qxrein ];
+    platforms = [ "x86_64-linux" ];
+    mainProgram = "helium";
+    sourceProvenance = with sourceTypes; [ binaryNativeCode ];
+  };
+}
