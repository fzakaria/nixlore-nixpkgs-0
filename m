From: "Malix - Alix Brunet" <alixbrunetcontact@gmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 6/8] lib.options: simplify nullOr primitive schemas to list types in optionToDoc
Date: Sun, 16 Aug 2026 16:11:00 +0000
Message-ID: <553364.patch.e784b3db91d4@nixpkgs.nixlore.dev>
In-Reply-To: <553364@nixpkgs.nixlore.dev>
References: <553364@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/553364/commits/e784b3db91d40146213af748bf368a65865ae798
X-GitHub-Login: Malix-Labs
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 lib/options.nix    | 22 +++++++++++++++++++---
 lib/tests/misc.nix | 13 ++++++++++++-
 2 files changed, 31 insertions(+), 4 deletions(-)

diff --git a/lib/options.nix b/lib/options.nix
index 4daa2ef97ed4..e32edc8ad106 100644
--- a/lib/options.nix
+++ b/lib/options.nix
@@ -806,10 +806,26 @@ rec {
               }
             )
           else if name == "nullor" then
-            combineAnyOf [
-              (mkLeaf { type = "null"; })
+            if
+              elemRes.schema ? type
+              && isString elemRes.schema.type
+              && !elemRes.schema ? properties
+              && !elemRes.schema ? items
+            then
               elemRes
-            ]
+              // {
+                schema = elemRes.schema // {
+                  type = [
+                    elemRes.schema.type
+                    "null"
+                  ];
+                };
+              }
+            else
+              combineAnyOf [
+                (mkLeaf { type = "null"; })
+                elemRes
+              ]
           else if name == "either" then
             combineAnyOf [
               (typeToSchema' seen' nested.left { })
diff --git a/lib/tests/misc.nix b/lib/tests/misc.nix
index e79841ae2f7c..cf269728b7ac 100644
--- a/lib/tests/misc.nix
+++ b/lib/tests/misc.nix
@@ -3418,6 +3418,9 @@ runTests {
               freeformType = lib.types.nullOr (lib.types.attrsOf lib.types.int);
             };
           };
+          options.nullStr = lib.mkOption {
+            type = lib.types.nullOr lib.types.str;
+          };
         };
         options = (evalModules { modules = [ module ]; }).options;
         optionDoc = optionToDoc options;
@@ -3461,6 +3464,9 @@ runTests {
         # Function type handling
         funcTestHasNoType = !(optionDoc.properties.funcTest ? type);
 
+        # NullOr primitive handling
+        nullStrType = optionDoc.properties.nullStr.type;
+
         # Freeform submodule additionalProperties & required
         freeformAdditionalType = optionDoc.properties.freeformSub.additionalProperties.type;
         freeformInnerType = optionDoc.properties.freeformSub.properties.inner.type;
@@ -3499,13 +3505,18 @@ runTests {
 
       funcTestHasNoType = true;
 
+      nullStrType = [
+        "string"
+        "null"
+      ];
+
       freeformAdditionalType = "string";
       freeformInnerType = "string";
       freeformRequired = [ "inner" ];
       freeformOpenAdditionalProps = true;
       freeformNullOrType = "integer";
 
-      docListCount = 30;
+      docListCount = 31;
     };
   };
 
