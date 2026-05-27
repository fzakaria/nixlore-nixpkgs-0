From: "Guy Chronister" <guychronister@outlook.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 37/43] arkpandora_ttf: switch to finalAttrs pattern
Date: Wed, 27 May 2026 14:53:29 +0000
Message-ID: <524874.patch.d5c4bb1576e4@nixpkgs.nixlore.dev>
In-Reply-To: <524874@nixpkgs.nixlore.dev>
References: <524874@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/524874/commits/d5c4bb1576e4f2fa96c007acdd471d9c9ee1a07e
X-GitHub-Login: guylamar2006
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/by-name/ar/arkpandora_ttf/package.nix | 10 +++++-----
 1 file changed, 5 insertions(+), 5 deletions(-)

diff --git a/pkgs/by-name/ar/arkpandora_ttf/package.nix b/pkgs/by-name/ar/arkpandora_ttf/package.nix
index 177f98237f8c..be7aab21f28b 100644
--- a/pkgs/by-name/ar/arkpandora_ttf/package.nix
+++ b/pkgs/by-name/ar/arkpandora_ttf/package.nix
@@ -4,15 +4,15 @@
   fetchurl,
 }:
 
-stdenvNoCC.mkDerivation rec {
+stdenvNoCC.mkDerivation (finalAttrs: {
   pname = "arkpandora";
   version = "2.04";
 
   src = fetchurl {
     urls = [
-      "http://distcache.FreeBSD.org/ports-distfiles/ttf-arkpandora-${version}.tgz"
-      "ftp://ftp.FreeBSD.org/pub/FreeBSD/ports/distfiles/ttf-arkpandora-${version}.tgz"
-      "http://www.users.bigpond.net.au/gavindi/ttf-arkpandora-${version}.tgz"
+      "http://distcache.FreeBSD.org/ports-distfiles/ttf-arkpandora-${finalAttrs.version}.tgz"
+      "ftp://ftp.FreeBSD.org/pub/FreeBSD/ports/distfiles/ttf-arkpandora-${finalAttrs.version}.tgz"
+      "http://www.users.bigpond.net.au/gavindi/ttf-arkpandora-${finalAttrs.version}.tgz"
     ];
     hash = "sha256-ofyVPJjQD8w+8WgETF2UcJlfbSsKQgBsH3ob+yjvrpo=";
   };
@@ -30,4 +30,4 @@ stdenvNoCC.mkDerivation rec {
     description = "Font, metrically identical to Arial and Times New Roman";
     license = lib.licenses.bitstreamVera;
   };
-}
+})
