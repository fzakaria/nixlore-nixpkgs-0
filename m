From: "Malix - Alix Brunet" <alixbrunetcontact@gmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 4/8] lib.options: support nullOr in submodule freeformType in optionToDoc
Date: Sun, 16 Aug 2026 16:10:58 +0000
Message-ID: <553364.patch.ea00cb12a94a@nixpkgs.nixlore.dev>
In-Reply-To: <553364@nixpkgs.nixlore.dev>
References: <553364@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/553364/commits/ea00cb12a94a5e229bc197bd412fa55ebb1fde41
X-GitHub-Login: Malix-Labs
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 lib/options.nix    | 15 ++++++++++++---
 lib/tests/misc.nix |  9 ++++++++-
 2 files changed, 20 insertions(+), 4 deletions(-)

diff --git a/lib/options.nix b/lib/options.nix
index 56b52e714ed3..a8d5a83387a9 100644
--- a/lib/options.nix
+++ b/lib/options.nix
@@ -861,11 +861,20 @@ rec {
             }
           else if name == "submodule" then
             let
-              ffRes =
-                if nested ? freeformType && nested.freeformType.nestedTypes ? elemType then
-                  typeToSchema' seen' nested.freeformType.nestedTypes.elemType { }
+              rawFf = nested.freeformType or null;
+              ffType =
+                if rawFf != null && (toLower (rawFf.name or "")) == "nullor" && rawFf.nestedTypes ? elemType then
+                  rawFf.nestedTypes.elemType
+                else
+                  rawFf;
+              ffElemType =
+                if
+                  ffType != null && hasInfix "attrsof" (toLower (ffType.name or "")) && ffType.nestedTypes ? elemType
+                then
+                  ffType.nestedTypes.elemType
                 else
                   null;
+              ffRes = if ffElemType != null then typeToSchema' seen' ffElemType { } else null;
               freeform =
                 if !nested ? freeformType then
                   false
diff --git a/lib/tests/misc.nix b/lib/tests/misc.nix
index 732f4782ba0d..f765da1e0e4e 100644
--- a/lib/tests/misc.nix
+++ b/lib/tests/misc.nix
@@ -3413,6 +3413,11 @@ runTests {
           options.funcTest = lib.mkOption {
             type = lib.types.functionTo lib.types.int;
           };
+          options.freeformNullOrSub = lib.mkOption {
+            type = lib.types.submodule {
+              freeformType = lib.types.nullOr (lib.types.attrsOf lib.types.int);
+            };
+          };
         };
         options = (evalModules { modules = [ module ]; }).options;
         optionDoc = optionToDoc options;
@@ -3461,6 +3466,7 @@ runTests {
         freeformInnerType = optionDoc.properties.freeformSub.properties.inner.type;
         freeformRequired = optionDoc.properties.freeformSub.required;
         freeformOpenAdditionalProps = optionDoc.properties.freeformOpenSub.additionalProperties;
+        freeformNullOrType = optionDoc.properties.freeformNullOrSub.additionalProperties.type;
 
         # Parity check: verify foldOptionSet preserves optionAttrSetToDocList traversal
         docListCount = length docList;
@@ -3497,8 +3503,9 @@ runTests {
       freeformInnerType = "string";
       freeformRequired = [ "inner" ];
       freeformOpenAdditionalProps = true;
+      freeformNullOrType = "integer";
 
-      docListCount = 25;
+      docListCount = 30;
     };
   };
 
