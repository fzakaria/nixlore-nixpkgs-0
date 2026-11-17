From: "Guy Chronister" <guychronister@outlook.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 2/2] tusk: switch to finalAttrs pattern
Date: Tue, 17 Nov 2026 22:08:08 +0000
Message-ID: <589655.patch.6bdb9c126454@nixpkgs.nixlore.dev>
In-Reply-To: <589655@nixpkgs.nixlore.dev>
References: <589655@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/589655/commits/6bdb9c1264545d89e8ec794b7f502a9d03cafc39
X-GitHub-Login: guylamar2006
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/by-name/tu/tusk/package.nix | 16 ++++++++--------
 1 file changed, 8 insertions(+), 8 deletions(-)

diff --git a/pkgs/by-name/tu/tusk/package.nix b/pkgs/by-name/tu/tusk/package.nix
index ec5bad88a83b..d21df911ea76 100644
--- a/pkgs/by-name/tu/tusk/package.nix
+++ b/pkgs/by-name/tu/tusk/package.nix
@@ -5,24 +5,24 @@
   makeDesktopItem,
 }:
 
-appimageTools.wrapType2 rec {
+appimageTools.wrapType2 (finalAttrs: {
   pname = "tusk";
   version = "0.23.0";
 
   desktopItem = makeDesktopItem {
-    name = pname;
-    exec = pname;
+    name = "tusk";
+    exec = "tusk";
     icon = fetchurl {
-      url = "https://raw.githubusercontent.com/klaussinani/tusk/v${version}/static/Icon.png";
+      url = "https://raw.githubusercontent.com/klaussinani/tusk/v${finalAttrs.version}/static/Icon.png";
       sha256 = "1jqclyrjgg6hir45spg75plfmd8k9nrsrzw3plbcg43s5m1qzihb";
     };
-    desktopName = pname;
+    desktopName = "tusk";
     genericName = "Evernote desktop app";
     categories = [ "Application" ];
   };
 
   src = fetchurl {
-    url = "https://github.com/klaussinani/tusk/releases/download/v${version}/tusk-${version}-x86_64.AppImage";
+    url = "https://github.com/klaussinani/tusk/releases/download/v${finalAttrs.version}/tusk-${finalAttrs.version}-x86_64.AppImage";
     sha256 = "02q7wsnhlyq8z74avflrm7805ny8fzlmsmz4bmafp4b4pghjh5ky";
   };
 
@@ -32,7 +32,7 @@ appimageTools.wrapType2 rec {
 
   extraInstallCommands = ''
     mkdir "$out/share"
-    ln -s "${desktopItem}/share/applications" "$out/share/"
+    ln -s "${finalAttrs.desktopItem}/share/applications" "$out/share/"
   '';
 
   meta = {
@@ -46,4 +46,4 @@ appimageTools.wrapType2 rec {
     platforms = [ "x86_64-linux" ];
     mainProgram = "tusk";
   };
-}
+})
