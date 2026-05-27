From: "Guy Chronister" <guychronister@outlook.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 31/43] arachne-pnr: switch to finalAttrs pattern
Date: Wed, 27 May 2026 14:53:23 +0000
Message-ID: <524874.patch.7221b94d3b62@nixpkgs.nixlore.dev>
In-Reply-To: <524874@nixpkgs.nixlore.dev>
References: <524874@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/524874/commits/7221b94d3b627703e7898f3259f6edbd26b9064b
X-GitHub-Login: guylamar2006
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/by-name/ar/arachne-pnr/package.nix | 6 +++---
 1 file changed, 3 insertions(+), 3 deletions(-)

diff --git a/pkgs/by-name/ar/arachne-pnr/package.nix b/pkgs/by-name/ar/arachne-pnr/package.nix
index 6b3b29170e6b..70923d6288da 100644
--- a/pkgs/by-name/ar/arachne-pnr/package.nix
+++ b/pkgs/by-name/ar/arachne-pnr/package.nix
@@ -5,7 +5,7 @@
   icestorm,
 }:
 
-stdenv.mkDerivation rec {
+stdenv.mkDerivation (finalAttrs: {
   pname = "arachne-pnr";
   version = "2019.07.29";
 
@@ -24,7 +24,7 @@ stdenv.mkDerivation rec {
 
   postPatch = ''
     substituteInPlace ./Makefile \
-      --replace 'echo UNKNOWN' 'echo ${lib.substring 0 10 src.rev}'
+      --replace 'echo UNKNOWN' 'echo ${lib.substring 0 10 finalAttrs.src.rev}'
   '';
 
   meta = {
@@ -48,4 +48,4 @@ stdenv.mkDerivation rec {
     ];
     platforms = lib.platforms.unix;
   };
-}
+})
