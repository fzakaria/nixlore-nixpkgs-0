From: "Acid Bong" <acidbong@tilde.club>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/6] inconsolata-lgc: use finalAttrs
Date: Fri, 22 May 2026 18:15:18 +0000
Message-ID: <523106.patch.9a08771db69f@nixpkgs.nixlore.dev>
In-Reply-To: <523106@nixpkgs.nixlore.dev>
References: <523106@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/523106/commits/9a08771db69f8c03a2a70d61a8cad639df358518
X-GitHub-Login: acid-bong
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/by-name/in/inconsolata-lgc/package.nix | 6 +++---
 1 file changed, 3 insertions(+), 3 deletions(-)

diff --git a/pkgs/by-name/in/inconsolata-lgc/package.nix b/pkgs/by-name/in/inconsolata-lgc/package.nix
index 8888a4e91e03..adbe4def4dd6 100644
--- a/pkgs/by-name/in/inconsolata-lgc/package.nix
+++ b/pkgs/by-name/in/inconsolata-lgc/package.nix
@@ -5,7 +5,7 @@
   fontforge,
 }:
 
-stdenv.mkDerivation rec {
+stdenv.mkDerivation (finalAttrs: {
   pname = "inconsolata-lgc";
   version = "1.3";
 
@@ -21,7 +21,7 @@ stdenv.mkDerivation rec {
   installPhase = ''
     find . -name '*.ttf' -exec install -m444 -Dt $out/share/fonts/truetype {} \;
     find . -name '*.otf' -exec install -m444 -Dt $out/share/fonts/opentype {} \;
-    install -m444 -Dt $out/share/doc/${pname}-${version} LICENSE README
+    install -m444 -Dt $out/share/doc/${finalAttrs.pname}-${finalAttrs.version} LICENSE README
   '';
 
   meta = {
@@ -56,4 +56,4 @@ stdenv.mkDerivation rec {
       avnik
     ];
   };
-}
+})
