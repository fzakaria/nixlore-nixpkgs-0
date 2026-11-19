From: "Pol Dellaiera" <pol.dellaiera@protonmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 10/37] php.extensions.gnupg: use `finalattrs` pattern
Date: Thu, 19 Nov 2026 17:43:29 +0000
Message-ID: <590531.patch.f468e4427a58@nixpkgs.nixlore.dev>
In-Reply-To: <590531@nixpkgs.nixlore.dev>
References: <590531@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/590531/commits/f468e4427a587d1f2152928e4510e9c4f90eaacb
X-GitHub-Login: drupol
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/development/php-packages/gnupg/default.nix | 11 ++++-------
 1 file changed, 4 insertions(+), 7 deletions(-)

diff --git a/pkgs/development/php-packages/gnupg/default.nix b/pkgs/development/php-packages/gnupg/default.nix
index 4843214d7c97..8e2e88ae211a 100644
--- a/pkgs/development/php-packages/gnupg/default.nix
+++ b/pkgs/development/php-packages/gnupg/default.nix
@@ -9,17 +9,14 @@
   fetchpatch,
 }:
 
-let
+buildPecl (finalAttrs: {
   version = "1.5.4";
-in
-buildPecl {
-  inherit version;
   pname = "gnupg";
 
   src = fetchFromGitHub {
     owner = "php-gnupg";
     repo = "php-gnupg";
-    tag = "gnupg-${version}";
+    tag = "gnupg-${finalAttrs.version}";
     fetchSubmodules = true;
     hash = "sha256-g9w0v9qc/Q5qjB9/ekZyheQ1ClIEqMEoBc32nGWhXYA=";
   };
@@ -65,7 +62,7 @@ buildPecl {
   doCheck = true;
 
   meta = {
-    changelog = "https://github.com/php-gnupg/php-gnupg/releases/tag/gnupg-${version}";
+    changelog = "https://github.com/php-gnupg/php-gnupg/releases/tag/gnupg-${finalAttrs.version}";
     broken = lib.versionAtLeast php.version "8.6";
     description = "PHP wrapper for GpgME library that provides access to GnuPG";
     license = lib.licenses.bsd3;
@@ -73,4 +70,4 @@ buildPecl {
     maintainers = with lib.maintainers; [ taikx4 ];
     teams = [ lib.teams.php ];
   };
-}
+})
