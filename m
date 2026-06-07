From: "pancaek" <20342389+pancaek@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 7/7] comfortaa: use installFonts, split outputs
Date: Sun, 07 Jun 2026 18:49:48 +0000
Message-ID: <529223.patch.6d2395158915@nixpkgs.nixlore.dev>
In-Reply-To: <529223@nixpkgs.nixlore.dev>
References: <529223@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/529223/commits/6d23951589151e6d925d91469a9a708de493cce5
X-GitHub-Login: pancaek
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/by-name/co/comfortaa/package.nix | 30 ++++++++++++++++-----------
 1 file changed, 18 insertions(+), 12 deletions(-)

diff --git a/pkgs/by-name/co/comfortaa/package.nix b/pkgs/by-name/co/comfortaa/package.nix
index 8fe38851cac7..1c6effa10777 100644
--- a/pkgs/by-name/co/comfortaa/package.nix
+++ b/pkgs/by-name/co/comfortaa/package.nix
@@ -2,32 +2,38 @@
   lib,
   stdenvNoCC,
   fetchFromGitHub,
+  installFonts,
 }:
 
-stdenvNoCC.mkDerivation {
+stdenvNoCC.mkDerivation (finalAttrs: {
   pname = "comfortaa";
   version = "unstable-2021-07-29";
 
+  outputs = [
+    "out"
+    "webfont"
+    "doc"
+  ];
+
   src = fetchFromGitHub {
     owner = "googlefonts";
     repo = "comfortaa";
     rev = "2a87ac6f6ea3495150bfa00d0c0fb53dd0a2f11b";
-    postFetch = ''
-      # Remove the OTF fonts as they are not needed and cause a hash mismatch
-      rm -rf $out/fonts/{OTF,otf}
-    '';
-    hash = "sha256-4ZBRaQyYlnt9l4NgBHezuCnR3rKTJ37L41RTbGAhd0M=";
+    hash = "sha256-O5+omTQIsc7lfNLonYC2qeRbLxrWYES0u9dGACNj54A=";
   };
 
   dontBuild = true;
+  nativeBuildInputs = [ installFonts ];
+
+  preInstall = ''
+    rm -r old/
+  '';
+  postInstall = ''
+    install -D FONTLOG.txt README.md -t $doc/share/doc/${finalAttrs.pname}-${finalAttrs.version}
+  '';
 
   installPhase = ''
     runHook preInstall
-
-    mkdir -p $out/share/fonts/truetype $out/share/doc/comfortaa
-    cp fonts/TTF/*.ttf $out/share/fonts/truetype
-    cp FONTLOG.txt README.md $out/share/doc/comfortaa
-
     runHook postInstall
   '';
 
@@ -38,4 +44,4 @@ stdenvNoCC.mkDerivation {
     platforms = lib.platforms.all;
     maintainers = [ lib.maintainers.rycee ];
   };
-}
+})
