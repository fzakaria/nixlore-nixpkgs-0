From: "pancaek" <20342389+pancaek@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 6/6] agave: use mkFont
Date: Sat, 24 Jan 2026 23:09:30 +0000
Message-ID: <483493.patch.141a1c0c8076@nixpkgs.nixlore.dev>
In-Reply-To: <483493@nixpkgs.nixlore.dev>
References: <483493@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/483493/commits/141a1c0c80769ad9fed611b59fca7fb3cb66d55c
X-GitHub-Login: pancaek
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/by-name/ag/agave/package.nix | 11 +++--------
 1 file changed, 3 insertions(+), 8 deletions(-)

diff --git a/pkgs/by-name/ag/agave/package.nix b/pkgs/by-name/ag/agave/package.nix
index 1a55a5d39e1f..95d8a3e1a60c 100644
--- a/pkgs/by-name/ag/agave/package.nix
+++ b/pkgs/by-name/ag/agave/package.nix
@@ -1,7 +1,7 @@
 {
   lib,
   fetchurl,
-  stdenv,
+  mkFont,
 }:
 
 let
@@ -22,16 +22,11 @@ let
   ];
 
 in
-stdenv.mkDerivation {
+mkFont {
   inherit pname version;
   srcs = fonts;
-  sourceRoot = ".";
 
-  dontUnpack = true;
-
-  installPhase = ''
-    install -D $srcs -t $out/share/fonts/truetype/
-  '';
+  noUnpackFonts = true;
 
   meta = {
     description = "TrueType monospaced typeface designed for X environments";
