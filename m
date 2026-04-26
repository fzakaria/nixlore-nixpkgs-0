From: "Joseph LaFreniere" <git@lafreniere.xyz>
To: nixpkgs@nixlore.dev
Subject: [PATCH 3/3] noto-fonts-cjk-sans: replace sparseCheckout+sourceRoot with rootDir
Date: Sun, 26 Apr 2026 20:26:34 +0000
Message-ID: <513780.patch.7036e0585f21@nixpkgs.nixlore.dev>
In-Reply-To: <513780@nixpkgs.nixlore.dev>
References: <513780@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/513780/commits/7036e0585f214209019dce42155ae3a7bac2f017
X-GitHub-Login: lafrenierejm
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/by-name/no/noto-fonts-cjk-sans/package.nix | 7 +------
 1 file changed, 1 insertion(+), 6 deletions(-)

diff --git a/pkgs/by-name/no/noto-fonts-cjk-sans/package.nix b/pkgs/by-name/no/noto-fonts-cjk-sans/package.nix
index 5e0d5018acf8..9f7a229b303f 100644
--- a/pkgs/by-name/no/noto-fonts-cjk-sans/package.nix
+++ b/pkgs/by-name/no/noto-fonts-cjk-sans/package.nix
@@ -17,14 +17,9 @@ stdenvNoCC.mkDerivation (finalAttrs: {
     repo = "noto-cjk";
     tag = "Sans${finalAttrs.version}";
     hash = "sha256-i3ZKoSy2SVs46IViha+Sg8atH4n3ywgrunHPLtVT4Pk=";
-    sparseCheckout = [
-      "Sans/OTC"
-      "Sans/Variable/OTC"
-    ];
+    rootDir = if static then "Sans/OTC" else "Sans/Variable/OTC";
   };
 
-  sourceRoot = "source/${if static then "Sans/OTC" else "Sans/Variable/OTC"}";
-
   nativeBuildInputs = [ installFonts ];
 
   passthru.tests.noto-fonts = nixosTests.noto-fonts;
