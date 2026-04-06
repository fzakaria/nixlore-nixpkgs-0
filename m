From: "Guy Chronister" <guychronister@outlook.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] freetype: refactor derivation, remove unused let binding
Date: Mon, 06 Apr 2026 13:58:13 +0000
Message-ID: <507278.patch.af205c043bfb@nixpkgs.nixlore.dev>
In-Reply-To: <507278@nixpkgs.nixlore.dev>
References: <507278@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/507278/commits/af205c043bfb02238ae598666e409b6da7302c7d
X-GitHub-Login: guylamar2006
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/by-name/fr/freetype/package.nix | 6 +-----
 1 file changed, 1 insertion(+), 5 deletions(-)

diff --git a/pkgs/by-name/fr/freetype/package.nix b/pkgs/by-name/fr/freetype/package.nix
index 6146ce0d8cc1..a2a35db07eb5 100644
--- a/pkgs/by-name/fr/freetype/package.nix
+++ b/pkgs/by-name/fr/freetype/package.nix
@@ -12,7 +12,6 @@
   brotli,
   libpng,
   gnumake,
-  glib,
 
   # FreeType supports LCD filtering (colloquially referred to as sub-pixel rendering).
   # LCD filtering is also known as ClearType and covered by several Microsoft patents.
@@ -42,11 +41,8 @@ stdenv.mkDerivation (finalAttrs: {
   version = "2.14.2";
 
   src =
-    let
-      inherit (finalAttrs) pname version;
-    in
     fetchurl {
-      url = "mirror://savannah/freetype/freetype-${version}.tar.xz";
+      url = "mirror://savannah/freetype/freetype-${finalAttrs.version}.tar.xz";
       sha256 = "sha256-S2Lcq0ySChqGA2mTMiGBQ2LmmeJvVXklFtZx5v9VteE=";
     };
 
