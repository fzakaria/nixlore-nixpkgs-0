From: "Marie Ramlow" <me@nycode.dev>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] appium-inspector: 2025.3.1 -> 2025.7.3
Date: Fri, 15 Aug 2025 10:25:17 +0000
Message-ID: <433955.patch.a53b08f7d903@nixpkgs.nixlore.dev>
In-Reply-To: <433955@nixpkgs.nixlore.dev>
References: <433955@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/433955/commits/a53b08f7d903ed0ffd03c89a9c9403b78d7ee3dd
X-GitHub-Login: NyCodeGHG
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Changelogs:
- https://github.com/appium/appium-inspector/releases/tag/v2025.7.1
- https://github.com/appium/appium-inspector/releases/tag/v2025.7.2
- https://github.com/appium/appium-inspector/releases/tag/v2025.7.3
---
 pkgs/by-name/ap/appium-inspector/package.nix | 10 ++++++----
 1 file changed, 6 insertions(+), 4 deletions(-)

diff --git a/pkgs/by-name/ap/appium-inspector/package.nix b/pkgs/by-name/ap/appium-inspector/package.nix
index c8df903297b5..fbecc013731e 100644
--- a/pkgs/by-name/ap/appium-inspector/package.nix
+++ b/pkgs/by-name/ap/appium-inspector/package.nix
@@ -11,7 +11,7 @@
 
 let
   electron = electron_36;
-  version = "2025.3.1";
+  version = "2025.7.3";
 in
 
 buildNpmPackage {
@@ -22,10 +22,10 @@ buildNpmPackage {
     owner = "appium";
     repo = "appium-inspector";
     tag = "v${version}";
-    hash = "sha256-Qpk3IXoegPKLKdSSzY05cT2//45TIhyVLxESd2OeWPE=";
+    hash = "sha256-KOZD/KfEG9muNEIxqgedZe9ftvFbBsPjvtwt1yb1gWc=";
   };
 
-  npmDepsHash = "sha256-vUqX8yUZCflfkDYssQelFfJLNhDeU3K4UJPPgvvEeaI=";
+  npmDepsHash = "sha256-XJg0y4d1GgCvlq1YEQpPOIkwkpv6GbeAE32cxwj7gZ0=";
   npmFlags = [ "--ignore-scripts" ];
 
   nativeBuildInputs = [
@@ -33,6 +33,8 @@ buildNpmPackage {
     copyDesktopItems
   ];
 
+  makeCacheWritable = true;
+
   buildPhase = ''
     runHook preBuild
 
@@ -57,7 +59,7 @@ buildNpmPackage {
       --set NODE_ENV production
 
     install -m 444 -D 'app/common/renderer/assets/images/icon.png' \
-      $out/share/icons/hicolor/512x512/apps/appium-inspector.png
+      $out/share/icons/hicolor/256x256/apps/appium-inspector.png
 
     runHook postInstall
   '';
