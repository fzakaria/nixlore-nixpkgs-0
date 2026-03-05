From: "pancaek" <20342389+pancaek@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 4/5] roboto-slab: use installFonts
Date: Thu, 05 Mar 2026 19:23:55 +0000
Message-ID: <496974.patch.e61b0ea7287b@nixpkgs.nixlore.dev>
In-Reply-To: <496974@nixpkgs.nixlore.dev>
References: <496974@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/496974/commits/e61b0ea7287b5927f49d855c06f7c992060c6dd2
X-GitHub-Login: pancaek
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/by-name/ro/roboto-slab/package.nix | 14 ++++++--------
 1 file changed, 6 insertions(+), 8 deletions(-)

diff --git a/pkgs/by-name/ro/roboto-slab/package.nix b/pkgs/by-name/ro/roboto-slab/package.nix
index 7e14f377c0d1..8f00f9531931 100644
--- a/pkgs/by-name/ro/roboto-slab/package.nix
+++ b/pkgs/by-name/ro/roboto-slab/package.nix
@@ -1,10 +1,11 @@
 {
   lib,
-  stdenv,
+  stdenvNoCC,
   fetchFromGitHub,
+  installFonts,
 }:
 
-stdenv.mkDerivation {
+stdenvNoCC.mkDerivation {
   pname = "roboto-slab";
   version = "2.000";
 
@@ -15,14 +16,11 @@ stdenv.mkDerivation {
     sha256 = "1v6z0a2xgwgf9dyj62sriy8ckwpbwlxkki6gfax1f4h4livvzpdn";
   };
 
-  installPhase = ''
-    mkdir -p $out/share/fonts/truetype
-    cp -a fonts/static/*.ttf $out/share/fonts/truetype/
+  postPatch = ''
+    rm -r ./old
   '';
 
-  outputHashAlgo = "sha256";
-  outputHashMode = "recursive";
-  outputHash = "0g663npi5lkvwcqafd4cjrm90ph0nv1lig7d19xzfymnj47qpj8x";
+  nativeBuildInputs = [ installFonts ];
 
   meta = {
     homepage = "https://fonts.google.com/specimen/Roboto+Slab";
