From: "eveeifyeve" <88671402+Eveeifyeve@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] openmoji-color,openmoji-black: use installFonts hook
Date: Fri, 15 May 2026 12:30:09 +0000
Message-ID: <520425.patch.8a8bd912c562@nixpkgs.nixlore.dev>
In-Reply-To: <520425@nixpkgs.nixlore.dev>
References: <520425@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/520425/commits/8a8bd912c5620d4ac765c7b33db6383ff0054a42
X-GitHub-Login: eveeifyeve
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Assisted-by: glm-5.3-flash
---
 pkgs/data/fonts/openmoji/default.nix | 43 +++++++++++++++++++---------
 1 file changed, 29 insertions(+), 14 deletions(-)

diff --git a/pkgs/data/fonts/openmoji/default.nix b/pkgs/data/fonts/openmoji/default.nix
index 7ae29579bdb8..0af50e509a6c 100644
--- a/pkgs/data/fonts/openmoji/default.nix
+++ b/pkgs/data/fonts/openmoji/default.nix
@@ -6,6 +6,7 @@
   python3Packages,
   woff2,
   xmlstarlet,
+  installFonts,
   # available color formats: ["cbdt" "glyf_colr_0" "glyf_colr_1" "sbix" "picosvgz" "untouchedsvgz"]
   # available black formats: ["glyf"]
   fontFormats ? [
@@ -51,16 +52,28 @@ stdenvNoCC.mkDerivation rec {
     hash = "sha256-mE34l94C/jc7Fd4v7opMeneFZAou5w9KhjLSVxw0s/0=";
   };
 
+  outputs = [
+    "out"
+    "webfont"
+  ];
+
   patches = [
     # fix paths and variables for nix build and skip generating font demos
     ./build.patch
   ];
 
+  # nanoemoji depends on the python/ninja stub, whose setup hook would
+  # otherwise replace installPhase with "ninja install"; this package has
+  # no build.ninja at the source root, and its install is done entirely
+  # by the installFonts preInstall hook.
+  dontUseNinjaInstall = true;
+
   nativeBuildInputs = [
     nanoemoji
     python3Packages.fonttools
     woff2
     xmlstarlet
+    installFonts
   ];
 
   methods_black = builtins.filter (m: builtins.elem m fontFormats) methods.black;
@@ -72,27 +85,29 @@ stdenvNoCC.mkDerivation rec {
     ++ lib.optional (builtins.elem "glyf_colr_1" fontFormats) "1"
   );
 
-  postPatch = lib.optionalString (buildMaximumColorFonts == "bitmap") ''
-    substituteInPlace helpers/generate-fonts-runner.sh \
-      --replace 'maximum_color' 'maximum_color --bitmaps'
-  '';
+  postPatch =
+    lib.optionalString (buildMaximumColorFonts == "bitmap") ''
+      substituteInPlace helpers/generate-fonts-runner.sh \
+        --replace 'maximum_color' 'maximum_color --bitmaps'
+    ''
+    # remove the pre-built fonts shipped in the repo; this expression
+    # rebuilds them from source, and stale copies of the same file names
+    # would break the installFonts hook ("will not overwrite just-created")
+    + ''
+      rm -rf font
+    '';
 
   buildPhase = ''
     runHook preBuild
 
     bash helpers/generate-fonts-runner.sh "$(pwd)/build" "${version}"
 
-    runHook postBuild
-  '';
-
-  installPhase = ''
-    runHook preInstall
+    # drop nanoemoji's raw intermediate fonts in build/{black,color}:
+    # the installable, TTX-processed copies live in build/fonts, and the
+    # intermediate ones would collide with them in the installFonts hook
+    rm -rf build/black build/color
 
-    mkdir -p $out/share/fonts/truetype $out/share/fonts/woff2
-    cp build/fonts/*/*.ttf $out/share/fonts/truetype/
-    cp build/fonts/*/*.woff2 $out/share/fonts/woff2/
-
-    runHook postInstall
+    runHook postBuild
   '';
 
   meta = {
