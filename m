From: "SystematicError" <systematicerror@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] scientifica: use installFonts
Date: Thu, 02 Apr 2026 13:53:13 +0000
Message-ID: <506022.patch.60cfc689ad69@nixpkgs.nixlore.dev>
In-Reply-To: <506022@nixpkgs.nixlore.dev>
References: <506022@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/506022/commits/60cfc689ad69a863e9e51dab1d72348ea6ff3fe9
X-GitHub-Login: SystematicError
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/by-name/sc/scientifica/package.nix | 13 ++-----------
 1 file changed, 2 insertions(+), 11 deletions(-)

diff --git a/pkgs/by-name/sc/scientifica/package.nix b/pkgs/by-name/sc/scientifica/package.nix
index 4bdc4a029c57..0ca632ba97c9 100644
--- a/pkgs/by-name/sc/scientifica/package.nix
+++ b/pkgs/by-name/sc/scientifica/package.nix
@@ -2,6 +2,7 @@
   lib,
   stdenvNoCC,
   fetchurl,
+  installFonts,
 }:
 
 stdenvNoCC.mkDerivation rec {
@@ -13,17 +14,7 @@ stdenvNoCC.mkDerivation rec {
     hash = "sha256-8IV4aaDoRsbxddy4U90fEZ6henUhjmO38HNtWo4ein8=";
   };
 
-  installPhase = ''
-    runHook preInstall
-
-    mkdir -p $out/share/fonts/truetype
-    mkdir -p $out/share/fonts/misc
-    install ttf/*.ttf $out/share/fonts/truetype
-    install otb/*.otb $out/share/fonts/misc
-    install bdf/*.bdf $out/share/fonts/misc
-
-    runHook postInstall
-  '';
+  nativeBuildInputs = [ installFonts ];
 
   meta = {
     description = "Tall and condensed bitmap font for geeks";
