From: "Matt Sturgeon" <matt@sturgeon.me.uk>
To: nixpkgs@nixlore.dev
Subject: [PATCH 09/15] types.record: `wildcard` -> `freeformType`
Date: Fri, 09 Oct 2026 09:19:26 +0000
Message-ID: <572067.patch.298321f7104c@nixpkgs.nixlore.dev>
In-Reply-To: <572067@nixpkgs.nixlore.dev>
References: <572067@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/572067/commits/298321f7104c2c4521eb0bef9ecceed00ef6e81a
X-GitHub-Login: hsjobeki
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 lib/types/record.nix                          | 50 ++++++++++---------
 .../development/option-types.section.md       | 14 +++---
 2 files changed, 34 insertions(+), 30 deletions(-)

diff --git a/lib/types/record.nix b/lib/types/record.nix
index 849c1213e36e..102ca5e2f1eb 100644
--- a/lib/types/record.nix
+++ b/lib/types/record.nix
@@ -18,7 +18,7 @@ let
   record =
     {
       fields ? { },
-      wildcard ? null,
+      freeformType ? null,
     }@args:
     let
       checkField =
@@ -27,14 +27,22 @@ let
           throw "Record field `${lib.escapeNixIdentifier name}` must be declared with `mkField`."
         else
           field;
+
+      checkFreeformType =
+        type:
+        if type._type or null == "option-type" then
+          type
+        else
+          throw "Record freeformType must be declared with `mkOptionType`.";
+
       checkedFields = mapAttrs checkField fields;
-      # TODO: maybe specify a freeformType instead of a wildcard-field
-      wildcard = if args ? wildcard then checkField "wildcard" args.wildcard else null;
+      freeformType = if args ? freeformType then checkFreeformType args.freeformType else null;
     in
     mkOptionType {
       name = "record";
-      description = if wildcard == null then "record" else "open record of ${wildcard.type.description}";
-      descriptionClass = if wildcard == null then "noun" else "composite";
+      description =
+        if freeformType == null then "record" else "open record of ${freeformType.description}";
+      descriptionClass = if freeformType == null then "noun" else "composite";
       check = isAttrs;
       merge =
         loc: defs:
@@ -67,26 +75,22 @@ let
           ) checkedFields;
           extraData = removeAttrs data (attrNames checkedFields);
           extraValues = mapAttrs (
-            fieldName: fieldDefs:
-            builtins.addErrorContext
-              "while evaluating the wildcard field `${fieldName}' of option `${showOption loc}'"
-              ((mergeDefinitions (loc ++ [ fieldName ]) wildcard.type fieldDefs).mergedValue)
+            name: defs:
+            builtins.addErrorContext "while evaluating freeform value `${name}' of option `${showOption loc}'" (
+              (mergeDefinitions (loc ++ [ name ]) freeformType defs).mergedValue
+            )
           ) extraData;
+          checkedExtraDefs =
+            if extraData == { } then
+              fieldValues
+            else
+              throw ''
+                A definition for option `${showOption loc}' has an unknown fields:
+                ${lib.concatMapAttrsStringSep "\n" (name: defs: "`${name}'${lib.showDefs defs}") extraData}'';
         in
-        if wildcard == null then
-          if extraData == { } then
-            fieldValues
-          else
-            # As per _module.check
-            throw ''
-              A definition for option `${showOption loc}' has an unknown fields:
-              ${lib.concatMapAttrsStringSep "\n" (name: defs: "`${name}'${lib.showDefs defs}") extraData}''
-        else
-          fieldValues // extraValues;
-      nestedTypes = checkedFields // {
-        # potential collision with `_wildcard` field
-        # TODO: should we prevent fields from having a wildcard?
-        _wildcard = wildcard;
+        if freeformType == null then checkedExtraDefs else fieldValues // extraValues;
+      nestedTypes = lib.optionalAttrs (freeformType != null) {
+        inherit freeformType;
       };
       # TODO: getSubOptions for documentation purposes, etc
     };
diff --git a/nixos/doc/manual/development/option-types.section.md b/nixos/doc/manual/development/option-types.section.md
index 9368ddbff03a..c5d5972b3898 100644
--- a/nixos/doc/manual/development/option-types.section.md
+++ b/nixos/doc/manual/development/option-types.section.md
@@ -275,7 +275,7 @@ Users must still be careful about how they reference these paths.
 Records and submodules are detailed in [Record](#section-option-types-record) and [Submodule](#section-option-types-submodule) respectively.
 While submodules provide the full power of the module system, records are usually faster to evaluate and may be preferred in many scenarios.
 
-`types.record` { `fields` ? {}, `wildcard` ? null }.
+`types.record` { `fields` ? {}, `freeformType` ? null }.
 
 :   A set of sub options, represented as fields. A field can be almost
     any option, including record or submodule type options.
@@ -284,10 +284,10 @@ While submodules provide the full power of the module system, records are usuall
     -   *`fields`* An attribute set of fields that will be merged into
         the final value.
 
-    -   *`wildcard`* An option-type used to merge unknown field
+    -   *`freeformType`* An option-type used to merge unknown field
         definitions into the final value.
 
-        If null, definitions for unknown fields will throw an error.
+        If not defined, definitions for unknown fields will throw an error.
 
 `types.submodule` *`o`*
 
@@ -610,13 +610,13 @@ This means you can do things like `config.recordOption ? optionalField`.
     Optional fields should not define a `default`.
     :::
 
-### Record wildcard type
+### Freeform Records
 
-Records can optionally be declared with a "wildcard" type, which can be used to allow definitions that do not match the explicitly declared fields.
-Any definition that does not match a field will be checked against the "wildcard" type, for example you could set `wildcard = types.anything`.
+Records can optionally be declared with a freeformType, which can be used to allow definitions that do not match the explicitly declared fields.
+Any definition that does not match a field will be checked against the freeformType, for example you could set `freeformType = types.anything`.
 
     ::: {.info}
-    A wildcard record with no fields can be thought of as equivialent to `types.attrsOf`!
+    A freeform record without fields is effectively equivialent to `types.attrsOf`.
     :::
 
 ## Submodule {#section-option-types-submodule}
