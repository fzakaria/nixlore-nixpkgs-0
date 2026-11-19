From: "Pol Dellaiera" <pol.dellaiera@protonmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 05/37] php.extensions.couchbase: use `finalAttrs` pattern
Date: Thu, 19 Nov 2026 17:43:24 +0000
Message-ID: <590531.patch.546c34463ddd@nixpkgs.nixlore.dev>
In-Reply-To: <590531@nixpkgs.nixlore.dev>
References: <590531@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/590531/commits/546c34463ddd8c8dc60542d74f3f6c287fc8a918
X-GitHub-Login: drupol
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/development/php-packages/couchbase/default.nix | 12 +++++-------
 1 file changed, 5 insertions(+), 7 deletions(-)

diff --git a/pkgs/development/php-packages/couchbase/default.nix b/pkgs/development/php-packages/couchbase/default.nix
index 98aecc75128a..f86eaa585d72 100644
--- a/pkgs/development/php-packages/couchbase/default.nix
+++ b/pkgs/development/php-packages/couchbase/default.nix
@@ -7,17 +7,15 @@
   replaceVars,
   php,
 }:
-let
+
+buildPecl (finalAttrs: {
   pname = "couchbase";
   version = "3.2.2";
-in
-buildPecl {
-  inherit pname version;
 
   src = fetchFromGitHub {
     owner = "couchbase";
     repo = "php-couchbase";
-    tag = "v${version}";
+    tag = "v${finalAttrs.version}";
     hash = "sha256-JpzLR4NcyShl2VTivj+15iAsTTsZmdMIdZYc3dLCbIA=";
   };
 
@@ -35,11 +33,11 @@ buildPecl {
   ];
 
   meta = {
-    changelog = "https://github.com/couchbase/php-couchbase/releases/tag/v${version}";
+    changelog = "https://github.com/couchbase/php-couchbase/releases/tag/v${finalAttrs.version}";
     description = "Couchbase Server PHP extension";
     license = lib.licenses.asl20;
     homepage = "https://docs.couchbase.com/php-sdk/current/project-docs/sdk-release-notes.html";
     teams = [ lib.teams.php ];
     broken = lib.versionAtLeast php.version "8.3";
   };
-}
+})
