From: =?utf-8?q?=C3=A9clairevoyant?= <848000+eclairevoyant@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 2/3] nomnatong: use installFonts hook
Date: Mon, 02 Mar 2026 05:54:56 +0000
Message-ID: <495716.patch.b775c50be788@nixpkgs.nixlore.dev>
In-Reply-To: <495716@nixpkgs.nixlore.dev>
References: <495716@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/495716/commits/b775c50be788bd93b3469af470ee4d385fe30bd0
X-GitHub-Login: eclairevoyant
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/by-name/no/nomnatong/package.nix | 11 ++---------
 1 file changed, 2 insertions(+), 9 deletions(-)

diff --git a/pkgs/by-name/no/nomnatong/package.nix b/pkgs/by-name/no/nomnatong/package.nix
index 75f202ef94e5..b8600de99089 100644
--- a/pkgs/by-name/no/nomnatong/package.nix
+++ b/pkgs/by-name/no/nomnatong/package.nix
@@ -4,6 +4,7 @@
   fetchFromGitHub,
   python3Packages,
   nix-update-script,
+  installFonts,
 }:
 
 stdenvNoCC.mkDerivation (finalAttrs: {
@@ -18,6 +19,7 @@ stdenvNoCC.mkDerivation (finalAttrs: {
   };
 
   nativeBuildInputs = [
+    installFonts
     python3Packages.afdko
     python3Packages.fonttools
   ];
@@ -34,15 +36,6 @@ stdenvNoCC.mkDerivation (finalAttrs: {
     runHook postBuild
   '';
 
-  installPhase = ''
-    runHook preInstall
-
-    install -Dm444 NomNaTong-Regular.otf -t $out/share/fonts/opentype/
-    install -Dm444 NomNaTong-Regular.ttf -t $out/share/fonts/truetype/
-
-    runHook postInstall
-  '';
-
   passthru.updateScript = nix-update-script { };
 
   meta = {
