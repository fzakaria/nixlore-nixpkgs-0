From: "Bart Brouns" <bart@magnetophon.nl>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/2] gxmatcheq: modernize
Date: Sun, 26 Oct 2025 14:07:34 +0000
Message-ID: <455874.patch.eae54e1af2fe@nixpkgs.nixlore.dev>
In-Reply-To: <455874@nixpkgs.nixlore.dev>
References: <455874@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/455874/commits/eae54e1af2fe63d922db8e161d0339b256ab311b
X-GitHub-Login: magnetophon
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/by-name/gx/gxmatcheq-lv2/package.nix | 15 +++++++--------
 1 file changed, 7 insertions(+), 8 deletions(-)

diff --git a/pkgs/by-name/gx/gxmatcheq-lv2/package.nix b/pkgs/by-name/gx/gxmatcheq-lv2/package.nix
index 5a037d1a4ef0..1845be27c664 100644
--- a/pkgs/by-name/gx/gxmatcheq-lv2/package.nix
+++ b/pkgs/by-name/gx/gxmatcheq-lv2/package.nix
@@ -8,16 +8,15 @@
   lv2,
   pkg-config,
 }:
-
-stdenv.mkDerivation rec {
+stdenv.mkDerivation (finalAttrs: {
   pname = "GxMatchEQ.lv2";
   version = "0.1";
 
   src = fetchFromGitHub {
     owner = "brummer10";
     repo = "GxMatchEQ.lv2";
-    rev = "V${version}";
-    sha256 = "0azdmgzqwjn26nx38iw13666a1i4y2bv39wk89pf6ihdi46klf72";
+    rev = "V${finalAttrs.version}";
+    hash = "sha256-4jg6DYkNRuNuQpOnsZfwJAZljBmBRzS6NcJKjv+r7Ss=";
   };
 
   nativeBuildInputs = [ pkg-config ];
@@ -33,10 +32,10 @@ stdenv.mkDerivation rec {
 
   installFlags = [ "INSTALL_DIR=$(out)/lib/lv2" ];
 
-  meta = with lib; {
+  meta = {
     homepage = "https://github.com/brummer10/GxMatchEQ.lv2";
     description = "Matching Equalizer to apply EQ curve from one source to another source";
-    maintainers = [ maintainers.magnetophon ];
-    license = licenses.gpl3;
+    maintainers = with lib.maintainers; [ magnetophon ];
+    license = lib.licenses.gpl3;
   };
-}
+})
