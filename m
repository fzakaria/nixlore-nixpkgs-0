From: =?utf-8?q?=E6=B3=A5=E9=B0=8D?= <Holiu618@proton.me>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] vita3k: use finalAttrs
Date: Sun, 15 Nov 2026 07:56:17 +0000
Message-ID: <588506.patch.1c68140076ff@nixpkgs.nixlore.dev>
In-Reply-To: <588506@nixpkgs.nixlore.dev>
References: <588506@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/588506/commits/1c68140076ffb195f3b7643eeab1f162655fbe0e
X-GitHub-Login: Holiu618
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/by-name/vi/vita3k/package.nix | 31 ++++++++++++++----------------
 1 file changed, 14 insertions(+), 17 deletions(-)

diff --git a/pkgs/by-name/vi/vita3k/package.nix b/pkgs/by-name/vi/vita3k/package.nix
index 43711316c57b..a625b15b7d8f 100644
--- a/pkgs/by-name/vi/vita3k/package.nix
+++ b/pkgs/by-name/vi/vita3k/package.nix
@@ -6,32 +6,29 @@
   fetchurl,
 }:
 
-appimageTools.wrapType2 rec {
+appimageTools.wrapType2 (finalAttrs: {
   pname = "vita3k";
   version = "4065";
 
   src = fetchurl {
-    url = "https://github.com/Vita3K/Vita3K-builds/releases/download/${version}/Vita3K-x86_64.AppImage";
+    url = "https://github.com/Vita3K/Vita3K-builds/releases/download/${finalAttrs.version}/Vita3K-x86_64.AppImage";
     sha256 = "sha256-jgypzFZgQeBvtuEuw51ex6r7tOqTYaIJAE3JzDRMcWI=";
   };
 
   nativeBuildInputs = [ makeWrapper ];
 
   extraPkgs = pkgs: [ pkgs.sdl3 ];
-  extraInstallCommands =
-    let
-      appimageContents = appimageTools.extract { inherit pname version src; };
-    in
-    ''
-      install -Dm444 ${appimageContents}/vita3k.desktop -t $out/share/applications
-      substituteInPlace $out/share/applications/vita3k.desktop \
-        --replace-fail "Exec=Vita3K" "Exec=vita3k"
-      cp -r ${appimageContents}/usr/share/icons $out/share
-      wrapProgram $out/bin/vita3k \
-        --set APPIMAGE 1 \
-        --unset QT_PLUGIN_PATH \
-        --unset QML2_IMPORT_PATH
-    '';
+
+  extraInstallCommands = ''
+    install -Dm444 ${finalAttrs.contents}/vita3k.desktop -t $out/share/applications
+    substituteInPlace $out/share/applications/vita3k.desktop \
+      --replace-fail "Exec=Vita3K" "Exec=vita3k"
+    cp -r ${finalAttrs.contents}/usr/share/icons $out/share
+    wrapProgram $out/bin/vita3k \
+      --set APPIMAGE 1 \
+      --unset QT_PLUGIN_PATH \
+      --unset QML2_IMPORT_PATH
+  '';
 
   passthru.updateScript = nix-update-script { };
 
@@ -43,4 +40,4 @@ appimageTools.wrapType2 rec {
     platforms = [ "x86_64-linux" ];
     mainProgram = "vita3k";
   };
-}
+})
