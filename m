From: "Keenan Weaver" <keenanweaver@protonmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] protonup-qt: 2.15.1 -> 2.16.0
Date: Mon, 09 Nov 2026 00:43:17 +0000
Message-ID: <585201.patch.87954eade6c4@nixpkgs.nixlore.dev>
In-Reply-To: <585201@nixpkgs.nixlore.dev>
References: <585201@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/585201/commits/87954eade6c4788bd23af8edd5c0ea06d25e7b69
X-GitHub-Login: keenanweaver
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/by-name/pr/protonup-qt/package.nix | 31 ++++++++++++++-----------
 1 file changed, 18 insertions(+), 13 deletions(-)

diff --git a/pkgs/by-name/pr/protonup-qt/package.nix b/pkgs/by-name/pr/protonup-qt/package.nix
index 19e70e92dab7..60fe70a3830c 100644
--- a/pkgs/by-name/pr/protonup-qt/package.nix
+++ b/pkgs/by-name/pr/protonup-qt/package.nix
@@ -5,39 +5,44 @@
   makeWrapper,
   nix-update-script,
 }:
+
+let
+  appId = "net.davidotek.pupgui2";
+in
 appimageTools.wrapType2 (finalAttrs: {
   pname = "protonup-qt";
-  version = "2.15.1";
+  version = "2.16.0";
+
   src = fetchurl {
     url = "https://github.com/DavidoTek/ProtonUp-Qt/releases/download/v${finalAttrs.version}/ProtonUp-Qt-${finalAttrs.version}-x86_64.AppImage";
-    hash = "sha256-/Xjvsf+gkHpSV4RGJJS5tCk4+f18AZ8+rqO4+vg36ME=";
+    hash = "sha256-hipxdQLwuWAfI+hJpLTf49aa7X58omLPG9xKVT+N5+w=";
   };
 
+  extraPkgs = pkgs: [ pkgs.zstd ];
+
   nativeBuildInputs = [ makeWrapper ];
 
   extraInstallCommands = ''
-    install -Dm644 ${finalAttrs.contents}/net.davidotek.pupgui2.desktop $out/share/applications/protonup-qt.desktop
-    install -Dm644 ${finalAttrs.contents}/net.davidotek.pupgui2.png $out/share/pixmaps/protonup-qt.png
-    substituteInPlace $out/share/applications/protonup-qt.desktop \
-      --replace-fail "Exec=net.davidotek.pupgui2" "Exec=protonup-qt" \
-      --replace-fail "Icon=net.davidotek.pupgui2" "Icon=protonup-qt"
-    wrapProgram $out/bin/protonup-qt \
+    cp -r ${finalAttrs.contents}/usr/share $out
+    chmod -R u+w $out/share
+    substituteInPlace $out/share/applications/${appId}.desktop \
+      --replace-fail "Exec=${appId}" "Exec=${finalAttrs.meta.mainProgram}"
+
+    wrapProgram $out/bin/${finalAttrs.meta.mainProgram} \
       --unset QT_PLUGIN_PATH \
       --unset QML2_IMPORT_PATH
   '';
 
-  extraPkgs = pkgs: with pkgs; [ zstd ];
-
   passthru.updateScript = nix-update-script { };
 
   meta = {
-    homepage = "https://davidotek.github.io/protonup-qt/";
     description = "Install and manage Proton-GE and Luxtorpeda for Steam and Wine-GE for Lutris with this graphical user interface";
+    homepage = "https://davidotek.github.io/protonup-qt/";
+    changelog = "https://github.com/DavidoTek/ProtonUp-Qt/releases/tag/v${finalAttrs.version}";
     license = lib.licenses.gpl3Plus;
     sourceProvenance = with lib.sourceTypes; [ binaryNativeCode ];
+    maintainers = with lib.maintainers; [ michaelBelsanti ];
     mainProgram = "protonup-qt";
-    changelog = "https://github.com/DavidoTek/ProtonUp-Qt/releases/tag/v${finalAttrs.version}";
     platforms = [ "x86_64-linux" ];
-    maintainers = with lib.maintainers; [ michaelBelsanti ];
   };
 })
