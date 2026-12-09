From: "iridiae" <264424593+iridiae@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/2] ftb-app: Use finalAttrs Part of NixOS#578068
Date: Wed, 09 Dec 2026 09:45:54 +0000
Message-ID: <599770.patch.a5438ce29351@nixpkgs.nixlore.dev>
In-Reply-To: <599770@nixpkgs.nixlore.dev>
References: <599770@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/599770/commits/a5438ce293514c77394d37f51480deb7e8a17ec9
X-GitHub-Login: iridiae
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/by-name/ft/ftb-app/package.nix | 26 +++++++-------------------
 1 file changed, 7 insertions(+), 19 deletions(-)

diff --git a/pkgs/by-name/ft/ftb-app/package.nix b/pkgs/by-name/ft/ftb-app/package.nix
index 725f4c2cb69d..487c1f6509e0 100644
--- a/pkgs/by-name/ft/ftb-app/package.nix
+++ b/pkgs/by-name/ft/ftb-app/package.nix
@@ -5,7 +5,7 @@
   appimageTools,
   nix-update-script,
 }:
-let
+appimageTools.wrapType2 (finalAttrs: {
   pname = "ftb-app";
   version = "1.30.0";
 
@@ -14,11 +14,11 @@ let
       src' =
         {
           aarch64-linux = {
-            url = "https://piston.feed-the-beast.com/app/ftb-app-linux-${version}-arm64.AppImage";
+            url = "https://piston.feed-the-beast.com/app/ftb-app-linux-${finalAttrs.version}-arm64.AppImage";
             hash = "sha256-ldH3LhdXwS3vhiUYA/DdO2l7tRpRMs0EC70eeNNHcSc=";
           };
           x86_64-linux = {
-            url = "https://piston.feed-the-beast.com/app/ftb-app-linux-${version}-x86_64.AppImage";
+            url = "https://piston.feed-the-beast.com/app/ftb-app-linux-${finalAttrs.version}-x86_64.AppImage";
             hash = "sha256-NsZXfQj6exU2JWHCT+/NQJ/ivjVrIWVU7lajeS4bDrY=";
           };
         }
@@ -31,34 +31,22 @@ let
   meta = {
     description = "Feed the Beast desktop app";
     homepage = "https://www.feed-the-beast.com/ftb-app";
-    changelog = "https://www.feed-the-beast.com/ftb-app/changes#${version}";
+    changelog = "https://www.feed-the-beast.com/ftb-app/changes#${finalAttrs.version}";
     license = lib.licenses.lgpl21Only;
     maintainers = with lib.maintainers; [ nagymathev ];
     mainProgram = "ftb-app"; # This might need a change for darwin
     platforms = with lib.platforms; linux;
   };
-in
-let
-  appimageContents = appimageTools.extract { inherit pname src version; };
-in
-appimageTools.wrapType2 {
-  inherit
-    pname
-    src
-    version
-    passthru
-    meta
-    ;
 
   extraInstallCommands = ''
     for size in 16x16 32x32 48x48 64x64 128x128 256x256 512x512; do
-      install -Dm644 ${appimageContents}/usr/share/icons/hicolor/$size/apps/ftb-app.png \
+      install -Dm644 ${finalAttrs.contents}/usr/share/icons/hicolor/$size/apps/ftb-app.png \
         $out/share/icons/hicolor/$size/apps/ftb-app.png
     done
 
-    install -Dm644 ${appimageContents}/ftb-app.desktop \
+    install -Dm644 ${finalAttrs.contents}/ftb-app.desktop \
       $out/share/applications/ftb-app.desktop
     substituteInPlace $out/share/applications/ftb-app.desktop \
       --replace-fail 'Exec=AppRun' 'Exec=ftb-app'
   '';
-}
+})
