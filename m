From: "Pol Dellaiera" <pol.dellaiera@protonmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 24/37] php.extensions.phalcon: use `finalAttrs` pattern
Date: Thu, 19 Nov 2026 17:43:43 +0000
Message-ID: <590531.patch.91df17dab9c6@nixpkgs.nixlore.dev>
In-Reply-To: <590531@nixpkgs.nixlore.dev>
References: <590531@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/590531/commits/91df17dab9c64b1f2302e337704cec3d5b76d4b8
X-GitHub-Login: drupol
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/development/php-packages/phalcon/default.nix | 8 ++++----
 1 file changed, 4 insertions(+), 4 deletions(-)

diff --git a/pkgs/development/php-packages/phalcon/default.nix b/pkgs/development/php-packages/phalcon/default.nix
index 6ed72adfaee6..9321ee9069ce 100644
--- a/pkgs/development/php-packages/phalcon/default.nix
+++ b/pkgs/development/php-packages/phalcon/default.nix
@@ -7,14 +7,14 @@
   pkg-config,
 }:
 
-buildPecl rec {
+buildPecl (finalAttrs: {
   pname = "phalcon";
   version = "5.23.0";
 
   src = fetchFromGitHub {
     owner = "phalcon";
     repo = "cphalcon";
-    tag = "v${version}";
+    tag = "v${finalAttrs.version}";
     hash = "sha256-Eh52Hnf6GB4T3a68lqWQTDAQ+WAEWEPrQn0eh3XKZxI=";
   };
 
@@ -30,7 +30,7 @@ buildPecl rec {
   nativeBuildInputs = [ pkg-config ];
   buildInputs = [ pcre2 ];
 
-  sourceRoot = "${src.name}/build/phalcon";
+  sourceRoot = "${finalAttrs.src.name}/build/phalcon";
 
   meta = {
     description = "Phalcon is a full stack PHP framework offering low resource consumption and high performance";
@@ -40,4 +40,4 @@ buildPecl rec {
     teams = [ lib.teams.php ];
     broken = lib.versionAtLeast php.version "8.5";
   };
-}
+})
