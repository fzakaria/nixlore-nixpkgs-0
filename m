From: "Edward" <9159652+winterec@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 5/7] edusong: use installFonts hook
Date: Fri, 10 Apr 2026 07:00:22 +0000
Message-ID: <508543.patch.8d03b42f15db@nixpkgs.nixlore.dev>
In-Reply-To: <508543@nixpkgs.nixlore.dev>
References: <508543@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/508543/commits/8d03b42f15dbe42aadafa27d117307c087758092
X-GitHub-Login: winterec
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/by-name/ed/edusong/package.nix | 6 ++----
 1 file changed, 2 insertions(+), 4 deletions(-)

diff --git a/pkgs/by-name/ed/edusong/package.nix b/pkgs/by-name/ed/edusong/package.nix
index 7d88cdf4d334..74096de36cae 100644
--- a/pkgs/by-name/ed/edusong/package.nix
+++ b/pkgs/by-name/ed/edusong/package.nix
@@ -2,6 +2,7 @@
   stdenvNoCC,
   lib,
   fetchzip,
+  installFonts,
 }:
 
 stdenvNoCC.mkDerivation (finalAttrs: {
@@ -14,10 +15,7 @@ stdenvNoCC.mkDerivation (finalAttrs: {
     hash = "sha256-+wH6I0sOfzytstDNT81LMuqknGQuYekl31e1tYaDvRg=";
   };
 
-  installPhase = ''
-    mkdir -p $out/share/fonts/
-    mv eduSong_Unicode*.ttf $out/share/fonts/eduSong_Unicode\(2024年12月\).ttf
-  '';
+  nativeBuildInputs = [ installFonts ];
 
   meta = {
     description = "MOE Song font, a Song-style Chinese character typeface";
