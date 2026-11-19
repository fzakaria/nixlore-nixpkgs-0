From: "Pol Dellaiera" <pol.dellaiera@protonmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 08/37] php.extensions.ds: use `finalAttrs` pattern
Date: Thu, 19 Nov 2026 17:43:27 +0000
Message-ID: <590531.patch.9463764b453e@nixpkgs.nixlore.dev>
In-Reply-To: <590531@nixpkgs.nixlore.dev>
References: <590531@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/590531/commits/9463764b453ea8eae505c23ebf209bc991c1d76a
X-GitHub-Login: drupol
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/development/php-packages/ds/default.nix | 11 ++++-------
 1 file changed, 4 insertions(+), 7 deletions(-)

diff --git a/pkgs/development/php-packages/ds/default.nix b/pkgs/development/php-packages/ds/default.nix
index c22d17b1e12f..138a96a85d08 100644
--- a/pkgs/development/php-packages/ds/default.nix
+++ b/pkgs/development/php-packages/ds/default.nix
@@ -6,17 +6,14 @@
   fetchFromGitHub,
 }:
 
-let
+buildPecl (finalAttrs: {
   version = "2.0.0";
-in
-buildPecl {
-  inherit version;
   pname = "ds";
 
   src = fetchFromGitHub {
     owner = "php-ds";
     repo = "ext-ds";
-    tag = "v${version}";
+    tag = "v${finalAttrs.version}";
     hash = "sha256-QWBxjt3rzD3m3y2ScbYvtZnjPUYsd3uMMQOFY/RQ3Io=";
   };
 
@@ -24,10 +21,10 @@ buildPecl {
 
   meta = {
     broken = lib.versionAtLeast php.version "8.6";
-    changelog = "https://github.com/php-ds/ext-ds/releases/tag/v${version}";
+    changelog = "https://github.com/php-ds/ext-ds/releases/tag/v${finalAttrs.version}";
     description = "Extension providing efficient data structures for PHP";
     license = lib.licenses.mit;
     homepage = "https://github.com/php-ds/ext-ds";
     teams = [ lib.teams.php ];
   };
-}
+})
