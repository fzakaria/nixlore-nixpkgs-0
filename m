From: "Guy Chronister" <guychronister@outlook.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] anakron: migrate to finalAttrs
Date: Thu, 04 Jun 2026 16:22:00 +0000
Message-ID: <528023.patch.819bda225abb@nixpkgs.nixlore.dev>
In-Reply-To: <528023@nixpkgs.nixlore.dev>
References: <528023@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/528023/commits/819bda225abb4c6156d6bdc52ddaa82a3dff025e
X-GitHub-Login: guylamar2006
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Assisted-by: Cursor Composer 2.5
---
 pkgs/by-name/an/anakron/package.nix | 11 +++++++----
 1 file changed, 7 insertions(+), 4 deletions(-)

diff --git a/pkgs/by-name/an/anakron/package.nix b/pkgs/by-name/an/anakron/package.nix
index 6dc0b8e4c45f..2d794ab01103 100644
--- a/pkgs/by-name/an/anakron/package.nix
+++ b/pkgs/by-name/an/anakron/package.nix
@@ -5,12 +5,15 @@
   mkfontscale,
 }:
 
-stdenvNoCC.mkDerivation rec {
+stdenvNoCC.mkDerivation (finalAttrs: {
   pname = "anakron";
   version = "0.3.3";
 
+  strictDeps = true;
+  __structuredAttrs = true;
+
   src = fetchzip {
-    url = "https://github.com/molarmanful/ANAKRON/releases/download/v${version}/ANAKRON-release_v${version}.zip";
+    url = "https://github.com/molarmanful/ANAKRON/releases/download/v${finalAttrs.version}/ANAKRON-release_v${finalAttrs.version}.zip";
     hash = "sha256-l4MA3OsMnqPIBWKx3ZO5XnxjE0gnIGyAtsZe2z/9zrw=";
   };
 
@@ -33,11 +36,11 @@ stdenvNoCC.mkDerivation rec {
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
