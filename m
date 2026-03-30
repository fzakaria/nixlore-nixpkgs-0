From: "SystematicError" <systematicerror@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] stix-{otf,two}: use installFonts
Date: Mon, 30 Mar 2026 11:33:37 +0000
Message-ID: <504970.patch.ba75e2d39eb6@nixpkgs.nixlore.dev>
In-Reply-To: <504970@nixpkgs.nixlore.dev>
References: <504970@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/504970/commits/ba75e2d39eb6d4ff4abad3354fe1b7c0e2893d14
X-GitHub-Login: SystematicError
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/by-name/st/stix-otf/package.nix |  9 ++-------
 pkgs/by-name/st/stix-two/package.nix | 10 ++--------
 2 files changed, 4 insertions(+), 15 deletions(-)

diff --git a/pkgs/by-name/st/stix-otf/package.nix b/pkgs/by-name/st/stix-otf/package.nix
index 26e308768f06..672a0c4e673b 100644
--- a/pkgs/by-name/st/stix-otf/package.nix
+++ b/pkgs/by-name/st/stix-otf/package.nix
@@ -2,6 +2,7 @@
   lib,
   stdenvNoCC,
   fetchzip,
+  installFonts,
 }:
 
 stdenvNoCC.mkDerivation rec {
@@ -14,13 +15,7 @@ stdenvNoCC.mkDerivation rec {
     hash = "sha256-M3STue+RPHi8JgZZupV0dVLZYKBiFutbBOlanuKkD08=";
   };
 
-  installPhase = ''
-    runHook preInstall
-
-    install -Dm644 Fonts/STIX-Word/*.otf -t $out/share/fonts/opentype
-
-    runHook postInstall
-  '';
+  nativeBuildInputs = [ installFonts ];
 
   meta = {
     homepage = "http://www.stixfonts.org/";
diff --git a/pkgs/by-name/st/stix-two/package.nix b/pkgs/by-name/st/stix-two/package.nix
index 791edc6df848..b21a7b98ceff 100644
--- a/pkgs/by-name/st/stix-two/package.nix
+++ b/pkgs/by-name/st/stix-two/package.nix
@@ -2,6 +2,7 @@
   lib,
   stdenvNoCC,
   fetchzip,
+  installFonts,
 }:
 
 stdenvNoCC.mkDerivation rec {
@@ -16,14 +17,7 @@ stdenvNoCC.mkDerivation rec {
     hash = "sha256-hfQmrw7HjlhQSA0rVTs84i3j3iMVR0k7tCRBcB6hEpU=";
   };
 
-  installPhase = ''
-    runHook preInstall
-
-    install -Dm644 */*.otf -t $out/share/fonts/opentype
-    install -Dm644 */*.ttf -t $out/share/fonts/truetype
-
-    runHook postInstall
-  '';
+  nativeBuildInputs = [ installFonts ];
 
   meta = {
     homepage = "https://www.stixfonts.org/";
