From: "JesusMtnez" <jesusmartinez93@gmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] sleek-todo: 2.0.14 -> 2.0.26
Date: Mon, 27 Jul 2026 03:44:57 +0000
Message-ID: <546160.patch.5a9431baaf4f@nixpkgs.nixlore.dev>
In-Reply-To: <546160@nixpkgs.nixlore.dev>
References: <546160@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/546160/commits/5a9431baaf4fa442601b4f44b92636836173f115
X-GitHub-Login: JesusMtnez
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

- Updated to version 2.0.26
- Added aarch64-linux and aarch64-darwin platform support
- Refactored source fetching to use suffixMap for platform-specific URLs
---
 pkgs/by-name/sl/sleek-todo/package.nix | 38 +++++++++++++++++---------
 1 file changed, 25 insertions(+), 13 deletions(-)

diff --git a/pkgs/by-name/sl/sleek-todo/package.nix b/pkgs/by-name/sl/sleek-todo/package.nix
index 70919ae938a5..f6a67e927f45 100644
--- a/pkgs/by-name/sl/sleek-todo/package.nix
+++ b/pkgs/by-name/sl/sleek-todo/package.nix
@@ -10,17 +10,28 @@
 let
 
   pname = "sleek-todo";
-  version = "2.0.14";
+  version = "2.0.26";
 
-  src =
-    fetchurl
+  suffixMap = {
+    aarch64-darwin = "mac-arm64.dmg";
+    aarch64-linux = "linux-arm64.AppImage";
+    x86_64-linux = "linux-x86_64.AppImage";
+  };
+
+  suffix =
+    suffixMap.${stdenv.hostPlatform.system}
+      or (throw "Unsupported system: ${stdenv.hostPlatform.system}");
+
+  src = fetchurl {
+    url = "https://github.com/ransome1/sleek/releases/download/v${version}/sleek-${version}-${suffix}";
+    sha256 =
       {
-        x86_64-linux = {
-          url = "https://github.com/ransome1/sleek/releases/download/v${version}/sleek-2.0.14.AppImage";
-          hash = "sha256-d2fLsCI7peuNBtjgHs1qumgPAF9eJeBYiIIffoSv9Jk=";
-        };
+        aarch64-darwin = "sha256-cQ5c9qs3Icl5vwSoU0tCM5QbrqftYUwlBBzDGaggyOE=";
+        aarch64-linux = "sha256-zcMUCLzIseipG15PQXsECNz/baAYBEzOGxh3hvw6pdg=";
+        x86_64-linux = "sha256-QpeWbnSJTCFXrj/sy+Ava7dk2OlHCzaiDoIM29q9r44=";
       }
       .${stdenv.hostPlatform.system} or (throw "Unsupported system: ${stdenv.system}");
+  };
 
   meta = {
     description = "Todo manager based on todo.txt syntax";
@@ -30,9 +41,10 @@ let
     mainProgram = "sleek-todo";
     platforms = [
       "x86_64-linux"
+      "aarch64-linux"
+      "aarch64-darwin"
     ];
   };
-  appimageContents = appimageTools.extract { inherit pname version src; };
 in
 if stdenv.hostPlatform.isDarwin then
   stdenv.mkDerivation {
@@ -54,7 +66,7 @@ if stdenv.hostPlatform.isDarwin then
     '';
   }
 else
-  appimageTools.wrapType2 {
+  appimageTools.wrapType2 (finalAttr: {
     inherit
       pname
       version
@@ -66,11 +78,11 @@ else
       wrapProgram $out/bin/sleek-todo \
         --add-flags "\''${NIXOS_OZONE_WL:+\''${WAYLAND_DISPLAY:+--ozone-platform-hint=auto --enable-features=WaylandWindowDecorations}}"
       mkdir -p $out/share/{applications,sleek}
-      cp -a ${appimageContents}/{locales,resources} $out/share/sleek
-      cp -a ${appimageContents}/usr/share/icons $out/share
-      install -Dm 444 ${appimageContents}/sleek.desktop $out/share/applications
+      cp -a ${finalAttr.contents}/{locales,resources} $out/share/sleek
+      cp -a ${finalAttr.contents}/usr/share/icons $out/share
+      install -Dm 444 ${finalAttr.contents}/sleek.desktop $out/share/applications
       substituteInPlace $out/share/applications/sleek.desktop \
       --replace-warn 'Exec=AppRun' 'Exec=${pname}'
     '';
 
-  }
+  })
