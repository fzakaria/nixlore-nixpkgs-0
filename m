From: "Pol Dellaiera" <pol.dellaiera@protonmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 03/37] php.extensions.apcu: use `finalAttrs` pattern
Date: Thu, 19 Nov 2026 17:43:22 +0000
Message-ID: <590531.patch.320ec0a23260@nixpkgs.nixlore.dev>
In-Reply-To: <590531@nixpkgs.nixlore.dev>
References: <590531@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/590531/commits/320ec0a23260bbb0d14612a0ebff2c4487789572
X-GitHub-Login: drupol
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/development/php-packages/apcu/default.nix | 13 +++++--------
 1 file changed, 5 insertions(+), 8 deletions(-)

diff --git a/pkgs/development/php-packages/apcu/default.nix b/pkgs/development/php-packages/apcu/default.nix
index 246722449cf2..3c1cb8881cc4 100644
--- a/pkgs/development/php-packages/apcu/default.nix
+++ b/pkgs/development/php-packages/apcu/default.nix
@@ -6,17 +6,14 @@
   fetchpatch,
 }:
 
-let
-  version = "5.1.28";
-in
-buildPecl {
-  inherit version;
+buildPecl (finalAttrs: {
   pname = "apcu";
+  version = "5.1.28";
 
   src = fetchFromGitHub {
     owner = "krakjoe";
     repo = "apcu";
-    tag = "v${version}";
+    tag = "v${finalAttrs.version}";
     hash = "sha256-L8bGSPUuBsZXsJdeY6cVA0DvI2+0wEbNHH6IcfT+cFU=";
   };
 
@@ -52,10 +49,10 @@ buildPecl {
   __darwinAllowLocalNetworking = true;
 
   meta = {
-    changelog = "https://github.com/krakjoe/apcu/releases/tag/v${version}";
+    changelog = "https://github.com/krakjoe/apcu/releases/tag/v${finalAttrs.version}";
     description = "Userland cache for PHP";
     homepage = "https://pecl.php.net/package/APCu";
     license = lib.licenses.php301;
     teams = [ lib.teams.php ];
   };
-}
+})
