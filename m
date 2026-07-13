From: "mityu" <mityu.mail@gmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] satysfi: fix the ipaexfont is not bundled properly
Date: Mon, 13 Jul 2026 15:11:49 +0000
Message-ID: <541494.patch.237c44d09f80@nixpkgs.nixlore.dev>
In-Reply-To: <541494@nixpkgs.nixlore.dev>
References: <541494@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/541494/commits/237c44d09f80d1c8cb386ab2e30f2d8853797734
X-GitHub-Login: nixpkgs-ci
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

The ipaexfont package, which is an runtime depnedency of SATySFi,
changed their font installation path at this commit:
https://github.com/NixOS/nixpkgs/commit/af30ee15afe6cdb141d59f4827dba9b074666e93

This commit catches up with the change and make the ipaexfont be
bundled with the SATySFi package properly again.

(cherry picked from commit a171f0f221cf4d45c41fb7749aa975f0b3eabfcd)
---
 pkgs/by-name/sa/satysfi/package.nix | 2 +-
 1 file changed, 1 insertion(+), 1 deletion(-)

diff --git a/pkgs/by-name/sa/satysfi/package.nix b/pkgs/by-name/sa/satysfi/package.nix
index 2e7de38ddd75..d8e16f77d7ac 100644
--- a/pkgs/by-name/sa/satysfi/package.nix
+++ b/pkgs/by-name/sa/satysfi/package.nix
@@ -79,7 +79,7 @@ ocamlPackages.buildDunePackage {
     mkdir -p $out/share/satysfi/dist/fonts
     cp -r lib-satysfi/dist/ $out/share/satysfi/
     cp -r \
-      ${ipaexfont}/share/fonts/opentype/* \
+      ${ipaexfont}/share/fonts/truetype/* \
       ${lmodern}/share/fonts/opentype/public/lm/* \
       ${lmmath}/share/fonts/opentype/latinmodern-math.otf \
       ${junicode}/share/fonts/truetype/Junicode-{Bold,BoldItalic,Italic}.ttf \
