From: "Matt Sturgeon" <matt@sturgeon.me.uk>
To: nixpkgs@nixlore.dev
Subject: [PATCH 02/15] (minor formatting)
Date: Fri, 09 Oct 2026 09:19:19 +0000
Message-ID: <572067.patch.e5df7e8a9533@nixpkgs.nixlore.dev>
In-Reply-To: <572067@nixpkgs.nixlore.dev>
References: <572067@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/572067/commits/e5df7e8a9533b6bc69c9bf4dbd271f2b7374b3e9
X-GitHub-Login: hsjobeki
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 lib/types/record.nix | 38 +++++++++++++++++++-------------------
 1 file changed, 19 insertions(+), 19 deletions(-)

diff --git a/lib/types/record.nix b/lib/types/record.nix
index 7b90723351af..c67491d85c78 100644
--- a/lib/types/record.nix
+++ b/lib/types/record.nix
@@ -58,23 +58,22 @@ let
           );
           requiredFieldValues = mapAttrs (
             fieldName: fieldOption:
-            builtins.addErrorContext ("while evaluating the field `${fieldName}' of option `${showOption loc}'")
-              (
-                (mergeDefinitions (loc ++ [ fieldName ]) fieldOption.type (
-                  data.${fieldName} or [ ]
-                  ++ (
-                    if fieldOption ? default then
-                      [
-                        {
-                          value = fieldOption.default;
-                          file = "the default value of option ${showOption loc}";
-                        }
-                      ]
-                    else
-                      [ ]
-                  )
-                )).mergedValue
-              )
+            builtins.addErrorContext "while evaluating the field `${fieldName}' of option `${showOption loc}'" (
+              (mergeDefinitions (loc ++ [ fieldName ]) fieldOption.type (
+                data.${fieldName} or [ ]
+                ++ (
+                  if fieldOption ? default then
+                    [
+                      {
+                        value = fieldOption.default;
+                        file = "the default value of option ${showOption loc}";
+                      }
+                    ]
+                  else
+                    [ ]
+                )
+              )).mergedValue
+            )
           ) fields;
           extraData = removeAttrs data (attrNames fields);
         in
@@ -87,12 +86,13 @@ let
           requiredFieldValues
           // mapAttrs (
             fieldName: fieldDefs:
-            builtins.addErrorContext (
+            builtins.addErrorContext
               "while evaluating the wildcard field `${fieldName}' of option `${showOption loc}'"
-            ) ((mergeDefinitions (loc ++ [ fieldName ]) wildcard.type fieldDefs).mergedValue)
+              ((mergeDefinitions (loc ++ [ fieldName ]) wildcard.type fieldDefs).mergedValue)
           ) extraData;
       nestedTypes = fields // {
         # potential collision with `_wildcard` field
+        # TODO: should we prevent fields from having a wildcard?
         _wildcard = wildcard;
       };
     };
