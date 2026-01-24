From: "Guy Chronister" <guychronister@outlook.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 12/24] sc2-headless: migrate to finalAttrs
Date: Sat, 24 Jan 2026 17:15:52 +0000
Message-ID: <483404.patch.def8ae315044@nixpkgs.nixlore.dev>
In-Reply-To: <483404@nixpkgs.nixlore.dev>
References: <483404@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/483404/commits/def8ae3150441da6d406a3ff945c997c68244bcf
X-GitHub-Login: guylamar2006
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/by-name/sc/sc2-headless/package.nix | 6 +++---
 1 file changed, 3 insertions(+), 3 deletions(-)

diff --git a/pkgs/by-name/sc/sc2-headless/package.nix b/pkgs/by-name/sc/sc2-headless/package.nix
index cd067cec8e26..514110aefbd0 100644
--- a/pkgs/by-name/sc/sc2-headless/package.nix
+++ b/pkgs/by-name/sc/sc2-headless/package.nix
@@ -11,12 +11,12 @@
 let
   maps = callPackage ./maps.nix { inherit licenseAccepted; };
 in
-stdenv.mkDerivation rec {
+stdenv.mkDerivation (finalAttrs: {
   version = "4.7.1";
   pname = "sc2-headless";
 
   src = fetchurl {
-    url = "https://blzdistsc2-a.akamaihd.net/Linux/SC2.${version}.zip";
+    url = "https://blzdistsc2-a.akamaihd.net/Linux/SC2.${finalAttrs.version}.zip";
     sha256 = "0q1ry9bd3dm8y4hvh57yfq7s05hl2k2sxi2wsl6h0r3w690v1kdd";
   };
 
@@ -71,4 +71,4 @@ stdenv.mkDerivation rec {
     };
     maintainers = [ ];
   };
-}
+})
