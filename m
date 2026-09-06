From: "preprocessor" <5649544+preprocessor@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] maple-font: use installFonts
Date: Sun, 06 Sep 2026 18:20:08 +0000
Message-ID: <560629.patch.ca1fd1045fad@nixpkgs.nixlore.dev>
In-Reply-To: <560629@nixpkgs.nixlore.dev>
References: <560629@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/560629/commits/ca1fd1045fad8dcd5aa77387d10dd4d0e64c2840
X-GitHub-Login: preprocessor
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/data/fonts/maple-font/default.nix | 19 +++++++++++++------
 1 file changed, 13 insertions(+), 6 deletions(-)

diff --git a/pkgs/data/fonts/maple-font/default.nix b/pkgs/data/fonts/maple-font/default.nix
index 03b9366974b8..9c63ca5dc915 100644
--- a/pkgs/data/fonts/maple-font/default.nix
+++ b/pkgs/data/fonts/maple-font/default.nix
@@ -3,6 +3,7 @@
   stdenv,
   unzip,
   fetchurl,
+  installFonts,
 }:
 
 let
@@ -14,6 +15,7 @@ let
       pname,
       hash,
       desc,
+      suffix,
     }:
     stdenv.mkDerivation rec {
       inherit pname;
@@ -26,12 +28,15 @@ let
       # Work around the "unpacker appears to have produced no directories"
       # case that happens when the archive doesn't have a subdirectory.
       sourceRoot = ".";
-      nativeBuildInputs = [ unzip ];
-      installPhase = ''
-        find . -name '*.ttf'    -exec install -Dt $out/share/fonts/truetype {} \;
-        find . -name '*.otf'    -exec install -Dt $out/share/fonts/opentype {} \;
-        find . -name '*.woff2'  -exec install -Dt $out/share/fonts/woff2 {} \;
-      '';
+      nativeBuildInputs = [
+        installFonts
+        unzip
+      ];
+
+      # installFonts checks if "$webfont" exists and copies any woff files there,
+      # this is typically done with a second "webfont" output, resulting in a second derivation
+      # we set this to `placeholder "out"` to keep webfonts in the same derivation instead
+      webfont = lib.optionalString (suffix == "Woff2") (placeholder "out");
 
       meta = {
         homepage = "https://github.com/subframe7536/Maple-font";
@@ -129,6 +134,7 @@ let
             inherit pname;
             desc = "${ligVariant.desc} ${typeVariant.desc}";
             hash = hashes.${pname};
+            inherit (typeVariant) suffix;
           };
         }
       ) typeVariants
@@ -142,6 +148,7 @@ let
         inherit pname;
         inherit (value) desc;
         hash = hashes.${pname};
+        inherit (value) suffix;
       }
     ) typeVariants;
 in
