From: "Pol Dellaiera" <pol.dellaiera@protonmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 07/37] php.extensions.decimal: use `finalAttrs` pattern
Date: Thu, 19 Nov 2026 17:43:26 +0000
Message-ID: <590531.patch.c32049919dee@nixpkgs.nixlore.dev>
In-Reply-To: <590531@nixpkgs.nixlore.dev>
References: <590531@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/590531/commits/c32049919dee4669dd9cc7bcc85b3365b334c1d2
X-GitHub-Login: drupol
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/development/php-packages/decimal/default.nix | 12 +++++-------
 1 file changed, 5 insertions(+), 7 deletions(-)

diff --git a/pkgs/development/php-packages/decimal/default.nix b/pkgs/development/php-packages/decimal/default.nix
index 09955bf0720d..b825b399c8bc 100644
--- a/pkgs/development/php-packages/decimal/default.nix
+++ b/pkgs/development/php-packages/decimal/default.nix
@@ -4,13 +4,11 @@
   mpdecimal,
   php,
 }:
-let
-  version = "2.0.1";
-in
-buildPecl {
+
+buildPecl (finalAttrs: {
   pname = "decimal";
+  version = "2.0.1";
 
-  version = version;
   hash = "sha256-Am4w9xAW0l8mf5s4q4CpS+1HeeBen/X0jZsIvxwY0gQ=";
 
   # The source is a PECL tarball and PECL lacks releases that GitHub tags have (2.0.2)
@@ -23,8 +21,8 @@ buildPecl {
     broken = lib.versionAtLeast php.version "8.6";
     description = "Arbitrary-precision decimal arithmetic for PHP";
     homepage = "https://php-decimal.github.io";
-    changelog = "https://pecl.php.net/package-changelog.php?package=decimal&release=${version}";
+    changelog = "https://pecl.php.net/package-changelog.php?package=decimal&release=${finalAttrs.version}";
     license = lib.licenses.mit;
     teams = [ lib.teams.php ];
   };
-}
+})
