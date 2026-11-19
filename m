From: "Pol Dellaiera" <pol.dellaiera@protonmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 34/37] php.extensions.vld: use `finalAttrs` pattern
Date: Thu, 19 Nov 2026 17:43:53 +0000
Message-ID: <590531.patch.790aa2a0853f@nixpkgs.nixlore.dev>
In-Reply-To: <590531@nixpkgs.nixlore.dev>
References: <590531@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/590531/commits/790aa2a0853f60fade0e96ab21daee7ebf0f9f2e
X-GitHub-Login: drupol
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/development/php-packages/vld/default.nix | 11 ++++-------
 1 file changed, 4 insertions(+), 7 deletions(-)

diff --git a/pkgs/development/php-packages/vld/default.nix b/pkgs/development/php-packages/vld/default.nix
index 5b120f95f2aa..9a215abe3c36 100644
--- a/pkgs/development/php-packages/vld/default.nix
+++ b/pkgs/development/php-packages/vld/default.nix
@@ -6,17 +6,14 @@
   php,
 }:
 
-let
-  version = "0.19.1";
-in
-buildPecl {
+buildPecl (finalAttrs: {
   pname = "vld";
-  inherit version;
+  version = "0.19.1";
 
   src = fetchFromGitHub {
     owner = "derickr";
     repo = "vld";
-    tag = version;
+    tag = finalAttrs.version;
     hash = "sha256-fNmDH5jUwwYYgIpDSvb+NVcg+q97QzKCcx1uaMBwDrs=";
   };
 
@@ -32,4 +29,4 @@ buildPecl {
     maintainers = [ ];
     broken = lib.versionOlder php.version "8.2";
   };
-}
+})
