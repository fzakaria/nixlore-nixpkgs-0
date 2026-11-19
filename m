From: "Pol Dellaiera" <pol.dellaiera@protonmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 12/37] php.extensions.luasandbox: use `finalAttrs` pattern
Date: Thu, 19 Nov 2026 17:43:31 +0000
Message-ID: <590531.patch.3ee1fdf9ba23@nixpkgs.nixlore.dev>
In-Reply-To: <590531@nixpkgs.nixlore.dev>
References: <590531@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/590531/commits/3ee1fdf9ba230fa895e31594cc6cf15bb0dfb227
X-GitHub-Login: drupol
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/development/php-packages/luasandbox/default.nix | 6 +++---
 1 file changed, 3 insertions(+), 3 deletions(-)

diff --git a/pkgs/development/php-packages/luasandbox/default.nix b/pkgs/development/php-packages/luasandbox/default.nix
index 16723103d88d..3f4b9357c04f 100644
--- a/pkgs/development/php-packages/luasandbox/default.nix
+++ b/pkgs/development/php-packages/luasandbox/default.nix
@@ -7,14 +7,14 @@
   lua51Packages,
 }:
 
-buildPecl rec {
+buildPecl (finalAttrs: {
   pname = "luasandbox";
   version = "4.1.4";
 
   src = fetchFromGitHub {
     owner = "wikimedia";
     repo = "mediawiki-php-luasandbox";
-    tag = version;
+    tag = finalAttrs.version;
     hash = "sha256-9P+222eKSKRHkq+IydYf14k2azUJWByHX0we4IdAKkI=";
   };
 
@@ -29,4 +29,4 @@ buildPecl rec {
     maintainers = with lib.maintainers; [ georgyo ];
     platforms = lib.platforms.linux;
   };
-}
+})
