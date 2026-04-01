From: "Kenichi Kamiya" <kachick1@gmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] plemoljp, plemoljp-{nf,hs}: use installFonts
Date: Wed, 01 Apr 2026 17:47:07 +0000
Message-ID: <505755.patch.c05149e55062@nixpkgs.nixlore.dev>
In-Reply-To: <505755@nixpkgs.nixlore.dev>
References: <505755@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/505755/commits/c05149e55062a816e117686efae804799c4f91c6
X-GitHub-Login: kachick
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

This change flattens subdirectories but keeps all files.
---
 pkgs/by-name/pl/plemoljp-hs/package.nix | 12 ++----------
 pkgs/by-name/pl/plemoljp-nf/package.nix | 10 ++--------
 pkgs/by-name/pl/plemoljp/package.nix    | 12 ++----------
 3 files changed, 6 insertions(+), 28 deletions(-)

diff --git a/pkgs/by-name/pl/plemoljp-hs/package.nix b/pkgs/by-name/pl/plemoljp-hs/package.nix
index d7be0af69b5b..974e7b7f7bd9 100644
--- a/pkgs/by-name/pl/plemoljp-hs/package.nix
+++ b/pkgs/by-name/pl/plemoljp-hs/package.nix
@@ -2,6 +2,7 @@
   stdenvNoCC,
   fetchzip,
   plemoljp,
+  installFonts,
 }:
 
 stdenvNoCC.mkDerivation (finalAttrs: {
@@ -16,16 +17,7 @@ stdenvNoCC.mkDerivation (finalAttrs: {
     hash = "sha256-V21T8ktNZE4nq3SH6aN9iIJHmGTkZuMsvT84yHbwSqI=";
   };
 
-  installPhase = ''
-    runHook preInstall
-
-    install -Dm444 PlemolJP_HS/*.ttf -t $out/share/fonts/truetype/plemoljp-hs
-    install -Dm444 PlemolJP35_HS/*.ttf -t $out/share/fonts/truetype/plemoljp-hs-35
-    install -Dm444 PlemolJPConsole_HS/*.ttf -t $out/share/fonts/truetype/plemoljp-hs-console
-    install -Dm444 PlemolJP35Console_HS/*.ttf -t $out/share/fonts/truetype/plemoljp-hs-35console
-
-    runHook postInstall
-  '';
+  nativeBuildInputs = [ installFonts ];
 
   meta = plemoljp.meta // {
     description = "Composite font of IBM Plex Mono, IBM Plex Sans JP and hidden full-width space";
diff --git a/pkgs/by-name/pl/plemoljp-nf/package.nix b/pkgs/by-name/pl/plemoljp-nf/package.nix
index c37d584f9292..904389d3bdba 100644
--- a/pkgs/by-name/pl/plemoljp-nf/package.nix
+++ b/pkgs/by-name/pl/plemoljp-nf/package.nix
@@ -2,6 +2,7 @@
   stdenvNoCC,
   fetchzip,
   plemoljp,
+  installFonts,
 }:
 
 stdenvNoCC.mkDerivation (finalAttrs: {
@@ -16,14 +17,7 @@ stdenvNoCC.mkDerivation (finalAttrs: {
     hash = "sha256-m8zR9ySl88DnVzG4fKJtc9WjSLDMLU4YDX+KXhcP2WU=";
   };
 
-  installPhase = ''
-    runHook preInstall
-
-    install -Dm444 PlemolJPConsole_NF/*.ttf -t $out/share/fonts/truetype/plemoljp-nf-console
-    install -Dm444 PlemolJP35Console_NF/*.ttf -t $out/share/fonts/truetype/plemoljp-nf-35console
-
-    runHook postInstall
-  '';
+  nativeBuildInputs = [ installFonts ];
 
   meta = plemoljp.meta // {
     description = "Composite font of IBM Plex Mono, IBM Plex Sans JP and nerd-fonts";
diff --git a/pkgs/by-name/pl/plemoljp/package.nix b/pkgs/by-name/pl/plemoljp/package.nix
index 3899f7448193..c111e1fb65e2 100644
--- a/pkgs/by-name/pl/plemoljp/package.nix
+++ b/pkgs/by-name/pl/plemoljp/package.nix
@@ -2,6 +2,7 @@
   lib,
   stdenvNoCC,
   fetchzip,
+  installFonts,
   nix-update-script,
 }:
 
@@ -14,16 +15,7 @@ stdenvNoCC.mkDerivation (finalAttrs: {
     hash = "sha256-R4zC1pnM72FVqBQ5d03z8vyVccsM163BE15m2hdEnSA=";
   };
 
-  installPhase = ''
-    runHook preInstall
-
-    install -Dm444 PlemolJP/*.ttf -t $out/share/fonts/truetype/plemoljp
-    install -Dm444 PlemolJP35/*.ttf -t $out/share/fonts/truetype/plemoljp-35
-    install -Dm444 PlemolJPConsole/*.ttf -t $out/share/fonts/truetype/plemoljp-console
-    install -Dm444 PlemolJP35Console/*.ttf -t $out/share/fonts/truetype/plemoljp-35console
-
-    runHook postInstall
-  '';
+  nativeBuildInputs = [ installFonts ];
 
   passthru = {
     updateScript = nix-update-script {
