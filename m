From: "Guy Chronister" <guychronister@outlook.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 20/24] brgenml1lpr: refactor
Date: Wed, 18 Mar 2026 01:21:46 +0000
Message-ID: <500886.patch.b0e964f016de@nixpkgs.nixlore.dev>
In-Reply-To: <500886@nixpkgs.nixlore.dev>
References: <500886@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/500886/commits/b0e964f016de0d5f6ea654bca0a4da841db22a68
X-GitHub-Login: guylamar2006
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Assisted-by: Gemini 3.1 Pro
---
 pkgs/by-name/br/brgenml1lpr/package.nix | 8 ++++----
 1 file changed, 4 insertions(+), 4 deletions(-)

diff --git a/pkgs/by-name/br/brgenml1lpr/package.nix b/pkgs/by-name/br/brgenml1lpr/package.nix
index 9124591561eb..c84c0e9ae074 100644
--- a/pkgs/by-name/br/brgenml1lpr/package.nix
+++ b/pkgs/by-name/br/brgenml1lpr/package.nix
@@ -31,13 +31,13 @@
      -  The `setupPrintcap` has totally no use in our context.
 */
 
-pkgsi686Linux.stdenv.mkDerivation rec {
+pkgsi686Linux.stdenv.mkDerivation (finalAttrs: {
   pname = "brgenml1lpr";
   version = "3.1.0-1";
 
   src = fetchurl {
-    url = "https://download.brother.com/welcome/dlf101123/brgenml1lpr-${version}.i386.deb";
-    sha256 = "0zdvjnrjrz9sba0k525linxp55lr4cyivfhqbkq1c11br2nvy09f";
+    url = "https://download.brother.com/welcome/dlf101123/brgenml1lpr-${finalAttrs.version}.i386.deb";
+    hash = "sha256-LgG/rcgrBBbwXBi6HT0jmZZyu420iDKBWjr9LLOVu30=";
   };
 
   unpackPhase = ''
@@ -92,4 +92,4 @@ pkgsi686Linux.stdenv.mkDerivation rec {
     license = lib.licenses.unfreeRedistributable;
     maintainers = with lib.maintainers; [ jraygauthier ];
   };
-}
+})
