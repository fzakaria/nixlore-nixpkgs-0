From: "Pol Dellaiera" <pol.dellaiera@protonmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 36/37] php.extensions.xdebug: use `finalAttrs` pattern
Date: Thu, 19 Nov 2026 17:43:55 +0000
Message-ID: <590531.patch.4b08b06cc50a@nixpkgs.nixlore.dev>
In-Reply-To: <590531@nixpkgs.nixlore.dev>
References: <590531@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/590531/commits/4b08b06cc50acddbcdf48e3c040d71f5f64df7e7
X-GitHub-Login: drupol
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/development/php-packages/xdebug/default.nix | 14 +++++---------
 1 file changed, 5 insertions(+), 9 deletions(-)

diff --git a/pkgs/development/php-packages/xdebug/default.nix b/pkgs/development/php-packages/xdebug/default.nix
index 914689368d5e..fa68ac5c37d5 100644
--- a/pkgs/development/php-packages/xdebug/default.nix
+++ b/pkgs/development/php-packages/xdebug/default.nix
@@ -5,18 +5,14 @@
   fetchFromGitHub,
 }:
 
-let
-  version = "3.5.3";
-in
-buildPecl {
-  inherit version;
-
+buildPecl (finalAttrs: {
   pname = "xdebug";
+  version = "3.5.3";
 
   src = fetchFromGitHub {
     owner = "xdebug";
     repo = "xdebug";
-    tag = version;
+    tag = finalAttrs.version;
     hash = "sha256-UrRQqnWEE0y8I4DTDWn21yGScG42+XaFFl6UjcJXbtM=";
   };
 
@@ -26,10 +22,10 @@ buildPecl {
 
   meta = {
     broken = lib.versionAtLeast php.version "8.6";
-    changelog = "https://github.com/xdebug/xdebug/releases/tag/${version}";
+    changelog = "https://github.com/xdebug/xdebug/releases/tag/${finalAttrs.version}";
     description = "Provides functions for function traces and profiling";
     homepage = "https://xdebug.org/";
     license = lib.licenses.php301;
     teams = [ lib.teams.php ];
   };
-}
+})
