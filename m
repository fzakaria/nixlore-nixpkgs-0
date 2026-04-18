From: "Emiliano Panaro" <dev@ronapa.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 5/8] revpdf-editor: apply strictDeps and structuredAttrs via overrideAttrs
Date: Sat, 18 Apr 2026 22:17:06 +0000
Message-ID: <511247.patch.46f5b009fe60@nixpkgs.nixlore.dev>
In-Reply-To: <511247@nixpkgs.nixlore.dev>
References: <511247@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/511247/commits/46f5b009fe6017d274609ead5fd8c5fafd97fee7
X-GitHub-Login: e1618033
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/by-name/re/revpdf-editor/package.nix | 13 ++++++++-----
 1 file changed, 8 insertions(+), 5 deletions(-)

diff --git a/pkgs/by-name/re/revpdf-editor/package.nix b/pkgs/by-name/re/revpdf-editor/package.nix
index be2a31532161..e741be178746 100644
--- a/pkgs/by-name/re/revpdf-editor/package.nix
+++ b/pkgs/by-name/re/revpdf-editor/package.nix
@@ -1,11 +1,10 @@
-# /etc/nixos/pkgs/revpdf-editor/default.nix
 {
   lib,
   appimageTools,
   fetchurl,
 }:
 
-appimageTools.wrapType2 {
+(appimageTools.wrapType2 {
   pname = "revpdf-editor";
   version = "1.0";
 
@@ -24,11 +23,15 @@ appimageTools.wrapType2 {
     ];
 
   meta = with lib; {
-    description = "PDF editor";
+    description = "PDF editor for viewing and editing PDF files";
     homepage = "https://revpdf.com";
-    license = licenses.unfree; # o la licenza corretta
+    license = licenses.unfree;
     platforms = [ "x86_64-linux" ];
     maintainers = with maintainers; [ e1618033 ];
     sourceProvenance = [ sourceTypes.binaryNativeCode ];
   };
-}
+}).overrideAttrs
+  (_: {
+    strictDeps = true;
+    __structuredAttrs = true;
+  })
