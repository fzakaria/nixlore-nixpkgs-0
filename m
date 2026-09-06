From: "HigherOrderLogic" <73709188+HigherOrderLogic@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] inter: modernize
Date: Sun, 06 Sep 2026 11:18:13 +0000
Message-ID: <560495.patch.05ad43cfc57f@nixpkgs.nixlore.dev>
In-Reply-To: <560495@nixpkgs.nixlore.dev>
References: <560495@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/560495/commits/05ad43cfc57f847b172b2cde3c77357517b69f8b
X-GitHub-Login: HigherOrderLogic
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/by-name/in/inter/package.nix | 8 +++++---
 1 file changed, 5 insertions(+), 3 deletions(-)

diff --git a/pkgs/by-name/in/inter/package.nix b/pkgs/by-name/in/inter/package.nix
index 1378a93ff670..d633128504c1 100644
--- a/pkgs/by-name/in/inter/package.nix
+++ b/pkgs/by-name/in/inter/package.nix
@@ -4,12 +4,12 @@
   fetchzip,
   installFonts,
 }:
-stdenvNoCC.mkDerivation rec {
+stdenvNoCC.mkDerivation (finalAttrs: {
   pname = "inter";
   version = "4.1";
 
   src = fetchzip {
-    url = "https://github.com/rsms/inter/releases/download/v${version}/Inter-${version}.zip";
+    url = "https://github.com/rsms/inter/releases/download/v${finalAttrs.version}/Inter-${finalAttrs.version}.zip";
     stripRoot = false;
     hash = "sha256-5vdKKvHAeZi6igrfpbOdhZlDX2/5+UvzlnCQV6DdqoQ=";
   };
@@ -21,6 +21,8 @@ stdenvNoCC.mkDerivation rec {
 
   dontInstallWebfonts = true;
 
+  __structuredAttrs = true;
+
   meta = {
     homepage = "https://rsms.me/inter/";
     description = "Typeface specially designed for user interfaces";
@@ -28,4 +30,4 @@ stdenvNoCC.mkDerivation rec {
     platforms = lib.platforms.all;
     maintainers = with lib.maintainers; [ demize ];
   };
-}
+})
