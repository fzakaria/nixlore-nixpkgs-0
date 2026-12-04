From: "Piotr Kwiecinski" <2151333+piotrkwiecinski@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] phpExtensions.excimer: 1.2.6 -> 1.2.8
Date: Fri, 04 Dec 2026 15:49:58 +0000
Message-ID: <597548.patch.8a0f25d93aac@nixpkgs.nixlore.dev>
In-Reply-To: <597548@nixpkgs.nixlore.dev>
References: <597548@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/597548/commits/8a0f25d93aac86c516faa205373a977b61188971
X-GitHub-Login: nixpkgs-ci
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

(cherry picked from commit 166933e7e8fa9b72011379b8e668495f81ae30a5)
---
 pkgs/development/php-packages/excimer/default.nix | 8 +++-----
 1 file changed, 3 insertions(+), 5 deletions(-)

diff --git a/pkgs/development/php-packages/excimer/default.nix b/pkgs/development/php-packages/excimer/default.nix
index 57f0a16bba4b..734c04c079f5 100644
--- a/pkgs/development/php-packages/excimer/default.nix
+++ b/pkgs/development/php-packages/excimer/default.nix
@@ -1,24 +1,22 @@
 {
   buildPecl,
   lib,
-  php,
   fetchFromGitHub,
 }:
 
 buildPecl (finalAttrs: {
-  version = "1.2.6";
+  version = "1.2.8";
   pname = "excimer";
 
   src = fetchFromGitHub {
     owner = "wikimedia";
     repo = "mediawiki-php-excimer";
     tag = finalAttrs.version;
-    hash = "sha256-LnmhItq7OpxXXE6EnTOXZVdfo+MTa2Ud9j16rs8dTBo=";
+    hash = "sha256-+s7zKwxHkKSnoDpdIAGpjSR+7pZ5s27bSso67ZdxzxU=";
   };
 
   meta = {
-    broken = lib.versionAtLeast php.version "8.6";
-    changelog = "https://pecl.php.net/package-changelog.php?package=excimer&release=${finalAttrs.version}";
+    changelog = "https://github.com/wikimedia/mediawiki-php-excimer/blob/${finalAttrs.version}/HISTORY.md";
     description = "PHP extension that provides an interrupting timer and a low-overhead sampling profiler";
     license = lib.licenses.asl20;
     homepage = "https://mediawiki.org/wiki/Excimer";
