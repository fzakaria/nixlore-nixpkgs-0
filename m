From: "Tom Hunze" <dev@thunze.de>
To: nixpkgs@nixlore.dev
Subject: [PATCH 4/6] linkwarden: use `google-fonts.{bentham,caveat}` subpackages
Date: Sat, 18 Apr 2026 10:27:22 +0000
Message-ID: <511127.patch.c966f8a30fa8@nixpkgs.nixlore.dev>
In-Reply-To: <511127@nixpkgs.nixlore.dev>
References: <511127@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/511127/commits/c966f8a30fa83419557b40c06017e27151944b92
X-GitHub-Login: thunze
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

`google-fonts` has been split into individual font packages under the
`google-fonts` namespace.
---
 pkgs/by-name/li/linkwarden/package.nix | 11 ++---------
 1 file changed, 2 insertions(+), 9 deletions(-)

diff --git a/pkgs/by-name/li/linkwarden/package.nix b/pkgs/by-name/li/linkwarden/package.nix
index b1041ab8a87c..fc5eba529a06 100644
--- a/pkgs/by-name/li/linkwarden/package.nix
+++ b/pkgs/by-name/li/linkwarden/package.nix
@@ -42,13 +42,6 @@ let
     '';
   };
 
-  google-fonts' = google-fonts.override {
-    fonts = [
-      "Caveat"
-      "Bentham"
-    ];
-  };
-
   # Playwright's upstream chromium-headless-shell zips use different directory
   # names per architecture (chrome-headless-shell-linux64 vs chrome-linux).
   chrome =
@@ -149,8 +142,8 @@ stdenvNoCC.mkDerivation (finalAttrs: {
   buildPhase = ''
     runHook preBuild
 
-    cp ${google-fonts'}/share/fonts/truetype/Bentham-* ./apps/web/public/bentham.ttf
-    cp ${google-fonts'}/share/fonts/truetype/Caveat* ./apps/web/public/caveat.ttf
+    cp ${google-fonts.bentham}/share/fonts/truetype/google-fonts/bentham/Bentham* ./apps/web/public/bentham.ttf
+    cp ${google-fonts.caveat}/share/fonts/truetype/google-fonts/caveat/Caveat* ./apps/web/public/caveat.ttf
 
     yarn prisma:generate
     yarn web:build
