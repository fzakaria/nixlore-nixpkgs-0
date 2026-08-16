From: "Guy Chronister" <guychronister@outlook.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 07/19] chrysalis: switch to finalAttrs pattern in appimageTools
Date: Sun, 16 Aug 2026 16:56:10 +0000
Message-ID: <553377.patch.d78e4546261a@nixpkgs.nixlore.dev>
In-Reply-To: <553377@nixpkgs.nixlore.dev>
References: <553377@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/553377/commits/d78e4546261a1312a4ea169fbefbe2da98d3143e
X-GitHub-Login: guylamar2006
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/by-name/ch/chrysalis/package.nix | 17 +++++++----------
 1 file changed, 7 insertions(+), 10 deletions(-)

diff --git a/pkgs/by-name/ch/chrysalis/package.nix b/pkgs/by-name/ch/chrysalis/package.nix
index 323369883d9d..fb5bfc64db30 100644
--- a/pkgs/by-name/ch/chrysalis/package.nix
+++ b/pkgs/by-name/ch/chrysalis/package.nix
@@ -4,17 +4,14 @@
   fetchurl,
 }:
 
-let
+appimageTools.wrapType2 (finalAttrs: {
   pname = "chrysalis";
   version = "0.13.3";
+
   src = fetchurl {
-    url = "https://github.com/keyboardio/chrysalis/releases/download/v${version}/chrysalis-${version}-x64.AppImage";
+    url = "https://github.com/keyboardio/chrysalis/releases/download/v${finalAttrs.version}/chrysalis-${finalAttrs.version}-x64.AppImage";
     hash = "sha512-F6Y87rgIclj1OA3gVX/gqqp9AvXKQlBXrbqk/26F1KHPF9NzHJgVmeszSo3Nhb6xg4CzWmzkqc8IW2H/Bg57kw==";
   };
-  appimageContents = appimageTools.extract { inherit pname version src; };
-in
-appimageTools.wrapType2 {
-  inherit pname version src;
 
   extraPkgs = pkgs: [ pkgs.glib ];
 
@@ -24,17 +21,17 @@ appimageTools.wrapType2 {
 
   extraInstallCommands = ''
     install -m 444 \
-      -D ${appimageContents}/usr/lib/chrysalis/resources/static/udev/60-kaleidoscope.rules \
+      -D ${finalAttrs.contents}/usr/lib/chrysalis/resources/static/udev/60-kaleidoscope.rules \
       -t $out/lib/udev/rules.d
 
     install -m 444 \
-        -D ${appimageContents}/Chrysalis.desktop \
+        -D ${finalAttrs.contents}/Chrysalis.desktop \
         -t $out/share/applications
     substituteInPlace \
         $out/share/applications/Chrysalis.desktop \
         --replace-fail 'Exec=Chrysalis' 'Exec=chrysalis'
 
-    cp -r ${appimageContents}/usr/share $out/share
+    cp -r ${finalAttrs.contents}/usr/share $out/share
   '';
 
   passthru.updateScript = ./update.sh;
@@ -52,4 +49,4 @@ appimageTools.wrapType2 {
     mainProgram = "chrysalis";
     sourceProvenance = with lib.sourceTypes; [ binaryNativeCode ];
   };
-}
+})
