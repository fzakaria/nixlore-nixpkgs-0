From: "dish" <pyrox@pyrox.dev>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] moon-child-fe: 1.0.5 -> 1.1.1
Date: Wed, 09 Sep 2026 02:53:21 +0000
Message-ID: <561487.patch.e47fe0ecebba@nixpkgs.nixlore.dev>
In-Reply-To: <561487@nixpkgs.nixlore.dev>
References: <561487@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/561487/commits/e47fe0ecebba51630c8e247c3ea34b34a537e9bf
X-GitHub-Login: pyrox0
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Simple update, also upstream deciding to make their binary have spaces
in the name is a choice that is silly. I'm reverting that for us, that's
just ridiculous frankly.
---
 pkgs/by-name/mo/moon-child-fe/package.nix | 6 +++---
 1 file changed, 3 insertions(+), 3 deletions(-)

diff --git a/pkgs/by-name/mo/moon-child-fe/package.nix b/pkgs/by-name/mo/moon-child-fe/package.nix
index a7ee0853f7ff..5db2238e3e87 100644
--- a/pkgs/by-name/mo/moon-child-fe/package.nix
+++ b/pkgs/by-name/mo/moon-child-fe/package.nix
@@ -21,13 +21,13 @@ let
 in
 stdenv.mkDerivation (finalAttrs: {
   pname = "moon-child-fe";
-  version = "1.0.5";
+  version = "1.1.1";
 
   src = fetchFromGitHub {
     owner = "MorsGames";
     repo = "MoonChildFE";
     tag = "v${finalAttrs.version}";
-    hash = "sha256-SqoCSAFkQKcEbwDwHqicYXnQ8/HC523c+ePQFB+6rus=";
+    hash = "sha256-aWiLOHDBGIEmQD7HZVOT9yk1QzLsUlhEYLcAPi61aYE=";
   };
 
   __structuredAttrs = true;
@@ -68,7 +68,7 @@ stdenv.mkDerivation (finalAttrs: {
     mv ./Bin/Release $out/share/MoonChildFE
     icoFileToHiColorTheme game.ico MoonChildFE $out
 
-    ln -s $out/share/MoonChildFE/MoonChildFE $out/bin/MoonChildFE
+    ln -s "$out/share/MoonChildFE/Moon Child FE" $out/bin/MoonChildFE
 
     runHook postInstall
   '';
