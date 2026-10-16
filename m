From: "Piotr Kwiecinski" <2151333+piotrkwiecinski@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] phpExtensions.tideways: 5.20.0 -> 5.47.0
Date: Fri, 16 Oct 2026 09:11:46 +0000
Message-ID: <574772.patch.330d44b07493@nixpkgs.nixlore.dev>
In-Reply-To: <574772@nixpkgs.nixlore.dev>
References: <574772@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/574772/commits/330d44b07493aa5ae3d16e98e46448cdce619281
X-GitHub-Login: piotrkwiecinski
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/development/php-packages/tideways/default.nix | 11 +++++++----
 1 file changed, 7 insertions(+), 4 deletions(-)

diff --git a/pkgs/development/php-packages/tideways/default.nix b/pkgs/development/php-packages/tideways/default.nix
index 0cf95d40d697..0cb3d7eeb65e 100644
--- a/pkgs/development/php-packages/tideways/default.nix
+++ b/pkgs/development/php-packages/tideways/default.nix
@@ -17,13 +17,16 @@ let
       "8.1" = "tideways-php-8.1.so";
       "8.2" = "tideways-php-8.2.so";
       "8.3" = "tideways-php-8.3.so";
+      "8.4" = "tideways-php-8.4.so";
+      "8.5" = "tideways-php-8.5.so";
+      "8.6" = "tideways-php-8.6.so";
     }
     .${lib.versions.majorMinor php.version} or (throw "Unsupported PHP version.");
 in
 stdenvNoCC.mkDerivation (finalAttrs: {
   pname = "tideways-php";
   extensionName = "tideways";
-  version = "5.20.0";
+  version = "5.47.0";
 
   src =
     finalAttrs.passthru.sources.${stdenvNoCC.hostPlatform.system}
@@ -43,15 +46,15 @@ stdenvNoCC.mkDerivation (finalAttrs: {
     sources = {
       "x86_64-linux" = fetchurl {
         url = "https://s3-eu-west-1.amazonaws.com/tideways/extension/${finalAttrs.version}/tideways-php-${finalAttrs.version}-x86_64.tar.gz";
-        hash = "sha256-uAmsmz+4tsCGw4jlzyZbUNjuzBU/HcIDWrHCC+0t4Xw=";
+        hash = "sha256-7kp6cXpbT9VEZPHY2Zg9oqeggjaojDayprE742yqUpw=";
       };
       "aarch64-linux" = fetchurl {
         url = "https://s3-eu-west-1.amazonaws.com/tideways/extension/${finalAttrs.version}/tideways-php-${finalAttrs.version}-arm64.tar.gz";
-        hash = "sha256-gPhr32G6h/U1uR/aaeIWpOaDV9HF8EbQF7p1kJ5SDis=";
+        hash = "sha256-HtqZcPc4j/A91bKzqEq1y/V4V9a/oqiM4x1eIkkRUlU=";
       };
       "aarch64-darwin" = fetchurl {
         url = "https://s3-eu-west-1.amazonaws.com/tideways/extension/${finalAttrs.version}/tideways-php-${finalAttrs.version}-macos-arm.tar.gz";
-        hash = "sha256-VfgX1SNYKoFR290gRoRXfD5CoLhDPkK+3+4o13P1kiM=";
+        hash = "sha256-bfwJTHZgVKlJHjeg8xIr1kd1HbzXbYtPfqhyIvkvW9Q=";
       };
     };
 
