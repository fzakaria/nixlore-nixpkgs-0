From: "bitbloxhub" <45184892+bitbloxhub@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] apidog: use finalAttrs
Date: Tue, 27 Oct 2026 17:34:36 +0000
Message-ID: <579728.patch.dd0b856ddcfc@nixpkgs.nixlore.dev>
In-Reply-To: <579728@nixpkgs.nixlore.dev>
References: <579728@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/579728/commits/dd0b856ddcfccda12e7eb3ce2a39e202e9913a50
X-GitHub-Login: bitbloxhub
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Part of https://github.com/NixOS/nixpkgs/issues/578068

Assisted-by: omp:openai-codex/gpt-6-luna
---
 pkgs/by-name/ap/apidog/package.nix | 43 +++++++++++++-----------------
 1 file changed, 18 insertions(+), 25 deletions(-)

diff --git a/pkgs/by-name/ap/apidog/package.nix b/pkgs/by-name/ap/apidog/package.nix
index 97d71f82f788..6a4fae65fab6 100644
--- a/pkgs/by-name/ap/apidog/package.nix
+++ b/pkgs/by-name/ap/apidog/package.nix
@@ -5,35 +5,15 @@
   makeDesktopItem,
 }:
 
-let
+appimageTools.wrapType2 (finalAttrs: {
   pname = "apidog";
   version = "2.8.52";
 
   src = fetchurl {
-    url = "https://file-assets.apidog.com/download/${version}/Apidog-${version}.AppImage";
+    url = "https://file-assets.apidog.com/download/${finalAttrs.version}/Apidog-${finalAttrs.version}.AppImage";
     hash = "sha256-xf+xMayNgJE6ms7/xvTAQj0jZlgPknHvGqNN5DQprsI=";
   };
 
-  appimageContents = appimageTools.extract {
-    inherit pname version src;
-  };
-
-  desktopItem = makeDesktopItem {
-    name = "apidog";
-    exec = "apidog %U";
-    icon = "apidog";
-    desktopName = "Apidog";
-    comment = "All-in-One API Platform: Design, Debug, Mock, Test, and Document.";
-    categories = [
-      "Development"
-      "Utility"
-    ];
-    mimeTypes = [ "x-scheme-handler/apidog" ];
-  };
-in
-appimageTools.wrapType2 {
-  inherit pname version src;
-
   extraPkgs = pkgs: [
     pkgs.nss
     pkgs.gtk3
@@ -50,11 +30,24 @@ appimageTools.wrapType2 {
   ];
 
   extraInstallCommands = ''
-    install -Dm444 ${appimageContents}/apidog.png \
+    install -Dm444 ${finalAttrs.contents}/apidog.png \
       $out/share/icons/hicolor/512x512/apps/apidog.png
   '';
 
-  desktopItems = [ desktopItem ];
+  desktopItems = [
+    (makeDesktopItem {
+      name = "apidog";
+      exec = "apidog %U";
+      icon = "apidog";
+      desktopName = "Apidog";
+      comment = "All-in-One API Platform: Design, Debug, Mock, Test, and Document.";
+      categories = [
+        "Development"
+        "Utility"
+      ];
+      mimeTypes = [ "x-scheme-handler/apidog" ];
+    })
+  ];
 
   meta = with lib; {
     description = "All-in-one API design, test, mock and documentation platform";
@@ -65,4 +58,4 @@ appimageTools.wrapType2 {
     mainProgram = "apidog";
     maintainers = with maintainers; [ DomagojAlaber ];
   };
-}
+})
