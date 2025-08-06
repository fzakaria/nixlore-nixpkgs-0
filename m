From: "Astra Tsai" <astra@ucsc.edu>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] vista-fonts: Remove the embedded bitmaps from Calibri and Cambria because they have very low resolutions
Date: Wed, 06 Aug 2025 03:00:59 +0000
Message-ID: <431335.patch.4ba01f711e87@nixpkgs.nixlore.dev>
In-Reply-To: <431335@nixpkgs.nixlore.dev>
References: <431335@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/431335/commits/4ba01f711e87f34de5c694f26df29c0f95a5901e
X-GitHub-Login: astra90x
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/by-name/vi/vista-fonts/package.nix | 31 +++++++++++++++++++++----
 1 file changed, 27 insertions(+), 4 deletions(-)

diff --git a/pkgs/by-name/vi/vista-fonts/package.nix b/pkgs/by-name/vi/vista-fonts/package.nix
index 44d2551ce72b..0c6ad96ea908 100644
--- a/pkgs/by-name/vi/vista-fonts/package.nix
+++ b/pkgs/by-name/vi/vista-fonts/package.nix
@@ -3,6 +3,7 @@
   stdenvNoCC,
   fetchurl,
   cabextract,
+  fontforge,
 }:
 
 stdenvNoCC.mkDerivation {
@@ -14,7 +15,10 @@ stdenvNoCC.mkDerivation {
     hash = "sha256-xOdTVI0wkv/X3ThJEF4KJtm1oa/kbm5mf+fGiHiTcB8=";
   };
 
-  nativeBuildInputs = [ cabextract ];
+  nativeBuildInputs = [
+    cabextract
+    fontforge
+  ];
 
   unpackPhase = ''
     runHook preUnpack
@@ -30,10 +34,29 @@ stdenvNoCC.mkDerivation {
     runHook preInstall
 
     mkdir -p $out/share/fonts/truetype
-    cp *.ttf *.ttc $out/share/fonts/truetype
 
-    # Set up no-op font configs to override any aliases set up by
-    # other packages.
+    # Remove the embedded bitmaps from Calibri and Cambria because they have very low resolutions.
+    fontforge -c "
+    import fontforge
+    import sys
+
+    def removeBitmaps(font):
+      for table in ('EBDT', 'EBLC', 'EBSC'):
+        font.setTableData(table, None)
+
+    for path in sys.argv[1:]:
+      fonts = [fontforge.open(f'{path}({font})') for font in fontforge.fontsInFile(path)]
+      for font in fonts:
+        removeBitmaps(font)
+      if len(fonts) > 1:
+        fonts[0].generateTtc(f'$out/share/fonts/truetype/{path}', fonts[1:], layer=fonts[0].activeLayer)
+      else:
+        fonts[0].generate(f'$out/share/fonts/truetype/{path}')
+    " calibri* cambria*
+
+    cp -n *.ttf *.ttc $out/share/fonts/truetype
+
+    # Set up no-op font configs to override any aliases set up by other packages.
     mkdir -p $out/etc/fonts/conf.d
     for name in Calibri Cambria Candara Consolas Constantia Corbel ; do
       substitute ${./no-op.conf} $out/etc/fonts/conf.d/30-''${name,,}.conf \
