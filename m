From: "Guy Chronister" <guychronister@outlook.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 21/43] anakron: switch to finalAttrs pattern
Date: Wed, 27 May 2026 14:53:13 +0000
Message-ID: <524874.patch.5722d34a76c7@nixpkgs.nixlore.dev>
In-Reply-To: <524874@nixpkgs.nixlore.dev>
References: <524874@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/524874/commits/5722d34a76c75cde68ebd0e7ad70cdce5d7ba55a
X-GitHub-Login: guylamar2006
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/by-name/an/anakron/package.nix | 8 ++++----
 1 file changed, 4 insertions(+), 4 deletions(-)

diff --git a/pkgs/by-name/an/anakron/package.nix b/pkgs/by-name/an/anakron/package.nix
index 6dc0b8e4c45f..a4510ac07549 100644
--- a/pkgs/by-name/an/anakron/package.nix
+++ b/pkgs/by-name/an/anakron/package.nix
@@ -5,12 +5,12 @@
   mkfontscale,
 }:
 
-stdenvNoCC.mkDerivation rec {
+stdenvNoCC.mkDerivation (finalAttrs: {
   pname = "anakron";
   version = "0.3.3";
 
   src = fetchzip {
-    url = "https://github.com/molarmanful/ANAKRON/releases/download/v${version}/ANAKRON-release_v${version}.zip";
+    url = "https://github.com/molarmanful/ANAKRON/releases/download/v${finalAttrs.version}/ANAKRON-release_v${finalAttrs.version}.zip";
     hash = "sha256-l4MA3OsMnqPIBWKx3ZO5XnxjE0gnIGyAtsZe2z/9zrw=";
   };
 
@@ -33,11 +33,11 @@ stdenvNoCC.mkDerivation rec {
   meta = {
     description = "Thicc retrofuturistic bitmap font made for the modern screen";
     homepage = "https://github.com/molarmanful/ANAKRON";
-    changelog = "https://github.com/molarmanful/ANAKRON/releases/tag/v${version}";
+    changelog = "https://github.com/molarmanful/ANAKRON/releases/tag/v${finalAttrs.version}";
     license = lib.licenses.ofl;
     platforms = lib.platforms.all;
     maintainers = with lib.maintainers; [
       ejiektpobehuk
     ];
   };
-}
+})
