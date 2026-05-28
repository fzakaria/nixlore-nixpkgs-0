From: "Sigmanificient" <edhyjox@gmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 2/2] marathi-cursive: use finalAttrs
Date: Thu, 28 May 2026 21:41:00 +0000
Message-ID: <525361.patch.60fe1d155c92@nixpkgs.nixlore.dev>
In-Reply-To: <525361@nixpkgs.nixlore.dev>
References: <525361@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/525361/commits/60fe1d155c922db705f329cbc6aa1f6489a615e1
X-GitHub-Login: Sigmanificient
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/by-name/ma/marathi-cursive/package.nix | 8 ++++----
 1 file changed, 4 insertions(+), 4 deletions(-)

diff --git a/pkgs/by-name/ma/marathi-cursive/package.nix b/pkgs/by-name/ma/marathi-cursive/package.nix
index cb9f340573f9..c5cbce862782 100644
--- a/pkgs/by-name/ma/marathi-cursive/package.nix
+++ b/pkgs/by-name/ma/marathi-cursive/package.nix
@@ -5,19 +5,19 @@
   installFonts,
 }:
 
-stdenvNoCC.mkDerivation rec {
+stdenvNoCC.mkDerivation (finalAttrs: {
   pname = "marathi-cursive";
   version = "2.1";
 
   src = fetchurl {
-    url = "https://github.com/MihailJP/MarathiCursive/releases/download/v${version}/MarathiCursive-${version}.tar.xz";
+    url = "https://github.com/MihailJP/MarathiCursive/releases/download/v${finalAttrs.version}/MarathiCursive-${finalAttrs.version}.tar.xz";
     hash = "sha256-C/z8ALV9bht0SaYqACO5ulSVCk1d6wBwvpVC4ZLgtek=";
   };
 
   nativeBuildInputs = [ installFonts ];
 
   postInstall = ''
-    install -m444 -Dt $out/share/doc/${pname}-${version} README *.txt
+    install -m444 -Dt $out/share/doc/${finalAttrs.pname}-${finalAttrs.version} README *.txt
   '';
 
   meta = {
@@ -27,4 +27,4 @@ stdenvNoCC.mkDerivation rec {
     license = lib.licenses.mplus;
     platforms = lib.platforms.all;
   };
-}
+})
