From: "Malix - Alix Brunet" <alixbrunetcontact@gmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 7/8] lib.options: ensure submodule schemas always declare type object in optionToDoc
Date: Sun, 16 Aug 2026 16:11:01 +0000
Message-ID: <553364.patch.b51e2c217a24@nixpkgs.nixlore.dev>
In-Reply-To: <553364@nixpkgs.nixlore.dev>
References: <553364@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/553364/commits/b51e2c217a244dad56316a747230aeff75c9742c
X-GitHub-Login: Malix-Labs
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 lib/options.nix    |  6 +++++-
 lib/tests/misc.nix | 11 ++++++++++-
 2 files changed, 15 insertions(+), 2 deletions(-)

diff --git a/lib/options.nix b/lib/options.nix
index e32edc8ad106..0898b4fc6a87 100644
--- a/lib/options.nix
+++ b/lib/options.nix
@@ -901,7 +901,11 @@ rec {
                   true;
             in
             {
-              schema = (subDocs.schema or subDocs) // {
+              schema = {
+                type = "object";
+              }
+              // (subDocs.schema or subDocs)
+              // {
                 additionalProperties = freeform;
               };
               defs = (subDocs.defs or { }) // (if ffRes != null then ffRes.defs else { });
diff --git a/lib/tests/misc.nix b/lib/tests/misc.nix
index cf269728b7ac..b187217efb2c 100644
--- a/lib/tests/misc.nix
+++ b/lib/tests/misc.nix
@@ -3421,6 +3421,9 @@ runTests {
           options.nullStr = lib.mkOption {
             type = lib.types.nullOr lib.types.str;
           };
+          options.emptySub = lib.mkOption {
+            type = lib.types.submodule { };
+          };
         };
         options = (evalModules { modules = [ module ]; }).options;
         optionDoc = optionToDoc options;
@@ -3471,8 +3474,11 @@ runTests {
         freeformAdditionalType = optionDoc.properties.freeformSub.additionalProperties.type;
         freeformInnerType = optionDoc.properties.freeformSub.properties.inner.type;
         freeformRequired = optionDoc.properties.freeformSub.required;
+        freeformOpenSubType = optionDoc.properties.freeformOpenSub.type;
         freeformOpenAdditionalProps = optionDoc.properties.freeformOpenSub.additionalProperties;
         freeformNullOrType = optionDoc.properties.freeformNullOrSub.additionalProperties.type;
+        emptySubType = optionDoc.properties.emptySub.type;
+        emptySubAdditionalProps = optionDoc.properties.emptySub.additionalProperties;
 
         # Parity check: verify foldOptionSet preserves optionAttrSetToDocList traversal
         docListCount = length docList;
@@ -3513,10 +3519,13 @@ runTests {
       freeformAdditionalType = "string";
       freeformInnerType = "string";
       freeformRequired = [ "inner" ];
+      freeformOpenSubType = "object";
       freeformOpenAdditionalProps = true;
       freeformNullOrType = "integer";
+      emptySubType = "object";
+      emptySubAdditionalProps = false;
 
-      docListCount = 31;
+      docListCount = 36;
     };
   };
 
