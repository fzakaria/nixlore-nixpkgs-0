From: "Joseph LaFreniere" <git@lafreniere.xyz>
To: nixpkgs@nixlore.dev
Subject: [PATCH 3/3] noto-fonts-cjk-serif: replace sparseCheckout+sourceRoot with rootDir
Date: Sun, 26 Apr 2026 00:53:56 +0000
Message-ID: <513540.patch.c60868591958@nixpkgs.nixlore.dev>
In-Reply-To: <513540@nixpkgs.nixlore.dev>
References: <513540@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/513540/commits/c6086859195850c82ed548ea074674cac2ed8587
X-GitHub-Login: lafrenierejm
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/by-name/no/noto-fonts-cjk-serif/package.nix | 7 +------
 1 file changed, 1 insertion(+), 6 deletions(-)

diff --git a/pkgs/by-name/no/noto-fonts-cjk-serif/package.nix b/pkgs/by-name/no/noto-fonts-cjk-serif/package.nix
index 7c4914236f70..a614602e8976 100644
--- a/pkgs/by-name/no/noto-fonts-cjk-serif/package.nix
+++ b/pkgs/by-name/no/noto-fonts-cjk-serif/package.nix
@@ -17,14 +17,9 @@ stdenvNoCC.mkDerivation (finalAttrs: {
     repo = "noto-cjk";
     tag = "Serif${finalAttrs.version}";
     hash = "sha256-Bwuu64TAnOnqUgLlBsUw/jnv9emngqFBmVn6zEqySlc=";
-    sparseCheckout = [
-      "Serif/OTC"
-      "Serif/Variable/OTC"
-    ];
+    rootDir = if static then "Serif/OTC" else "Serif/Variable/OTC";
   };
 
-  sourceRoot = "source/${if static then "Serif/OTC" else "Serif/Variable/OTC"}";
-
   nativeBuildInputs = [ installFonts ];
 
   passthru.tests.noto-fonts = nixosTests.noto-fonts;
