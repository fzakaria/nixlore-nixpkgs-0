From: =?utf-8?q?Nelson_Estev=C3=A3o?= <nelsonmestevao@proton.me>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] beeper: 4.2.630 -> 4.2.653
Date: Thu, 19 Mar 2026 12:36:37 +0000
Message-ID: <501296.patch.387d254f7735@nixpkgs.nixlore.dev>
In-Reply-To: <501296@nixpkgs.nixlore.dev>
References: <501296@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/501296/commits/387d254f7735132d942e5b9dc02c105b6525152b
X-GitHub-Login: nelsonmestevao
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/by-name/be/beeper/package.nix | 6 +++---
 1 file changed, 3 insertions(+), 3 deletions(-)

diff --git a/pkgs/by-name/be/beeper/package.nix b/pkgs/by-name/be/beeper/package.nix
index caad08731d46..1fa9d17a8e8b 100644
--- a/pkgs/by-name/be/beeper/package.nix
+++ b/pkgs/by-name/be/beeper/package.nix
@@ -9,10 +9,10 @@
 }:
 let
   pname = "beeper";
-  version = "4.2.630";
+  version = "4.2.653";
   src = fetchurl {
     url = "https://beeper-desktop.download.beeper.com/builds/Beeper-${version}-x86_64.AppImage";
-    hash = "sha256-1oaJoQ9Ws9Bc+CQFojYCJc5ChgkHUVOKtWrT3ehGMNU=";
+    hash = "sha256-+CNPeLE+FeMVWKbTwU4mrRwwWZhNm5sHsaRBAG1wuEs=";
   };
   appimageContents = appimageTools.extract {
     inherit pname version src;
@@ -29,7 +29,7 @@ let
       sed -i -E 's/executeDownload\([^)]+\)\{/executeDownload(){return;/g' $out/resources/app/build/main/main-entry-*.mjs
 
       # hide version status element on about page otherwise a error message is shown
-      sed -i '$ a\.subview-prefs-about > div:nth-child(2) {display: none;}' $out/resources/app/build/renderer/PrefsPanes-*.css
+      sed -i '$ a\.subview-prefs-about > div:nth-child(2) {display: none;}' $out/resources/app/build/renderer/*.css
     '';
   };
 in
