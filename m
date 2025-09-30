From: "yunfachi" <yunfachi@gmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 15/48] lib/types: refactor attrsWith
Date: Tue, 30 Sep 2025 17:02:41 +0000
Message-ID: <447536.patch.570b9ae7c1f9@nixpkgs.nixlore.dev>
In-Reply-To: <447536@nixpkgs.nixlore.dev>
References: <447536@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/447536/commits/570b9ae7c1f9bb63ed27fbe4917a05fb77b2ad75
X-GitHub-Login: yunfachi
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 lib/types.nix | 124 ++++++++++++++++++++++++++------------------------
 1 file changed, 64 insertions(+), 60 deletions(-)

diff --git a/lib/types.nix b/lib/types.nix
index 034f9759f6d6..5e2af26377e4 100644
--- a/lib/types.nix
+++ b/lib/types.nix
@@ -873,69 +873,73 @@ let
                 inherit elemType lazy placeholder;
               };
         in
-        {
-          elemType,
-          lazy ? false,
-          placeholder ? "name",
-        }:
-        mkOptionType rec {
-          name = if lazy then "lazyAttrsOf" else "attrsOf";
-          description =
-            (if lazy then "lazy attribute set" else "attribute set")
-            + " of ${optionDescriptionPhrase (class: class == "noun" || class == "composite") elemType}";
-          descriptionClass = "composite";
-          check = isAttrs;
-          merge = {
-            __functor =
-              self: loc: defs:
-              (self.v2 { inherit loc defs; }).value;
-            v2 =
-              { loc, defs }:
-              let
-                evals =
-                  if lazy then
-                    zipAttrsWith (name: defs: mergeDefinitions (loc ++ [ name ]) elemType defs) (pushPositions defs)
-                  else
-                    # Filtering makes the merge function more strict
-                    # Meaning it is less lazy
-                    filterAttrs (n: v: v.optionalValue ? value) (
+        mkOptionType (
+          self:
+          {
+            elemType,
+            lazy ? false,
+            placeholder ? "name",
+          }:
+          {
+            name = if lazy then "lazyAttrsOf" else "attrsOf";
+            description =
+              (if lazy then "lazy attribute set" else "attribute set")
+              + " of ${optionDescriptionPhrase (class: class == "noun" || class == "composite") elemType}";
+            descriptionClass = "composite";
+            check = isAttrs;
+            merge = {
+              __functor =
+                self: loc: defs:
+                (self.v2 { inherit loc defs; }).value;
+              v2 =
+                { loc, defs }:
+                let
+                  evals =
+                    if lazy then
                       zipAttrsWith (name: defs: mergeDefinitions (loc ++ [ name ]) elemType defs) (pushPositions defs)
-                    );
-              in
-              {
-                headError = checkDefsForError check loc defs;
-                value = mapAttrs (
-                  n: v:
-                  if lazy then
-                    v.optionalValue.value or elemType.emptyValue.value or v.mergedValue
-                  else
-                    v.optionalValue.value
-                ) evals;
-                valueMeta.attrs = mapAttrs (n: v: v.checkedAndMerged.valueMeta) evals;
-              };
-          };
-
-          emptyValue = {
-            value = { };
-          };
-          getSubOptions = prefix: elemType.getSubOptions (prefix ++ [ "<${placeholder}>" ]);
-          getSubModules = elemType.getSubModules;
-          substSubModules =
-            m:
-            attrsWith {
-              elemType = elemType.substSubModules m;
-              inherit lazy placeholder;
+                    else
+                      # Filtering makes the merge function more strict
+                      # Meaning it is less lazy
+                      filterAttrs (n: v: v.optionalValue ? value) (
+                        zipAttrsWith (name: defs: mergeDefinitions (loc ++ [ name ]) elemType defs) (pushPositions defs)
+                      );
+                in
+                {
+                  headError = checkDefsForError self.check loc defs;
+                  value = mapAttrs (
+                    n: v:
+                    if lazy then
+                      v.optionalValue.value or elemType.emptyValue.value or v.mergedValue
+                    else
+                      v.optionalValue.value
+                  ) evals;
+                  valueMeta.attrs = mapAttrs (n: v: v.checkedAndMerged.valueMeta) evals;
+                };
             };
-          functor =
-            (elemTypeFunctor "attrsWith" {
-              inherit elemType lazy placeholder;
-            })
-            // {
-              # Custom type merging required because of the "placeholder" attribute
-              inherit binOp;
+
+            emptyValue = {
+              value = { };
             };
-          nestedTypes.elemType = elemType;
-        };
+            getSubOptions = prefix: elemType.getSubOptions (prefix ++ [ "<${placeholder}>" ]);
+            getSubModules = elemType.getSubModules;
+            substSubModules =
+              m:
+              self.__constructor__ {
+                elemType = elemType.substSubModules m;
+                inherit lazy placeholder;
+              };
+            functor =
+              (elemTypeFunctor "attrsWith" {
+                inherit elemType lazy placeholder;
+              })
+              // {
+                # Custom type merging required because of the "placeholder" attribute
+                inherit binOp;
+                type = self.__constructor__;
+              };
+            nestedTypes.elemType = elemType;
+          }
+        );
 
       # TODO: deprecate this in the future:
       loaOf =
