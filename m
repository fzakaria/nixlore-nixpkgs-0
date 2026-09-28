From: "Florian Franzen" <Florian.Franzen@gmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 2/4] sc2-headless: 4.7.1 -> 4.10
Date: Mon, 28 Sep 2026 17:30:15 +0000
Message-ID: <567952.patch.356abb8313bc@nixpkgs.nixlore.dev>
In-Reply-To: <567952@nixpkgs.nixlore.dev>
References: <567952@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/567952/commits/356abb8313bc53a6bd12637ecbaccd209dc6c640
X-GitHub-Login: FlorianFranzen
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/by-name/sc/sc2-headless/package.nix | 14 ++++++++------
 1 file changed, 8 insertions(+), 6 deletions(-)

diff --git a/pkgs/by-name/sc/sc2-headless/package.nix b/pkgs/by-name/sc/sc2-headless/package.nix
index cd067cec8e26..8b4bab9cf837 100644
--- a/pkgs/by-name/sc/sc2-headless/package.nix
+++ b/pkgs/by-name/sc/sc2-headless/package.nix
@@ -11,13 +11,14 @@
 let
   maps = callPackage ./maps.nix { inherit licenseAccepted; };
 in
-stdenv.mkDerivation rec {
-  version = "4.7.1";
+stdenv.mkDerivation (finalAttrs: {
   pname = "sc2-headless";
+  # Last Linux package Blizzard published.
+  version = "4.10";
 
   src = fetchurl {
-    url = "https://blzdistsc2-a.akamaihd.net/Linux/SC2.${version}.zip";
-    sha256 = "0q1ry9bd3dm8y4hvh57yfq7s05hl2k2sxi2wsl6h0r3w690v1kdd";
+    url = "https://blzdistsc2-a.akamaihd.net/Linux/SC2.${finalAttrs.version}.zip";
+    hash = "sha256-EFLySfMKJCv14XzDMVMkkZ+WiTB8ptvNswu0HqMASIQ=";
   };
 
   unpackCmd =
@@ -30,7 +31,8 @@ stdenv.mkDerivation rec {
     else
       assert licenseAccepted;
       ''
-        unzip -P 'iagreetotheeula' $curSrc
+        # Info-ZIP cannot inflate the empty Cache/TMP entries; skip them.
+        unzip -P 'iagreetotheeula' "$curSrc" -x 'StarCraftII/Battle.net/Cache/TMP/*'
       '';
 
   nativeBuildInputs = [ unzip ];
@@ -71,4 +73,4 @@ stdenv.mkDerivation rec {
     };
     maintainers = [ ];
   };
-}
+})
