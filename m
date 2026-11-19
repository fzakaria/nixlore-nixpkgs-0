From: "Pol Dellaiera" <pol.dellaiera@protonmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 28/37] php.extensions.snuffleupagus: use `finalAttrs` pattern
Date: Thu, 19 Nov 2026 17:43:47 +0000
Message-ID: <590531.patch.58130384464e@nixpkgs.nixlore.dev>
In-Reply-To: <590531@nixpkgs.nixlore.dev>
References: <590531@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/590531/commits/58130384464ebcf3d19e5bc261cad971f023b036
X-GitHub-Login: drupol
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/development/php-packages/snuffleupagus/default.nix | 8 ++++----
 1 file changed, 4 insertions(+), 4 deletions(-)

diff --git a/pkgs/development/php-packages/snuffleupagus/default.nix b/pkgs/development/php-packages/snuffleupagus/default.nix
index 3e00a6b2509a..9fc131c92ec6 100644
--- a/pkgs/development/php-packages/snuffleupagus/default.nix
+++ b/pkgs/development/php-packages/snuffleupagus/default.nix
@@ -8,14 +8,14 @@
   pcre2,
 }:
 
-buildPecl rec {
+buildPecl (finalAttrs: {
   pname = "snuffleupagus";
   version = "0.14.0";
 
   src = fetchFromGitHub {
     owner = "jvoisin";
     repo = "snuffleupagus";
-    tag = "v${version}";
+    tag = "v${finalAttrs.version}";
     hash = "sha256-pSLJsAi6Ex5E8ZeNuIlXSFutBbBMmvYdUzosFNSzqfg=";
   };
 
@@ -28,7 +28,7 @@ buildPecl rec {
 
   internalDeps = with php.extensions; [ session ];
 
-  sourceRoot = "${src.name}/src";
+  sourceRoot = "${finalAttrs.src.name}/src";
 
   configureFlags = [ "--enable-snuffleupagus" ];
 
@@ -44,4 +44,4 @@ buildPecl rec {
     maintainers = [ lib.maintainers.zupo ];
     teams = [ lib.teams.php ];
   };
-}
+})
