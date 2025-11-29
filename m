From: "ash" <x-hv2j5m@keysmash.solutions>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] fflogs: 8.17.85 -> 8.17.101
Date: Sat, 29 Nov 2025 13:18:35 +0000
Message-ID: <466263.patch.1aa488682700@nixpkgs.nixlore.dev>
In-Reply-To: <466263@nixpkgs.nixlore.dev>
References: <466263@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/466263/commits/1aa488682700a9a0665adcebdd79c8ea85a6e19e
X-GitHub-Login: nixpkgs-ci
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

(cherry picked from commit 3a0c2bb120f4968a1d814e289a2830b852251ff8)
---
 pkgs/by-name/ff/fflogs/package.nix | 6 +++---
 1 file changed, 3 insertions(+), 3 deletions(-)

diff --git a/pkgs/by-name/ff/fflogs/package.nix b/pkgs/by-name/ff/fflogs/package.nix
index 8cb23a6b8a53..efb7bd7182fa 100644
--- a/pkgs/by-name/ff/fflogs/package.nix
+++ b/pkgs/by-name/ff/fflogs/package.nix
@@ -6,10 +6,10 @@
 
 let
   pname = "fflogs";
-  version = "8.17.85";
+  version = "8.17.101";
   src = fetchurl {
     url = "https://github.com/RPGLogs/Uploaders-fflogs/releases/download/v${version}/fflogs-v${version}.AppImage";
-    hash = "sha256-vI2WI9CeupQf96GxW89D8Z8R/h1hB5Rfib2A+4Yd6zc=";
+    hash = "sha256-yCnFN46/vHrQA8KkaoWQUBCOZ1+6Oa4UkdUhCghGByo=";
   };
   extracted = appimageTools.extractType2 { inherit pname version src; };
 in
@@ -21,7 +21,7 @@ appimageTools.wrapType2 {
     cp -r ${extracted}/usr/share/icons $out/share/
     chmod -R +w $out/share/
     test ! -e $out/share/icons/hicolor/0x0 # check for regression of https://github.com/electron-userland/electron-builder/issues/5294
-    cp ${extracted}/fflogs.desktop $out/share/applications/
+    cp ${extracted}/'FF Logs Uploader.desktop' $out/share/applications/fflogs.desktop
     sed -i 's@^Exec=AppRun --no-sandbox@Exec=fflogs@g' $out/share/applications/fflogs.desktop
   '';
 
