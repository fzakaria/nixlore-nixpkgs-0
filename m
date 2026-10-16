From: "felissedano" <contact@felissedano.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] jetuml: replace openJDK21 with zulu25 to match app java version
Date: Fri, 16 Oct 2026 23:26:40 +0000
Message-ID: <575034.patch.14fa43185743@nixpkgs.nixlore.dev>
In-Reply-To: <575034@nixpkgs.nixlore.dev>
References: <575034@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/575034/commits/14fa431857438a8e17f28b6732dda6c91d34ad70
X-GitHub-Login: felissedano
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/by-name/je/jetuml/package.nix | 9 +++++----
 1 file changed, 5 insertions(+), 4 deletions(-)

diff --git a/pkgs/by-name/je/jetuml/package.nix b/pkgs/by-name/je/jetuml/package.nix
index 3cb78f1f61a5..6cbb20014ab6 100644
--- a/pkgs/by-name/je/jetuml/package.nix
+++ b/pkgs/by-name/je/jetuml/package.nix
@@ -4,13 +4,13 @@
   makeDesktopItem,
   copyDesktopItems,
   fetchurl,
-  jdk,
+  zulu25,
   makeBinaryWrapper,
   imagemagick,
 }:
 
 let
-  jdkWithFX = jdk.override { enableJavaFX = true; };
+  jdkWithFX = zulu25.override { enableJavaFX = true; };
 in
 stdenvNoCC.mkDerivation (finalAttrs: {
   pname = "jetuml";
@@ -50,7 +50,7 @@ stdenvNoCC.mkDerivation (finalAttrs: {
   installPhase = ''
     runHook preInstall
 
-    ${jdkWithFX}/lib/openjdk/bin/jar xf $src jet.png
+    ${jdkWithFX}/bin/jar xf $src jet.png
     magick jet.png -resize 128x128 jet128.png
     magick jet.png -resize 48x48 jet48.png
     install -Dm444 jet48.png $out/share/icons/hicolor/48x48/apps/jet.png
@@ -58,7 +58,8 @@ stdenvNoCC.mkDerivation (finalAttrs: {
 
     install -Dm444 $src $out/share/java/JetUML-${finalAttrs.version}.jar
 
-    makeWrapper ${jdkWithFX}/lib/openjdk/bin/java $out/bin/jetuml \
+    makeWrapper ${jdkWithFX}/bin/java $out/bin/jetuml \
+      --add-flags "--enable-native-access=javafx.graphics,javafx.media,javafx.web" \
       --add-flags "-jar $out/share/java/JetUML-${finalAttrs.version}.jar"
 
     runHook postInstall
