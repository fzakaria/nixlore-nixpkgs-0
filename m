From: "Guy Chronister" <guychronister@outlook.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 2/3] squirrel-sql: use finalAttrs and hash
Date: Sat, 21 Nov 2026 16:00:10 +0000
Message-ID: <591370.patch.4ef7b0700566@nixpkgs.nixlore.dev>
In-Reply-To: <591370@nixpkgs.nixlore.dev>
References: <591370@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/591370/commits/4ef7b070056601333a7356c8842ede6ed96daaa0
X-GitHub-Login: guylamar2006
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 .../tools/database/squirrel-sql/default.nix      | 16 ++++++++--------
 1 file changed, 8 insertions(+), 8 deletions(-)

diff --git a/pkgs/development/tools/database/squirrel-sql/default.nix b/pkgs/development/tools/database/squirrel-sql/default.nix
index 43918558012c..4e953a73a295 100644
--- a/pkgs/development/tools/database/squirrel-sql/default.nix
+++ b/pkgs/development/tools/database/squirrel-sql/default.nix
@@ -20,13 +20,13 @@
   ],
 }:
 
-stdenv.mkDerivation rec {
+stdenv.mkDerivation (finalAttrs: {
   pname = "squirrel-sql";
   version = "5.1.0";
 
   src = fetchurl {
-    url = "mirror://sourceforge/project/squirrel-sql/1-stable/${version}-plainzip/squirrelsql-${version}-standard.zip";
-    sha256 = "sha256-aYwA2TRXI74s1BXfhlatBqPzC1xCfEqTe/yK8DCMo4E=";
+    url = "mirror://sourceforge/project/squirrel-sql/1-stable/${finalAttrs.version}-plainzip/squirrelsql-${finalAttrs.version}-standard.zip";
+    hash = "sha256-aYwA2TRXI74s1BXfhlatBqPzC1xCfEqTe/yK8DCMo4E=";
   };
 
   nativeBuildInputs = [
@@ -37,13 +37,13 @@ stdenv.mkDerivation rec {
 
   unpackPhase = ''
     runHook preUnpack
-    unzip ${src}
+    unzip ${finalAttrs.src}
     runHook postUnpack
   '';
 
   buildPhase = ''
     runHook preBuild
-    cd squirrelsql-${version}-standard
+    cd squirrelsql-${finalAttrs.version}-standard
     chmod +x squirrel-sql.sh
     runHook postBuild
   '';
@@ -71,7 +71,7 @@ stdenv.mkDerivation rec {
     mkdir -p $out/share/icons/hicolor/32x32/apps
     ln -s $out/share/squirrel-sql/icons/acorn.png \
       $out/share/icons/hicolor/32x32/apps/squirrel-sql.png
-    ln -s ${desktopItem}/share/applications $out/share
+    ln -s ${finalAttrs.desktopItem}/share/applications $out/share
 
     runHook postInstall
   '';
@@ -79,7 +79,7 @@ stdenv.mkDerivation rec {
   desktopItem = makeDesktopItem {
     name = "squirrel-sql";
     exec = "squirrel-sql";
-    comment = meta.description;
+    comment = finalAttrs.meta.description;
     desktopName = "SQuirreL SQL";
     genericName = "SQL Client";
     categories = [ "Development" ];
@@ -94,4 +94,4 @@ stdenv.mkDerivation rec {
     license = lib.licenses.lgpl21Plus;
     platforms = lib.platforms.linux;
   };
-}
+})
