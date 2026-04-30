From: "oidro" <31112680+oidro@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] brygada-1918: use installFonts hook
Date: Thu, 30 Apr 2026 23:15:15 +0000
Message-ID: <515230.patch.a38c690f3d5b@nixpkgs.nixlore.dev>
In-Reply-To: <515230@nixpkgs.nixlore.dev>
References: <515230@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/515230/commits/a38c690f3d5b975befffbb896eb87190bb8d3fc7
X-GitHub-Login: oidro
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/by-name/br/brygada-1918/package.nix | 11 ++---------
 1 file changed, 2 insertions(+), 9 deletions(-)

diff --git a/pkgs/by-name/br/brygada-1918/package.nix b/pkgs/by-name/br/brygada-1918/package.nix
index 8ca7ca8f5069..7f0ebbea12e8 100644
--- a/pkgs/by-name/br/brygada-1918/package.nix
+++ b/pkgs/by-name/br/brygada-1918/package.nix
@@ -2,6 +2,7 @@
   lib,
   stdenvNoCC,
   fetchFromGitHub,
+  installFonts,
 }:
 
 stdenvNoCC.mkDerivation {
@@ -18,15 +19,7 @@ stdenvNoCC.mkDerivation {
   dontConfigure = true;
   dontBuild = true;
 
-  installPhase = ''
-    runHook preInstall
-
-    install -Dm444 -t $out/share/fonts/opentype fonts/otf/*.otf
-    install -Dm444 -t $out/share/fonts/truetype fonts/ttf/*.ttf
-    install -Dm444 -t $out/share/fonts/variable fonts/variable/*.ttf
-
-    runHook postInstall
-  '';
+  nativeBuildInputs = [ installFonts ];
 
   meta = {
     description = "Digital revival of the Brygada serif typeface";
