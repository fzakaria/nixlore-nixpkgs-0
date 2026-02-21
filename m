From: "Guy Chronister" <guychronister@outlook.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 09/52] alfaview: hardcode pname value in URL, switch to --replace-fail, finalAttrs
Date: Sat, 21 Feb 2026 14:28:07 +0000
Message-ID: <492790.patch.4d948d71fba6@nixpkgs.nixlore.dev>
In-Reply-To: <492790@nixpkgs.nixlore.dev>
References: <492790@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/492790/commits/4d948d71fba6eda247f7b69ea85f995d03eed497
X-GitHub-Login: player131007
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/by-name/al/alfaview/package.nix | 14 +++++++-------
 1 file changed, 7 insertions(+), 7 deletions(-)

diff --git a/pkgs/by-name/al/alfaview/package.nix b/pkgs/by-name/al/alfaview/package.nix
index fe9d38198f42..9c5cad8b3489 100644
--- a/pkgs/by-name/al/alfaview/package.nix
+++ b/pkgs/by-name/al/alfaview/package.nix
@@ -29,12 +29,12 @@
   libx11,
 }:
 
-stdenv.mkDerivation rec {
+stdenv.mkDerivation (finalAttrs: {
   pname = "alfaview";
   version = "9.24.1";
 
   src = fetchurl {
-    url = "https://assets.alfaview.com/stable/linux/deb/${pname}_${version}.deb";
+    url = "https://assets.alfaview.com/stable/linux/deb/alfaview_${finalAttrs.version}.deb";
     hash = "sha256-vRo5ZD3yYTWhR6fbc/HFtBBbYuq3cGbxPuDlSt5D8XM=";
   };
 
@@ -72,7 +72,7 @@ stdenv.mkDerivation rec {
     libxcb-render-util
   ];
 
-  libPath = lib.makeLibraryPath buildInputs;
+  libPath = lib.makeLibraryPath finalAttrs.buildInputs;
 
   dontBuild = true;
   dontConfigure = true;
@@ -84,11 +84,11 @@ stdenv.mkDerivation rec {
     mv opt $out
 
     substituteInPlace $out/share/applications/alfaview.desktop \
-      --replace "/opt/alfaview" "$out/bin" \
-      --replace "/usr/share/pixmaps/alfaview_production.png" alfaview_production
+      --replace-fail "/opt/alfaview" "$out/bin" \
+      --replace-fail "/usr/share/pixmaps/alfaview.png" alfaview
 
     makeWrapper $out/opt/alfaview/alfaview $out/bin/alfaview \
-      --prefix LD_LIBRARY_PATH : ${libPath}
+      --prefix LD_LIBRARY_PATH : ${finalAttrs.libPath}
 
     runHook postInstall
   '';
@@ -102,4 +102,4 @@ stdenv.mkDerivation rec {
     mainProgram = "alfaview";
     platforms = [ "x86_64-linux" ];
   };
-}
+})
