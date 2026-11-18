From: "Guy Chronister" <guychronister@outlook.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] clockify: use finalAttrs, hardcode ${pname}
Date: Wed, 18 Nov 2026 22:19:00 +0000
Message-ID: <590105.patch.1c467ad13487@nixpkgs.nixlore.dev>
In-Reply-To: <590105@nixpkgs.nixlore.dev>
References: <590105@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/590105/commits/1c467ad134870956d217f8f91641a4ab2768c8ab
X-GitHub-Login: guylamar2006
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/by-name/cl/clockify/package.nix | 20 ++++++++------------
 1 file changed, 8 insertions(+), 12 deletions(-)

diff --git a/pkgs/by-name/cl/clockify/package.nix b/pkgs/by-name/cl/clockify/package.nix
index 0c20d0f69d0e..fb7a0e2d090e 100644
--- a/pkgs/by-name/cl/clockify/package.nix
+++ b/pkgs/by-name/cl/clockify/package.nix
@@ -4,7 +4,7 @@
   fetchurl,
 }:
 
-appimageTools.wrapType2 rec {
+appimageTools.wrapType2 (finalAttrs: {
   pname = "clockify";
   version = "2.3.2.2633";
 
@@ -13,17 +13,13 @@ appimageTools.wrapType2 rec {
     hash = "sha256-cQP1QkF2uWGsCjYjVdxPFLL8atAjT6rPQbPqeNX0QqQ=";
   };
 
-  extraInstallCommands =
-    let
-      appimageContents = appimageTools.extract { inherit pname version src; };
-    in
-    ''
-      install -Dm 444 ${appimageContents}/clockify.desktop -t $out/share/applications
-      install -Dm 444 ${appimageContents}/clockify.png -t $out/share/icons
+  extraInstallCommands = ''
+    install -Dm 444 ${finalAttrs.contents}/clockify.desktop -t $out/share/applications
+    install -Dm 444 ${finalAttrs.contents}/clockify.png -t $out/share/icons
 
-      substituteInPlace $out/share/applications/clockify.desktop \
-        --replace-fail 'Exec=AppRun' 'Exec=${pname}'
-    '';
+    substituteInPlace $out/share/applications/clockify.desktop \
+      --replace-fail 'Exec=AppRun' 'Exec=clockify'
+  '';
 
   meta = {
     description = "Free time tracker and timesheet app that lets you track work hours across projects";
@@ -33,4 +29,4 @@ appimageTools.wrapType2 rec {
     mainProgram = "clockify";
     platforms = [ "x86_64-linux" ];
   };
-}
+})
