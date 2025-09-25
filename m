From: "ghpzin" <ghpzin@gmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 2/2] unifdef: cleanup
Date: Thu, 25 Sep 2025 10:19:53 +0000
Message-ID: <445998.patch.ff9b3771b3d2@nixpkgs.nixlore.dev>
In-Reply-To: <445998@nixpkgs.nixlore.dev>
References: <445998@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/445998/commits/ff9b3771b3d27596a3917e4a3d6654728707a24a
X-GitHub-Login: ghpzin
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

- replace `rec` with `finalAttrs`
- remove `with lib;` from `meta`
- replace `sha256` with `hash`
nix hash to-sri --type sha256 "00647bp3m9n01ck6ilw6r24fk4mivmimamvm4hxp5p6wxh10zkj3"
sha256-Q84PAuzc3HI7JHVXVWPdsZLpiMiG02gmC8CmOu46xAA=
---
 pkgs/by-name/un/unifdef/package.nix | 16 ++++++++--------
 1 file changed, 8 insertions(+), 8 deletions(-)

diff --git a/pkgs/by-name/un/unifdef/package.nix b/pkgs/by-name/un/unifdef/package.nix
index 025fcc3bc356..ac4c84e882fe 100644
--- a/pkgs/by-name/un/unifdef/package.nix
+++ b/pkgs/by-name/un/unifdef/package.nix
@@ -4,13 +4,13 @@
   fetchurl,
 }:
 
-stdenv.mkDerivation rec {
+stdenv.mkDerivation (finalAttrs: {
   pname = "unifdef";
   version = "2.12";
 
   src = fetchurl {
-    url = "https://dotat.at/prog/unifdef/unifdef-${version}.tar.xz";
-    sha256 = "00647bp3m9n01ck6ilw6r24fk4mivmimamvm4hxp5p6wxh10zkj3";
+    url = "https://dotat.at/prog/unifdef/unifdef-${finalAttrs.version}.tar.xz";
+    hash = "sha256-Q84PAuzc3HI7JHVXVWPdsZLpiMiG02gmC8CmOu46xAA=";
   };
 
   patches = [
@@ -24,11 +24,11 @@ stdenv.mkDerivation rec {
     "DESTDIR="
   ];
 
-  meta = with lib; {
+  meta = {
     homepage = "https://dotat.at/prog/unifdef/";
     description = "Selectively remove C preprocessor conditionals";
-    license = licenses.bsd2;
-    platforms = platforms.unix;
-    maintainers = with maintainers; [ orivej ];
+    license = lib.licenses.bsd2;
+    platforms = lib.platforms.unix;
+    maintainers = with lib.maintainers; [ orivej ];
   };
-}
+})
