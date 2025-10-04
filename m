From: "Maximilian Bosch" <maximilian@mbosch.me>
To: nixpkgs@nixlore.dev
Subject: [PATCH 081/100] nixos/dokuwiki: use php 8.4
Date: Sat, 04 Oct 2025 14:59:14 +0000
Message-ID: <448555.patch.3d04c5aaa818@nixpkgs.nixlore.dev>
In-Reply-To: <448555@nixpkgs.nixlore.dev>
References: <448555@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/448555/commits/3d04c5aaa818c6d32f9e7b09e14a93c70c4774f6
X-GitHub-Login: dramforever
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

PHP 8.1 needs to be removed since it'll be EOLed by the end of the year.
---
 nixos/modules/services/web-apps/dokuwiki.nix | 5 ++---
 1 file changed, 2 insertions(+), 3 deletions(-)

diff --git a/nixos/modules/services/web-apps/dokuwiki.nix b/nixos/modules/services/web-apps/dokuwiki.nix
index 68cbdc851f46..74c2b2a5a15c 100644
--- a/nixos/modules/services/web-apps/dokuwiki.nix
+++ b/nixos/modules/services/web-apps/dokuwiki.nix
@@ -56,7 +56,7 @@ let
     pkgs.writeTextFile {
       inherit name;
       text = "<?php\n${text}";
-      checkPhase = "${pkgs.php81}/bin/php --syntax-check $target";
+      checkPhase = "${pkgs.php84}/bin/php --syntax-check $target";
     };
 
   mkPhpValue =
@@ -368,8 +368,7 @@ let
         };
 
         phpPackage = mkPackageOption pkgs "php" {
-          default = "php81";
-          example = "php82";
+          default = "php84";
         };
 
         phpOptions = mkOption {
