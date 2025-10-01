From: "Anna Aurora" <anna@annaaurora.eu>
To: nixpkgs@nixlore.dev
Subject: [PATCH 2/3] structorizer: using freedesktop files from src
Date: Wed, 01 Oct 2025 11:38:11 +0000
Message-ID: <447711.patch.28dddeb8783d@nixpkgs.nixlore.dev>
In-Reply-To: <447711@nixpkgs.nixlore.dev>
References: <447711@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/447711/commits/28dddeb8783d7399a147aa63cea214bb41c3feae
X-GitHub-Login: auroraanna
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/by-name/st/structorizer/package.nix | 40 ++----------------------
 1 file changed, 3 insertions(+), 37 deletions(-)

diff --git a/pkgs/by-name/st/structorizer/package.nix b/pkgs/by-name/st/structorizer/package.nix
index fc86386c4677..f0892b8c5214 100644
--- a/pkgs/by-name/st/structorizer/package.nix
+++ b/pkgs/by-name/st/structorizer/package.nix
@@ -14,31 +14,6 @@ stdenv.mkDerivation rec {
   pname = "structorizer";
   version = "3.32-32";
 
-  desktopItems = [
-    (makeDesktopItem {
-      type = "Application";
-      name = "Structorizer";
-      desktopName = "Structorizer";
-      genericName = "Diagram creator";
-      comment = meta.description;
-      icon = pname;
-      exec = pname;
-      terminal = false;
-      mimeTypes = [ "application/nsd" ];
-      categories = [
-        "Development"
-        "Graphics"
-        "VectorGraphics"
-        "RasterGraphics"
-        "ComputerScience"
-      ];
-      keywords = [
-        "nsd"
-        "diagrams"
-      ];
-    })
-  ];
-
   src = fetchFromGitHub {
     owner = "fesch";
     repo = "Structorizer.Desktop";
@@ -57,7 +32,6 @@ stdenv.mkDerivation rec {
     jdk11
     makeWrapper
     wrapGAppsHook3
-    copyDesktopItems
   ];
 
   buildInputs = [ jdk11 ];
@@ -82,7 +56,7 @@ stdenv.mkDerivation rec {
   installPhase = ''
     runHook preInstall
 
-    install -d $out/bin $out/share/mime/packages
+    install -d $out/bin $out/share/mime/packages $out/share/applications
 
     install -D ${pname}.jar -t $out/share/java/
       makeWrapper ${jdk11}/bin/java $out/bin/${pname} \
@@ -90,16 +64,8 @@ stdenv.mkDerivation rec {
       --prefix _JAVA_OPTIONS " " "-Dawt.useSystemAAFontSettings=gasp" \
       ''${gappsWrapperArgs[@]}
 
-    cat << EOF > $out/share/mime/packages/structorizer.xml
-    <?xml version="1.0" encoding="UTF-8"?>
-    <mime-info xmlns="http://www.freedesktop.org/standards/shared-mime-info">
-      <mime-type type="application/nsd">
-             <comment xml:lang="en">Nassi-Shneiderman diagram</comment>
-             <comment xml:lang="de">Nassi-Shneiderman-Diagramm</comment>
-             <glob pattern="*.nsd"/>
-      </mime-type>
-    </mime-info>
-    EOF
+    cp freedesktop/mime/packages/structorizer.xml $out/share/mime/packages/
+    cp freedesktop/applications/structorizer.desktop $out/share/applications/
 
     cd src/lu/fisch/${pname}/gui
     install -vD icons/000_${pname}.png $out/share/icons/hicolor/16x16/apps/${pname}.png
