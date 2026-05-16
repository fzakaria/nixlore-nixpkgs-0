From: "quantenzitrone" <general@dev.quantenzitrone.eu>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] gprojector: 3.1.0 -> 3.4.7, add updateScript, add mainProgram
Date: Sat, 16 May 2026 13:24:39 +0000
Message-ID: <520914.patch.a141c7f6e4dd@nixpkgs.nixlore.dev>
In-Reply-To: <520914@nixpkgs.nixlore.dev>
References: <520914@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/520914/commits/a141c7f6e4dd83c56a5ac6c15662cf6635454b07
X-GitHub-Login: quantenzitrone
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/by-name/gp/gprojector/package.nix | 29 ++++++++++++++++++--------
 1 file changed, 20 insertions(+), 9 deletions(-)

diff --git a/pkgs/by-name/gp/gprojector/package.nix b/pkgs/by-name/gp/gprojector/package.nix
index 2e22f61cf22a..c46a3cf40f28 100644
--- a/pkgs/by-name/gp/gprojector/package.nix
+++ b/pkgs/by-name/gp/gprojector/package.nix
@@ -1,21 +1,22 @@
 {
   stdenvNoCC,
   lib,
-  fetchzip,
+  fetchurl,
   jre,
   makeDesktopItem,
   copyDesktopItems,
   makeWrapper,
+  writeScript,
   extraJavaArgs ? "-Xms512M -Xmx2000M",
 }:
 
-stdenvNoCC.mkDerivation rec {
+stdenvNoCC.mkDerivation (finalAttrs: {
   pname = "gprojector";
-  version = "3.1.0";
+  version = "3.4.7";
 
-  src = fetchzip {
-    url = "https://www.giss.nasa.gov/tools/gprojector/download/G.ProjectorJ-${version}.tgz";
-    sha256 = "sha256-cMmjyitetXxQzfSBh5ry5tIsLWOnBaaYOD1eQg1IX+w=";
+  src = fetchurl {
+    url = "https://www.giss.nasa.gov/tools/gprojector/download/G.ProjectorJ-${finalAttrs.version}.tgz";
+    hash = "sha256-DOpRS1oJTWmakkZhR50QDb2BI5MJKQMdVLOTVeQzv7Q=";
   };
 
   desktopItems = [
@@ -23,7 +24,7 @@ stdenvNoCC.mkDerivation rec {
       name = "gprojector";
       exec = "gprojector";
       desktopName = "G.Projector";
-      comment = meta.description;
+      comment = finalAttrs.meta.description;
       categories = [ "Science" ];
       startupWMClass = "gov-nasa-giss-projector-GProjector";
     })
@@ -42,17 +43,27 @@ stdenvNoCC.mkDerivation rec {
   installPhase = ''
     runHook preInstall
     mkdir -p $out/share
-    cp -r $src/jars $out/share/java
+    cp -r ./jars $out/share/java
     makeWrapper ${jre}/bin/java $out/bin/gprojector --add-flags "-jar $out/share/java/G.Projector.jar" --add-flags "${extraJavaArgs}"
     runHook postInstall
   '';
 
+  passthru.updateScript = writeScript "update-${finalAttrs.pname}" ''
+    #!/usr/bin/env nix-shell
+    #!nix-shell -i bash -p common-updater-scripts
+    version="$(list-directory-versions --pname 'G.ProjectorJ' \
+      --url https://www.giss.nasa.gov/tools/gprojector/download/ \
+      | sort -V | tail -n1)"
+    update-source-version ${finalAttrs.pname} "$version"
+  '';
+
   meta = {
     description = "G.Projector transforms an input map image into any of about 200 global and regional map projections";
     homepage = "https://www.giss.nasa.gov/tools/gprojector/";
     sourceProvenance = with lib.sourceTypes; [ binaryBytecode ];
+    mainProgram = "gprojector";
     maintainers = with lib.maintainers; [ pentane ];
     license = lib.licenses.unfree;
     inherit (jre.meta) platforms;
   };
-}
+})
