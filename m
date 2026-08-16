From: "Malix - Alix Brunet" <alixbrunetcontact@gmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 2/8] lib.options: treat functionTo types as unconstrained schemas in optionToDoc
Date: Sun, 16 Aug 2026 16:10:56 +0000
Message-ID: <553364.patch.b0e80add0b03@nixpkgs.nixlore.dev>
In-Reply-To: <553364@nixpkgs.nixlore.dev>
References: <553364@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/553364/commits/b0e80add0b03e22c0d852fcceafc3ea5492c9c79
X-GitHub-Login: Malix-Labs
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 lib/options.nix    |  2 ++
 lib/tests/misc.nix | 10 +++++++++-
 2 files changed, 11 insertions(+), 1 deletion(-)

diff --git a/lib/options.nix b/lib/options.nix
index 2820e053fc22..2c0865c6d1ca 100644
--- a/lib/options.nix
+++ b/lib/options.nix
@@ -861,6 +861,8 @@ rec {
               defs = (subDocs.defs or { }) // (if ffRes != null then ffRes.defs else { });
               referenced = (subDocs.referenced or [ ]) ++ (if ffRes != null then ffRes.referenced else [ ]);
             }
+          else if name == "functionto" then
+            mkLeaf { }
           else if nested ? elemType then
             elemRes
           else
diff --git a/lib/tests/misc.nix b/lib/tests/misc.nix
index 58a40348c656..f6f93a91559c 100644
--- a/lib/tests/misc.nix
+++ b/lib/tests/misc.nix
@@ -3410,6 +3410,9 @@ runTests {
               freeformType = lib.types.attrs;
             };
           };
+          options.funcTest = lib.mkOption {
+            type = lib.types.functionTo lib.types.int;
+          };
         };
         options = (evalModules { modules = [ module ]; }).options;
         optionDoc = optionToDoc options;
@@ -3447,6 +3450,9 @@ runTests {
         attrTagDescription = optionDoc.properties.tagTest.description;
         attrTagSubOptionType = optionDoc.properties.tagTest.properties.tagA.type;
 
+        # Function type handling
+        funcTestHasNoType = !(optionDoc.properties.funcTest ? type);
+
         # Freeform submodule additionalProperties & required
         freeformAdditionalType = optionDoc.properties.freeformSub.additionalProperties.type;
         freeformInnerType = optionDoc.properties.freeformSub.properties.inner.type;
@@ -3479,12 +3485,14 @@ runTests {
       attrTagDescription = "AttrTag test option";
       attrTagSubOptionType = "boolean";
 
+      funcTestHasNoType = true;
+
       freeformAdditionalType = "string";
       freeformInnerType = "string";
       freeformRequired = [ "inner" ];
       freeformOpenAdditionalProps = true;
 
-      docListCount = 24;
+      docListCount = 25;
     };
   };
 
