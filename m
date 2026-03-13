From: "Fl-ris" <florismenninga@gmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] gsender: init at 1.5.7
Date: Fri, 13 Mar 2026 21:46:07 +0000
Message-ID: <499685.patch.4982c4a4c807@nixpkgs.nixlore.dev>
In-Reply-To: <499685@nixpkgs.nixlore.dev>
References: <499685@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/499685/commits/4982c4a4c8075edb820102b443ea2175c0c49765
X-GitHub-Login: Fl-ris
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

gsender: init at 1.5.7

gsender: init at 1.5.7

gsender: init at 1.5.7
---
 pkgs/by-name/gs/gsender/package.nix | 41 +++++++++++++++++++++++++++++
 1 file changed, 41 insertions(+)
 create mode 100644 pkgs/by-name/gs/gsender/package.nix

diff --git a/pkgs/by-name/gs/gsender/package.nix b/pkgs/by-name/gs/gsender/package.nix
new file mode 100644
index 000000000000..d8909ad9b07d
--- /dev/null
+++ b/pkgs/by-name/gs/gsender/package.nix
@@ -0,0 +1,41 @@
+{
+  lib,
+  appimageTools,
+  fetchurl,
+}:
+
+let
+  version = "1.5.7";
+  pname = "gsender";
+
+  src = fetchurl {
+    url = "https://github.com/Sienci-Labs/gsender/releases/download/v${version}/gSender-${version}-Linux-Intel-64Bit.AppImage";
+    hash = "sha256-J+GpDJ1PU07sxAmLON3GLE6RnsrSGPYfhsdESsFU/jQ=";
+  };
+
+  appimageContents = appimageTools.extractType2 { inherit pname version src; };
+
+in
+appimageTools.wrapType2 rec {
+  inherit pname version src;
+
+  extraInstallCommands = ''
+    install -Dm444 ${appimageContents}/gsender.desktop -t $out/share/applications/
+    install -Dm444 ${appimageContents}/gsender.png -t $out/share/icons/hicolor/512x512/apps/
+
+    substituteInPlace $out/share/applications/gsender.desktop \
+      --replace-fail 'Exec=AppRun' 'Exec=${meta.mainProgram}'
+  '';
+
+  meta = {
+    description = "G-code sender for grbl and grblHAL-based CNCs";
+    homepage = "https://sienci.com/gsender/";
+    downloadPage = "https://resources.sienci.com/view/gs-installation/";
+    changelog = "https://github.com/Sienci-Labs/gsender/releases/tag/v${version}";
+    license = lib.licenses.gpl3Plus;
+    sourceProvenance = with lib.sourceTypes; [ binaryNativeCode ];
+    maintainers = with lib.maintainers; [ FlorisMenninga ];
+    platforms = [ "x86_64-linux" ];
+    mainProgram = "gsender";
+  };
+}
