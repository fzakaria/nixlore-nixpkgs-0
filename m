From: "Sigmanificient" <edhyjox@gmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/2] marathi-cursive: use installFonts
Date: Thu, 28 May 2026 21:40:59 +0000
Message-ID: <525361.patch.944944a4af30@nixpkgs.nixlore.dev>
In-Reply-To: <525361@nixpkgs.nixlore.dev>
References: <525361@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/525361/commits/944944a4af308e243cbd3c15e9fdcc3550fba89c
X-GitHub-Login: Sigmanificient
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/by-name/ma/marathi-cursive/package.nix | 8 +++-----
 1 file changed, 3 insertions(+), 5 deletions(-)

diff --git a/pkgs/by-name/ma/marathi-cursive/package.nix b/pkgs/by-name/ma/marathi-cursive/package.nix
index cb67a6d09700..cb9f340573f9 100644
--- a/pkgs/by-name/ma/marathi-cursive/package.nix
+++ b/pkgs/by-name/ma/marathi-cursive/package.nix
@@ -2,6 +2,7 @@
   lib,
   stdenvNoCC,
   fetchurl,
+  installFonts,
 }:
 
 stdenvNoCC.mkDerivation rec {
@@ -13,13 +14,10 @@ stdenvNoCC.mkDerivation rec {
     hash = "sha256-C/z8ALV9bht0SaYqACO5ulSVCk1d6wBwvpVC4ZLgtek=";
   };
 
-  installPhase = ''
-    runHook preInstall
+  nativeBuildInputs = [ installFonts ];
 
-    install -m444 -Dt $out/share/fonts/marathi-cursive *.otf *.ttf
+  postInstall = ''
     install -m444 -Dt $out/share/doc/${pname}-${version} README *.txt
-
-    runHook postInstall
   '';
 
   meta = {
