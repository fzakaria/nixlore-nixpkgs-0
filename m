From: "bitbloxhub" <45184892+bitbloxhub@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] capacities: use finalAttrs
Date: Wed, 28 Oct 2026 19:11:20 +0000
Message-ID: <580197.patch.ac0e2828fabc@nixpkgs.nixlore.dev>
In-Reply-To: <580197@nixpkgs.nixlore.dev>
References: <580197@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/580197/commits/ac0e2828fabc15f7e3967bfd5ad49ef651d667c9
X-GitHub-Login: bitbloxhub
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Part of https://github.com/NixOS/nixpkgs/issues/578068

Assisted-by: omp:openai-codex/gpt-6-luna
---
 pkgs/by-name/ca/capacities/package.nix | 33 ++++++++------------------
 1 file changed, 10 insertions(+), 23 deletions(-)

diff --git a/pkgs/by-name/ca/capacities/package.nix b/pkgs/by-name/ca/capacities/package.nix
index 945d23acc265..e60b07b79b33 100644
--- a/pkgs/by-name/ca/capacities/package.nix
+++ b/pkgs/by-name/ca/capacities/package.nix
@@ -7,49 +7,36 @@
 }:
 let
   inherit (lib.importJSON ./version.json) version url sha256;
-
+in
+appimageTools.wrapType2 (finalAttrs: {
   pname = "capacities";
+  inherit version;
 
   src = fetchurl { inherit url sha256; };
 
-  appimageContents = appimageTools.extract {
-    inherit
-      pname
-      src
-      version
-      ;
-  };
-in
-appimageTools.wrapType2 {
-  inherit
-    pname
-    src
-    version
-    ;
-
   extraInstallCommands = ''
     source "${makeWrapper}/nix-support/setup-hook"
     wrapProgram $out/bin/capacities \
       --add-flags "--ozone-platform-hint=auto"
 
     # Check for required desktop file
-    if [ ! -f ${appimageContents}/io.capacities.app.desktop ]; then
-      echo "Error: Missing .desktop file in ${appimageContents}"
+    if [ ! -f ${finalAttrs.contents}/io.capacities.app.desktop ]; then
+      echo "Error: Missing .desktop file in ${finalAttrs.contents}"
       exit 1
     else
       # Install and modify the desktop file
-      install -m 444 -D ${appimageContents}/io.capacities.app.desktop $out/share/applications/io.capacities.app.desktop
+      install -m 444 -D ${finalAttrs.contents}/io.capacities.app.desktop $out/share/applications/io.capacities.app.desktop
       substituteInPlace $out/share/applications/io.capacities.app.desktop \
         --replace-fail "Exec=AppRun" "Exec=capacities"
     fi
 
     # Check for required icon file
-    if [ ! -f ${appimageContents}/capacities.svg ]; then
-      echo "Error: Missing icon file in ${appimageContents}"
+    if [ ! -f ${finalAttrs.contents}/capacities.svg ]; then
+      echo "Error: Missing icon file in ${finalAttrs.contents}"
       exit 1
     else
       # Resize and install the icon
-      ${lib.getExe imagemagick} ${appimageContents}/capacities.svg -resize 512x512 capacities_512.png
+      ${lib.getExe imagemagick} ${finalAttrs.contents}/capacities.svg -resize 512x512 capacities_512.png
       install -m 444 -D capacities_512.png $out/share/icons/hicolor/512x512/apps/capacities.png
     fi
   '';
@@ -65,4 +52,4 @@ appimageTools.wrapType2 {
     mainProgram = "capacities";
     maintainers = [ lib.maintainers.keysmashes ];
   };
-}
+})
