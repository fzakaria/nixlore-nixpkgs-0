From: "dfjay" <mail@dfjay.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 3/6] eclipse-mat: move icons to spec-compliant location
Date: Sun, 02 Aug 2026 09:22:53 +0000
Message-ID: <548368.patch.e81347cc59fb@nixpkgs.nixlore.dev>
In-Reply-To: <548368@nixpkgs.nixlore.dev>
References: <548368@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/548368/commits/e81347cc59fb9ee70cd40be17ccb0b4bc9a20091
X-GitHub-Login: dfjay
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Extract MAT's own icon from its plugin jar and install it into
share/icons/hicolor/<size>x<size>/apps, instead of dumping the generic
Eclipse launcher icons into share/pixmaps.

Supersedes https://github.com/NixOS/nixpkgs/pull/492745.

Assisted-by: Claude Code (claude-opus-5)
---
 pkgs/by-name/ec/eclipse-mat/package.nix | 10 ++++++----
 1 file changed, 6 insertions(+), 4 deletions(-)

diff --git a/pkgs/by-name/ec/eclipse-mat/package.nix b/pkgs/by-name/ec/eclipse-mat/package.nix
index 534c0798f80c..53f6ad5a4954 100644
--- a/pkgs/by-name/ec/eclipse-mat/package.nix
+++ b/pkgs/by-name/ec/eclipse-mat/package.nix
@@ -53,7 +53,7 @@ stdenvNoCC.mkDerivation (
       (makeDesktopItem {
         name = "eclipse-mat";
         exec = "eclipse-mat";
-        icon = "eclipse";
+        icon = "eclipse-mat";
         comment = "Eclipse Memory Analyzer";
         desktopName = "Eclipse MAT";
         genericName = "Java Memory Analyzer";
@@ -88,9 +88,11 @@ stdenvNoCC.mkDerivation (
         --prefix XDG_DATA_DIRS : "$GSETTINGS_SCHEMAS_PATH" \
         --add-flags "-configuration \$HOME/.eclipse-mat/${finalAttrs.version}/configuration"
 
-      mkdir -p $out/share/pixmaps
-      find $out/mat/plugins -name 'eclipse*.png' -type f -exec cp {} $out/share/pixmaps \;
-      mv $out/share/pixmaps/eclipse64.png $out/share/pixmaps/eclipse.png
+      unzip -j -q mat/plugins/org.eclipse.mat.ui.rcp_*.jar "icons/memory_analyzer_*.png" -d icons
+      for size in 32 48 64 128 256; do
+        install -Dm444 icons/memory_analyzer_$size.png \
+          $out/share/icons/hicolor/''${size}x''${size}/apps/eclipse-mat.png
+      done
 
       runHook postInstall
     '';
