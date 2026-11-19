From: "Pol Dellaiera" <pol.dellaiera@protonmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 15/37] php.extensions.memcached: use `finalAttrs` pattern
Date: Thu, 19 Nov 2026 17:43:34 +0000
Message-ID: <590531.patch.740cdbc67b47@nixpkgs.nixlore.dev>
In-Reply-To: <590531@nixpkgs.nixlore.dev>
References: <590531@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/590531/commits/740cdbc67b4764f65778a81059cee20c33ab7332
X-GitHub-Login: drupol
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/development/php-packages/memcached/default.nix | 6 +++---
 1 file changed, 3 insertions(+), 3 deletions(-)

diff --git a/pkgs/development/php-packages/memcached/default.nix b/pkgs/development/php-packages/memcached/default.nix
index 70f9746dce5c..ab0109f4e24f 100644
--- a/pkgs/development/php-packages/memcached/default.nix
+++ b/pkgs/development/php-packages/memcached/default.nix
@@ -9,14 +9,14 @@
   libmemcached,
 }:
 
-buildPecl rec {
+buildPecl (finalAttrs: {
   pname = "memcached";
   version = "3.4.0";
 
   src = fetchFromGitHub {
     owner = "php-memcached-dev";
     repo = "php-memcached";
-    tag = "v${version}";
+    tag = "v${finalAttrs.version}";
     hash = "sha256-sweEM4TVId+6ySffulmebZpz390dZXb+G3zFZvc45L8=";
   };
 
@@ -40,4 +40,4 @@ buildPecl rec {
     homepage = "https://github.com/php-memcached-dev/php-memcached";
     teams = [ lib.teams.php ];
   };
-}
+})
