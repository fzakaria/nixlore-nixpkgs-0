From: "Sandesh" <sandeshraj0410@gmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 2/3] raleway: use installFonts hook
Date: Mon, 11 May 2026 19:08:16 +0000
Message-ID: <519116.patch.40992269a9ee@nixpkgs.nixlore.dev>
In-Reply-To: <519116@nixpkgs.nixlore.dev>
References: <519116@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/519116/commits/40992269a9ee3e4560364db4dcad5770366d093e
X-GitHub-Login: Sandesh282
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/by-name/ra/raleway/package.nix | 13 ++++++-------
 1 file changed, 6 insertions(+), 7 deletions(-)

diff --git a/pkgs/by-name/ra/raleway/package.nix b/pkgs/by-name/ra/raleway/package.nix
index f1b0c6dd3d43..89b372783ba5 100644
--- a/pkgs/by-name/ra/raleway/package.nix
+++ b/pkgs/by-name/ra/raleway/package.nix
@@ -2,6 +2,7 @@
   lib,
   fetchzip,
   stdenvNoCC,
+  installFonts,
 }:
 
 stdenvNoCC.mkDerivation (finalAttrs: {
@@ -13,14 +14,12 @@ stdenvNoCC.mkDerivation (finalAttrs: {
     hash = "sha256-itNHIMoRjiaqYAJoDNetkCquv47VAfel8MAzwsd//Ww=";
   };
 
-  installPhase = ''
-    runHook preInstall
+  outputs = [
+    "out"
+    "webfont"
+  ];
 
-    install -D -m444 -t $out/share/fonts/truetype $src/static/TTF/*.ttf
-    install -D -m444 -t $out/share/fonts/opentype $src/static/OTF/*.otf
-
-    runHook postInstall
-  '';
+  nativeBuildInputs = [ installFonts ];
 
   meta = {
     description = "Raleway is an elegant sans-serif typeface family";
