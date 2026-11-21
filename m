From: "Guy Chronister" <guychronister@outlook.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] kchat: use finalAttrs
Date: Sat, 21 Nov 2026 14:07:58 +0000
Message-ID: <591334.patch.fe8b9d0cd730@nixpkgs.nixlore.dev>
In-Reply-To: <591334@nixpkgs.nixlore.dev>
References: <591334@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/591334/commits/fe8b9d0cd73021fc532b7f57ca96b83443df8bd5
X-GitHub-Login: guylamar2006
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/by-name/kc/kchat/package.nix | 32 ++++++++++++++-----------------
 1 file changed, 14 insertions(+), 18 deletions(-)

diff --git a/pkgs/by-name/kc/kchat/package.nix b/pkgs/by-name/kc/kchat/package.nix
index e7d087534a7f..a095a4a892ec 100644
--- a/pkgs/by-name/kc/kchat/package.nix
+++ b/pkgs/by-name/kc/kchat/package.nix
@@ -4,30 +4,26 @@
   appimageTools,
 }:
 
-appimageTools.wrapType2 rec {
+appimageTools.wrapType2 (finalAttrs: {
   pname = "kchat";
   version = "3.5.3";
 
   src = fetchurl {
-    url = "https://download.storage5.infomaniak.com/kchat/kchat-desktop-${version}-linux-x86_64.AppImage";
-    name = "kchat-${version}.AppImage";
+    url = "https://download.storage5.infomaniak.com/kchat/kchat-desktop-${finalAttrs.version}-linux-x86_64.AppImage";
+    name = "kchat-${finalAttrs.version}.AppImage";
     hash = "sha256-1WlOKVjazzmPuAbJR5woP0sE9EkSxmcsJnZrmTotFYg=";
   };
 
-  extraInstallCommands =
-    let
-      contents = appimageTools.extract { inherit pname version src; };
-    in
-    ''
-      mkdir -p "$out/share/applications"
-      mkdir -p "$out/share/lib/kchat"
-      cp -r ${contents}/{locales,resources} "$out/share/lib/kchat"
-      cp -r ${contents}/usr/* "$out"
-      cp "${contents}/kchat-desktop.desktop" "$out/share/applications/"
-      mv "$out/bin/kchat" "$out/bin/${meta.mainProgram}" || true
-      install -m 444 -D ${contents}/kchat-desktop.desktop $out/share/applications/kchat-desktop.desktop
-      substituteInPlace $out/share/applications/kchat-desktop.desktop --replace-fail 'Exec=AppRun' 'Exec=${meta.mainProgram}'
-    '';
+  extraInstallCommands = ''
+    mkdir -p "$out/share/applications"
+    mkdir -p "$out/share/lib/kchat"
+    cp -r ${finalAttrs.contents}/{locales,resources} "$out/share/lib/kchat"
+    cp -r ${finalAttrs.contents}/usr/* "$out"
+    cp "${finalAttrs.contents}/kchat-desktop.desktop" "$out/share/applications/"
+    mv "$out/bin/kchat" "$out/bin/kchat" || true
+    install -m 444 -D ${finalAttrs.contents}/kchat-desktop.desktop $out/share/applications/kchat-desktop.desktop
+    substituteInPlace $out/share/applications/kchat-desktop.desktop --replace-fail 'Exec=AppRun' 'Exec=kchat'
+  '';
 
   meta = {
     description = "Instant messaging service part of Infomaniak KSuite";
@@ -42,4 +38,4 @@ appimageTools.wrapType2 rec {
       security via your Internet browser, mobile phone, tablet or computer.
     '';
   };
-}
+})
