From: "Stefan Frijters" <sfrijters@gmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 2/2] lcms2: enable structuredAttrs, use finalAttrs
Date: Thu, 05 Nov 2026 09:40:50 +0000
Message-ID: <583540.patch.4cb3676148b8@nixpkgs.nixlore.dev>
In-Reply-To: <583540@nixpkgs.nixlore.dev>
References: <583540@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/583540/commits/4cb3676148b8bf50ad612edb78765b6e857556e5
X-GitHub-Login: SFrijters
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/by-name/lc/lcms2/package.nix | 8 +++++---
 1 file changed, 5 insertions(+), 3 deletions(-)

diff --git a/pkgs/by-name/lc/lcms2/package.nix b/pkgs/by-name/lc/lcms2/package.nix
index 19869b4da04e..4cae62f8a281 100644
--- a/pkgs/by-name/lc/lcms2/package.nix
+++ b/pkgs/by-name/lc/lcms2/package.nix
@@ -7,12 +7,12 @@
   zlib,
 }:
 
-stdenv.mkDerivation rec {
+stdenv.mkDerivation (finalAttrs: {
   pname = "lcms2";
   version = "2.19.1";
 
   src = fetchurl {
-    url = "mirror://sourceforge/lcms/lcms2-${version}.tar.gz";
+    url = "mirror://sourceforge/lcms/lcms2-${finalAttrs.version}.tar.gz";
     hash = "sha256-v8VPe6tZ+8khASAUqAMuTLpKvUbbR9RrdkFqjAsoFcg=";
   };
 
@@ -33,10 +33,12 @@ stdenv.mkDerivation rec {
   # See https://trac.macports.org/ticket/60656
   env = lib.optionalAttrs stdenv.hostPlatform.isDarwin { LDFLAGS = "-Wl,-w"; };
 
+  __structuredAttrs = true;
+
   meta = {
     description = "Color management engine";
     homepage = "http://www.littlecms.com/";
     license = lib.licenses.mit;
     platforms = lib.platforms.all;
   };
-}
+})
