From: "Alex Galvin" <alex.v.galvin@gmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 29/42] netgen: remove deprecated imagemagick syntax
Date: Fri, 22 May 2026 00:19:26 +0000
Message-ID: <522846.patch.3004339236f2@nixpkgs.nixlore.dev>
In-Reply-To: <522846@nixpkgs.nixlore.dev>
References: <522846@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/522846/commits/3004339236f2e61f5ab0df5fba49064d0f002c4e
X-GitHub-Login: av-gal
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/by-name/ne/netgen/package.nix | 2 +-
 pkgs/by-name/op/optar/package.nix  | 2 +-
 2 files changed, 2 insertions(+), 2 deletions(-)

diff --git a/pkgs/by-name/ne/netgen/package.nix b/pkgs/by-name/ne/netgen/package.nix
index 27095e32a31d..1d4417538464 100644
--- a/pkgs/by-name/ne/netgen/package.nix
+++ b/pkgs/by-name/ne/netgen/package.nix
@@ -180,7 +180,7 @@ stdenv.mkDerivation (finalAttrs: {
         then
           mv netgen_"$size"x"$size"x32.png $out/share/icons/hicolor/"$size"x"$size"/apps/netgen.png
         else
-          convert -resize "$size"x"$size" netgen_512x512x32.png $out/share/icons/hicolor/"$size"x"$size"/apps/netgen.png
+          magick -resize "$size"x"$size" netgen_512x512x32.png $out/share/icons/hicolor/"$size"x"$size"/apps/netgen.png
         fi
       done;
     '';
diff --git a/pkgs/by-name/op/optar/package.nix b/pkgs/by-name/op/optar/package.nix
index be57552c56d0..9701600bc19b 100644
--- a/pkgs/by-name/op/optar/package.nix
+++ b/pkgs/by-name/op/optar/package.nix
@@ -24,7 +24,7 @@ stdenv.mkDerivation {
       --replace /usr/local $out
 
     substituteInPlace pgm2ps \
-      --replace 'convert ' "${lib.getBin imagemagick}/bin/convert "
+      --replace 'magick ' "${lib.getBin imagemagick}/bin/magick "
   '';
 
   env.NIX_CFLAGS_COMPILE = toString [ "-Wno-error=implicit-int" ];
