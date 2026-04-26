From: "Joseph LaFreniere" <git@lafreniere.xyz>
To: nixpkgs@nixlore.dev
Subject: [PATCH 2/3] noto-fonts-cjk-serif: move to finalAttrs
Date: Sun, 26 Apr 2026 00:53:55 +0000
Message-ID: <513540.patch.1cdb5d17fa27@nixpkgs.nixlore.dev>
In-Reply-To: <513540@nixpkgs.nixlore.dev>
References: <513540@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/513540/commits/1cdb5d17fa27abc11c5e576c242334c92e5abb98
X-GitHub-Login: lafrenierejm
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/by-name/no/noto-fonts-cjk-serif/package.nix | 6 +++---
 1 file changed, 3 insertions(+), 3 deletions(-)

diff --git a/pkgs/by-name/no/noto-fonts-cjk-serif/package.nix b/pkgs/by-name/no/noto-fonts-cjk-serif/package.nix
index ee6184526783..7c4914236f70 100644
--- a/pkgs/by-name/no/noto-fonts-cjk-serif/package.nix
+++ b/pkgs/by-name/no/noto-fonts-cjk-serif/package.nix
@@ -8,14 +8,14 @@
   static ? false, # whether to build the static version of the font
 }:
 
-stdenvNoCC.mkDerivation rec {
+stdenvNoCC.mkDerivation (finalAttrs: {
   pname = "noto-fonts-cjk-serif";
   version = "2.003";
 
   src = fetchFromGitHub {
     owner = "notofonts";
     repo = "noto-cjk";
-    tag = "Serif${version}";
+    tag = "Serif${finalAttrs.version}";
     hash = "sha256-Bwuu64TAnOnqUgLlBsUw/jnv9emngqFBmVn6zEqySlc=";
     sparseCheckout = [
       "Serif/OTC"
@@ -56,4 +56,4 @@ stdenvNoCC.mkDerivation rec {
       leana8959
     ];
   };
-}
+})
