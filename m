From: "Sigmanificient" <edhyjox@gmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] jsonSchemaCatalogs.tests: hide from search
Date: Sat, 28 Nov 2026 23:42:17 +0000
Message-ID: <594789.patch.53ee3c751080@nixpkgs.nixlore.dev>
In-Reply-To: <594789@nixpkgs.nixlore.dev>
References: <594789@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/594789/commits/53ee3c751080e152ae7692abcecefd1710a7315a
X-GitHub-Login: Sigmanificient
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/data/json-schema/tests.nix | 4 ++--
 1 file changed, 2 insertions(+), 2 deletions(-)

diff --git a/pkgs/data/json-schema/tests.nix b/pkgs/data/json-schema/tests.nix
index 4929c9cf9cf5..995dbb9dae4d 100644
--- a/pkgs/data/json-schema/tests.nix
+++ b/pkgs/data/json-schema/tests.nix
@@ -1,11 +1,11 @@
 {
   json-schema,
-  lib,
+  recurseIntoAttrsWith,
   json-schema-catalog-rs,
   runCommand,
 }:
 
-lib.recurseIntoAttrs {
+recurseIntoAttrsWith { search = false; } {
   test-with-json-schema-catalog-rs =
     runCommand "json-schema-catalogs-integration-test"
       {
