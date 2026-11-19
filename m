From: "Pol Dellaiera" <pol.dellaiera@protonmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 27/37] php.extensions.redis: use `finalAttrs` pattern
Date: Thu, 19 Nov 2026 17:43:46 +0000
Message-ID: <590531.patch.683fe17af7f1@nixpkgs.nixlore.dev>
In-Reply-To: <590531@nixpkgs.nixlore.dev>
References: <590531@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/590531/commits/683fe17af7f1048329a8f630d78185a6a70e9bc3
X-GitHub-Login: drupol
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/development/php-packages/redis/default.nix | 13 +++++--------
 1 file changed, 5 insertions(+), 8 deletions(-)

diff --git a/pkgs/development/php-packages/redis/default.nix b/pkgs/development/php-packages/redis/default.nix
index b7de30bfa4b7..901a8ea0b853 100644
--- a/pkgs/development/php-packages/redis/default.nix
+++ b/pkgs/development/php-packages/redis/default.nix
@@ -5,17 +5,14 @@
   fetchFromGitHub,
 }:
 
-let
-  version = "6.3.0";
-in
-buildPecl {
-  inherit version;
+buildPecl (finalAttrs: {
   pname = "redis";
+  version = "6.3.0";
 
   src = fetchFromGitHub {
     repo = "phpredis";
     owner = "phpredis";
-    tag = version;
+    tag = finalAttrs.version;
     hash = "sha256-mdphyUG4OUc1PBEA5Ub1X9afFDMJ5+HoXH4WnmeAKpE=";
   };
 
@@ -23,10 +20,10 @@ buildPecl {
 
   meta = {
     broken = lib.versionAtLeast php.version "8.6";
-    changelog = "https://github.com/phpredis/phpredis/releases/tag/${version}";
+    changelog = "https://github.com/phpredis/phpredis/releases/tag/${finalAttrs.version}";
     description = "PHP extension for interfacing with Redis";
     license = lib.licenses.php301;
     homepage = "https://github.com/phpredis/phpredis/";
     teams = [ lib.teams.php ];
   };
-}
+})
