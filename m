From: "Malix - Alix Brunet" <alixbrunetcontact@gmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 3/8] lib.options: reconcile attrTag sub-options using oneOf in optionToDoc
Date: Sun, 16 Aug 2026 16:10:57 +0000
Message-ID: <553364.patch.4c6e74be2eb9@nixpkgs.nixlore.dev>
In-Reply-To: <553364@nixpkgs.nixlore.dev>
References: <553364@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/553364/commits/4c6e74be2eb9284d81f1ee42938b19bccef86dfe
X-GitHub-Login: Malix-Labs
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 lib/options.nix    | 20 ++++++++++++++++++++
 lib/tests/misc.nix | 10 ++++++++--
 2 files changed, 28 insertions(+), 2 deletions(-)

diff --git a/lib/options.nix b/lib/options.nix
index 2c0865c6d1ca..56b52e714ed3 100644
--- a/lib/options.nix
+++ b/lib/options.nix
@@ -34,6 +34,7 @@ let
     attrValues
     catAttrs
     foldlAttrs
+    mapAttrsToList
     optionalAttrs
     showAttrPath
     ;
@@ -839,6 +840,25 @@ rec {
               type = "object";
               additionalProperties = true;
             }
+          else if name == "attrtag" then
+            let
+              props = (subDocs.schema or subDocs).properties or { };
+              choices = mapAttrsToList (tagName: tagSchema: {
+                type = "object";
+                properties = {
+                  ${tagName} = tagSchema;
+                };
+                required = [ tagName ];
+                additionalProperties = false;
+              }) props;
+            in
+            {
+              schema = {
+                oneOf = choices;
+              };
+              defs = subDocs.defs or { };
+              referenced = subDocs.referenced or [ ];
+            }
           else if name == "submodule" then
             let
               ffRes =
diff --git a/lib/tests/misc.nix b/lib/tests/misc.nix
index f6f93a91559c..732f4782ba0d 100644
--- a/lib/tests/misc.nix
+++ b/lib/tests/misc.nix
@@ -3446,9 +3446,12 @@ runTests {
         vhostSubOptionType =
           optionDoc.properties.services.properties.nginx.properties.virtualHosts.additionalProperties.properties.enableSSL.type;
 
-        # attrTag nesting
+        # attrTag nesting via oneOf
         attrTagDescription = optionDoc.properties.tagTest.description;
-        attrTagSubOptionType = optionDoc.properties.tagTest.properties.tagA.type;
+        attrTagHasOneOf = optionDoc.properties.tagTest ? oneOf;
+        attrTagSubOptionType = (builtins.head optionDoc.properties.tagTest.oneOf).properties.tagA.type;
+        attrTagRequired = (builtins.head optionDoc.properties.tagTest.oneOf).required;
+        attrTagAdditionalProps = (builtins.head optionDoc.properties.tagTest.oneOf).additionalProperties;
 
         # Function type handling
         funcTestHasNoType = !(optionDoc.properties.funcTest ? type);
@@ -3483,7 +3486,10 @@ runTests {
       vhostSubOptionType = "boolean";
 
       attrTagDescription = "AttrTag test option";
+      attrTagHasOneOf = true;
       attrTagSubOptionType = "boolean";
+      attrTagRequired = [ "tagA" ];
+      attrTagAdditionalProps = false;
 
       funcTestHasNoType = true;
 
