From: "Tom Hunze" <dev@thunze.de>
To: nixpkgs@nixlore.dev
Subject: [PATCH 5/6] bulwark: use `google-fonts` subpackages
Date: Sat, 18 Apr 2026 10:27:23 +0000
Message-ID: <511127.patch.c073461ccd93@nixpkgs.nixlore.dev>
In-Reply-To: <511127@nixpkgs.nixlore.dev>
References: <511127@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/511127/commits/c073461ccd931b15c5f26b6d3b95608157385117
X-GitHub-Login: thunze
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

`google-fonts` has been split into individual font packages under the
`google-fonts` namespace.
---
 pkgs/by-name/bu/bulwark/package.nix | 12 +++---------
 1 file changed, 3 insertions(+), 9 deletions(-)

diff --git a/pkgs/by-name/bu/bulwark/package.nix b/pkgs/by-name/bu/bulwark/package.nix
index 3fbf044c8122..cb6b485b39ac 100644
--- a/pkgs/by-name/bu/bulwark/package.nix
+++ b/pkgs/by-name/bu/bulwark/package.nix
@@ -34,15 +34,9 @@ buildNpmPackage (finalAttrs: {
     runHook preConfigure
 
     mkdir -p app/fonts
-    cp "${
-      google-fonts.override { fonts = [ "Geist" ]; }
-    }/share/fonts/truetype/Geist[wght].ttf" app/fonts/Geist.ttf
-    cp "${
-      google-fonts.override { fonts = [ "GeistMono" ]; }
-    }/share/fonts/truetype/GeistMono[wght].ttf" app/fonts/GeistMono.ttf
-    cp "${
-      google-fonts.override { fonts = [ "HankenGrotesk" ]; }
-    }/share/fonts/truetype/HankenGrotesk[wght].ttf" app/fonts/HankenGrotesk.ttf
+    cp "${google-fonts.geist}/share/fonts/truetype/google-fonts/geist/Geist[wght].ttf" app/fonts/Geist.ttf
+    cp "${google-fonts.geist-mono}/share/fonts/truetype/google-fonts/geist-mono/GeistMono[wght].ttf" app/fonts/GeistMono.ttf
+    cp "${google-fonts.hanken-grotesk}/share/fonts/truetype/google-fonts/hanken-grotesk/HankenGrotesk[wght].ttf" app/fonts/HankenGrotesk.ttf
 
     runHook postConfigure
   '';
