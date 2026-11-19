From: "Pol Dellaiera" <pol.dellaiera@protonmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 31/37] php.extensions.swoole: use `finalAttrs` pattern
Date: Thu, 19 Nov 2026 17:43:50 +0000
Message-ID: <590531.patch.76c44b83ed62@nixpkgs.nixlore.dev>
In-Reply-To: <590531@nixpkgs.nixlore.dev>
References: <590531@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/590531/commits/76c44b83ed620a77392278439bbdc37c8b963f76
X-GitHub-Login: drupol
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/development/php-packages/swoole/default.nix | 13 +++++--------
 1 file changed, 5 insertions(+), 8 deletions(-)

diff --git a/pkgs/development/php-packages/swoole/default.nix b/pkgs/development/php-packages/swoole/default.nix
index 595dd33e8312..573f99fd9e9f 100644
--- a/pkgs/development/php-packages/swoole/default.nix
+++ b/pkgs/development/php-packages/swoole/default.nix
@@ -10,17 +10,14 @@
   fetchFromGitHub,
 }:
 
-let
-  version = "6.2.3";
-in
-buildPecl {
-  inherit version;
+buildPecl (finalAttrs: {
   pname = "swoole";
+  version = "6.2.3";
 
   src = fetchFromGitHub {
     owner = "swoole";
     repo = "swoole-src";
-    tag = "v${version}";
+    tag = "v${finalAttrs.version}";
     hash = "sha256-VAtFR90bnS0ipta/BSOmmcEGTB+rzIQ83hm4lmrPJVI=";
   };
 
@@ -43,11 +40,11 @@ buildPecl {
   doCheck = false;
 
   meta = {
-    changelog = "https://github.com/swoole/swoole-src/releases/tag/v${version}";
+    changelog = "https://github.com/swoole/swoole-src/releases/tag/v${finalAttrs.version}";
     description = "Coroutine-based concurrency library for PHP";
     homepage = "https://www.swoole.com";
     license = lib.licenses.asl20;
     teams = [ lib.teams.php ];
     broken = lib.versionAtLeast php.version "8.5";
   };
-}
+})
