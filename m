From: "Guy Chronister" <guychronister@outlook.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] lmstudio: use finalAttrs in appimageTools
Date: Tue, 17 Nov 2026 22:36:43 +0000
Message-ID: <589665.patch.8e93faf37b90@nixpkgs.nixlore.dev>
In-Reply-To: <589665@nixpkgs.nixlore.dev>
References: <589665@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/589665/commits/8e93faf37b908bbf77ee4deee56a37683d3ada92
X-GitHub-Login: guylamar2006
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/by-name/lm/lmstudio/linux.nix | 11 +++++------
 1 file changed, 5 insertions(+), 6 deletions(-)

diff --git a/pkgs/by-name/lm/lmstudio/linux.nix b/pkgs/by-name/lm/lmstudio/linux.nix
index dccb5b344ee2..285d6611ea3a 100644
--- a/pkgs/by-name/lm/lmstudio/linux.nix
+++ b/pkgs/by-name/lm/lmstudio/linux.nix
@@ -12,9 +12,8 @@
 let
   src = fetchurl { inherit url hash; };
 
-  appimageContents = appimageTools.extract { inherit pname version src; };
 in
-appimageTools.wrapType2 {
+appimageTools.wrapType2 (finalAttrs: {
   inherit
     meta
     pname
@@ -28,9 +27,9 @@ appimageTools.wrapType2 {
   extraInstallCommands = ''
     # upstream ships pre-rendered icons for every hicolor size
     mkdir -p $out/share/icons
-    cp -r ${appimageContents}/usr/share/icons/hicolor $out/share/icons/
+    cp -r ${finalAttrs.contents}/usr/share/icons/hicolor $out/share/icons/
 
-    install -m 444 -D ${appimageContents}/ai.elementlabs.lmstudio.desktop \
+    install -m 444 -D ${finalAttrs.contents}/ai.elementlabs.lmstudio.desktop \
       -t $out/share/applications
 
     # Rename the main executable from lmstudio to lm-studio
@@ -40,8 +39,8 @@ appimageTools.wrapType2 {
       --replace-fail 'Exec=AppRun %U' 'Exec=lm-studio %U'
 
     # lms cli tool
-    install -m 755 ${appimageContents}/resources/app/.webpack/lms $out/bin/
+    install -m 755 ${finalAttrs.contents}/resources/app/.webpack/lms $out/bin/
 
     patchelf --set-interpreter "${stdenv.cc.bintools.dynamicLinker}" $out/bin/lms
   '';
-}
+})
