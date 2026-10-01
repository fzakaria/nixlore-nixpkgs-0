From: "whispers" <whispersofthedawn@duck.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] libpng: 1.6.58 -> 1.6.59
Date: Thu, 01 Oct 2026 15:19:58 +0000
Message-ID: <569056.patch.4833f81f676d@nixpkgs.nixlore.dev>
In-Reply-To: <569056@nixpkgs.nixlore.dev>
References: <569056@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/569056/commits/4833f81f676da1536656c05cb6a770b2af0dca7d
X-GitHub-Login: whispersofthedawn
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

changelog: https://github.com/pnggroup/libpng/blob/v1.6.59/ANNOUNCE
diff: https://github.com/pnggroup/libpng/compare/v1.6.58...v1.6.59

there doesn't appear to be an update to the apng patch, but it applies
fine.

Fixes: CVE-2026-46675
---
 pkgs/by-name/li/libpng/package.nix | 4 ++--
 1 file changed, 2 insertions(+), 2 deletions(-)

diff --git a/pkgs/by-name/li/libpng/package.nix b/pkgs/by-name/li/libpng/package.nix
index 7d52bcffb378..fe8d634ac301 100644
--- a/pkgs/by-name/li/libpng/package.nix
+++ b/pkgs/by-name/li/libpng/package.nix
@@ -24,11 +24,11 @@ let
 in
 stdenv'.mkDerivation (finalAttrs: {
   pname = "libpng" + whenPatched "-apng";
-  version = "1.6.58";
+  version = "1.6.59";
 
   src = fetchurl {
     url = "mirror://sourceforge/libpng/libpng-${finalAttrs.version}.tar.xz";
-    hash = "sha256-KOtAP1Hw90BSSRMs7P6C6lwO+X8bMsWmWCiBSuDTR3U=";
+    hash = "sha256-2A3So4o3+APLm2rHsUvW503cO2VHgKg4C9+TUj/bQ4k=";
   };
   postPatch =
     whenPatched "gunzip < ${patch_src} | patch -Np1"
