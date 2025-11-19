From: "eljamm" <fedi.jamoussi@protonmail.ch>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] sylk: 3.0.1 -> 3.7.0; add ngi team
Date: Wed, 19 Nov 2025 09:28:32 +0000
Message-ID: <463137.patch.0bbc6a9eab2f@nixpkgs.nixlore.dev>
In-Reply-To: <463137@nixpkgs.nixlore.dev>
References: <463137@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/463137/commits/0bbc6a9eab2fc769c66adc575c8ca7af8abbe2c1
X-GitHub-Login: eljamm
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/by-name/sy/sylk/package.nix | 24 ++++++++++++++++++++----
 1 file changed, 20 insertions(+), 4 deletions(-)

diff --git a/pkgs/by-name/sy/sylk/package.nix b/pkgs/by-name/sy/sylk/package.nix
index e124556188fa..2ff7d56aefc2 100644
--- a/pkgs/by-name/sy/sylk/package.nix
+++ b/pkgs/by-name/sy/sylk/package.nix
@@ -2,17 +2,32 @@
   appimageTools,
   fetchurl,
   lib,
+  xorg,
 }:
 
 appimageTools.wrapType2 rec {
   pname = "sylk";
-  version = "3.0.1";
+  version = "3.7.0";
 
   src = fetchurl {
-    url = "http://download.ag-projects.com/Sylk/Sylk-${version}-x86_64.AppImage";
-    hash = "sha256-VgepO7LHFmNKq/H0RFcIkafgtiVGt8K/LdiCO5Dw2s4=";
+    url = "https://download.ag-projects.com/Sylk/Sylk-${version}-x86_64.AppImage";
+    hash = "sha256-3lWWc3aSn+aKM/gX4v2suVbj5sZPKl1r36eQP3a2pNg=";
   };
 
+  extraPkgs = pkgs: [
+    xorg.libxshmfence
+  ];
+
+  appimageContents = appimageTools.extractType2 { inherit pname version src; };
+
+  extraInstallCommands = ''
+    install -Dm444 ${appimageContents}/sylk-electron.desktop -t $out/share/applications/
+    install -Dm444 ${appimageContents}/sylk-electron.png -t $out/share/icons/hicolor/512x512/apps/
+
+    substituteInPlace $out/share/applications/sylk-electron.desktop \
+      --replace-fail 'Exec=AppRun --no-sandbox' 'Exec=${pname}'
+  '';
+
   profile = ''
     export LC_ALL=C.UTF-8
   '';
@@ -21,8 +36,9 @@ appimageTools.wrapType2 rec {
     description = "Desktop client for SylkServer, a multiparty conferencing tool";
     homepage = "https://sylkserver.com/";
     license = lib.licenses.agpl3Plus;
-    mainProgram = "Sylk";
+    mainProgram = "sylk";
     maintainers = with lib.maintainers; [ zimbatm ];
+    teams = with lib.teams; [ ngi ];
     platforms = [
       "i386-linux"
       "x86_64-linux"
