From: "Johannes Kirschbauer" <hsjobeki@gmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 15/15] WIP: Records
Date: Fri, 09 Oct 2026 09:19:32 +0000
Message-ID: <572067.patch.134b9913dd25@nixpkgs.nixlore.dev>
In-Reply-To: <572067@nixpkgs.nixlore.dev>
References: <572067@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/572067/commits/134b9913dd250e47283d00c0e8a877d8ece8ab0a
X-GitHub-Login: hsjobeki
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 lib/default.nix               |   1 -
 lib/fields.nix                |  33 -------
 lib/modules.nix               |   3 +-
 lib/options.nix               |   2 +-
 lib/tests/modules.sh          |  51 +++++-----
 lib/tests/modules/records.nix |  48 +++++++++
 lib/types/record.nix          | 180 +++++++++++++++++++---------------
 7 files changed, 178 insertions(+), 140 deletions(-)
 delete mode 100644 lib/fields.nix
 create mode 100644 lib/tests/modules/records.nix

diff --git a/lib/default.nix b/lib/default.nix
index 6e4d7d6ea7d6..b02b67584e20 100644
--- a/lib/default.nix
+++ b/lib/default.nix
@@ -482,7 +482,6 @@ let
         repoRevToName
         filterSource
         ;
-      inherit (self.fields) mkField;
       inherit (self.modules)
         evalModules
         setDefaultModuleLocation
diff --git a/lib/fields.nix b/lib/fields.nix
deleted file mode 100644
index 08ab97b5889e..000000000000
--- a/lib/fields.nix
+++ /dev/null
@@ -1,33 +0,0 @@
-{ lib }:
-{
-  /**
-    Creates a Field attribute set. mkField accepts an attribute set with the following keys:
-
-     Example:
-       mkField { }  // => { _type = "field"; }
-       mkField { default = "foo"; } // => { _type = "field"; default = "foo"; }
-       mkField { optional = true; } // => { _type = "field"; optional = true; }
-  */
-  mkField =
-    {
-      # Default value used when no definition is given in the configuration.
-      default ? null,
-      # Textual representation of the default, for the manual.
-      defaultText ? null,
-      # Example value used in the manual.
-      example ? null,
-      # String describing the field.
-      description ? null,
-      # Related packages used in the manual (see `genRelatedPackages` in ../nixos/lib/make-fields-doc/default.nix).
-      relatedPackages ? null,
-      # Option type, providing type-checking and value merging.
-      type ? null,
-      # Whether the field is for NixOS developers only.
-      internal ? null,
-      # Whether the field shows up in the manual. Default: true. Use false to hide the field and any sub-options from submodules. Use "shallow" to hide only sub-options.
-      visible ? null,
-      # Whether the field is omitted from the final record when undefined. Default false.
-      optional ? null,
-    }@attrs:
-    attrs // { _type = "field"; };
-}
diff --git a/lib/modules.nix b/lib/modules.nix
index 64a86c55407f..4e9f047f5f0b 100644
--- a/lib/modules.nix
+++ b/lib/modules.nix
@@ -404,6 +404,7 @@ let
         config = checked (removeAttrs config [ "_module" ]);
         _module = checked (config._module);
         inherit (doCollect { }) graph;
+        inherit (merged) declsByName;
         inherit extendModules type class;
       };
     in
@@ -975,7 +976,7 @@ let
         // removeAttrs rawDefinitionsByName (attrNames matchedOptions);
     in
     {
-      inherit matchedOptions;
+      inherit matchedOptions declsByName;
 
       # Transforms unmatchedDefnsByName into a list of definitions
       unmatchedDefns =
diff --git a/lib/options.nix b/lib/options.nix
index 158cbac09613..4c946384d7f7 100644
--- a/lib/options.nix
+++ b/lib/options.nix
@@ -623,7 +623,7 @@ rec {
       # To find infinite recursion in NixOS option docs:
       # builtins.trace opt.loc
       [ docOption ] ++ optionals subOptionsVisible subOptions
-    ) (collect isOption options);
+    ) (collect (o: isOption  o) options);
 
   /**
     This function recursively removes all derivation attributes from
diff --git a/lib/tests/modules.sh b/lib/tests/modules.sh
index b01ce4a105f3..7fd0308b4d86 100755
--- a/lib/tests/modules.sh
+++ b/lib/tests/modules.sh
@@ -168,41 +168,46 @@ checkConfigError() {
     fi
 }
 
-# record field
-checkConfigOutput '^"Alice"$' config.people.alice.name ./declare-record.nix ./define-record-alice.nix ./define-record-bob.nix
-checkConfigOutput '^2019$' config.people.bob.nixerSince ./declare-record.nix ./define-record-alice.nix ./define-record-bob.nix
+# Records
+checkConfigOutput '^"ok"$' config.result ./records.nix
 
-# record field type error
-checkConfigError 'A definition for option .people.mallory.nixerSince. is not of type .signed integer.. Definition values' config.people.mallory.nixerSince ./declare-record.nix ./define-record-mallory.nix
-checkConfigError 'define-record-mallory.nix.: "beginning of time"' config.people.mallory.nixerSince ./declare-record.nix ./define-record-mallory.nix
 
-# record field default
-checkConfigOutput '^true$' config.people.bob.isCool ./declare-record.nix ./define-record-alice.nix ./define-record-bob.nix
+# # record field
+# checkConfigOutput '^"Alice"$' config.people.alice.name ./declare-record.nix ./define-record-alice.nix ./define-record-bob.nix
+# checkConfigOutput '^2019$' config.people.bob.nixerSince ./declare-record.nix ./define-record-alice.nix ./define-record-bob.nix
 
-# record field bad default definition
-checkConfigError 'In .the default value of field people.mallory.: "yeah"' config.people.mallory.isCool ./declare-record-bad-default.nix ./define-record-mallory.nix
-checkConfigError 'A definition for option .people.mallory.isCool. is not of type .boolean.. Definition values:' config.people.mallory.isCool ./declare-record-bad-default.nix ./define-record-mallory.nix
+# # record field type error
+# checkConfigError 'A definition for option .people.mallory.nixerSince. is not of type .signed integer.. Definition values' config.people.mallory.nixerSince ./declare-record.nix ./define-record-mallory.nix
+# checkConfigError 'define-record-mallory.nix.: "beginning of time"' config.people.mallory.nixerSince ./declare-record.nix ./define-record-mallory.nix
 
-# record field works in presence of wildcard
-checkConfigOutput '^2016$' config.people.alice.nixerSince ./declare-record-wildcard.nix ./define-record-alice-prefs.nix
+# # record field default
+# checkConfigOutput '^true$' config.people.bob.isCool ./declare-record.nix ./define-record-alice.nix ./define-record-bob.nix
 
-# record wildcard field
-checkConfigOutput '^true$' config.people.alice.mechKeyboard ./declare-record-wildcard.nix ./define-record-alice-prefs.nix
+# # record field bad default definition
+# checkConfigError 'In .the default value of field people.mallory.: "yeah"' config.people.mallory.isCool ./declare-record-bad-default.nix ./define-record-mallory.nix
+# checkConfigError 'A definition for option .people.mallory.isCool. is not of type .boolean.. Definition values:' config.people.mallory.isCool ./declare-record-bad-default.nix ./define-record-mallory.nix
 
-# record definition without corresponding field
-checkConfigError 'A definition for option .people.mike. has an unknown fields' config.people.mike.age ./declare-record.nix ./define-record-mike.nix
-# record optional field without definition
-checkConfigError "attribute 'age' in selection path 'config.people.alice.age' not found" config.people.alice.age ./declare-record-optional-field.nix ./define-record-alice.nix
-# record optional field with definition
-checkConfigOutput '^27$' config.people.mike.age ./declare-record-optional-field.nix ./define-record-mike.nix
+# # record field works in presence of wildcard
+# checkConfigOutput '^2016$' config.people.alice.nixerSince ./declare-record-wildcard.nix ./define-record-alice-prefs.nix
+
+# # record wildcard field
+# checkConfigOutput '^true$' config.people.alice.mechKeyboard ./declare-record-wildcard.nix ./define-record-alice-prefs.nix
+
+# # record definition without corresponding field
+# checkConfigError 'A definition for option .people.mike. has an unknown fields' config.people.mike.age ./declare-record.nix ./define-record-mike.nix
+# # record optional field without definition
+# checkConfigError "attribute 'age' in selection path 'config.people.alice.age' not found" config.people.alice.age ./declare-record-optional-field.nix ./define-record-alice.nix
+# # record optional field with definition
+# checkConfigOutput '^27$' config.people.mike.age ./declare-record-optional-field.nix ./define-record-mike.nix
 
 #TODO:
 # - test empty definitions
-# - test neseted records
+# - test nested records
 # - test nested optional records
+# - test documentation generation
+# - test freeform record declarations
 # - etc?
 
-
 if false; then
 
 # Shorthand meta attribute does not duplicate the config
diff --git a/lib/tests/modules/records.nix b/lib/tests/modules/records.nix
new file mode 100644
index 000000000000..437c1e7e68f3
--- /dev/null
+++ b/lib/tests/modules/records.nix
@@ -0,0 +1,48 @@
+{ config, lib, ... }:
+let
+  inherit (lib) mkOption types;
+in
+{
+  options.expr = mkOption {
+    type = types.record {
+      wildcardType = types.raw;
+      optional = {
+        ofoo = lib.mkOption { type = types.raw; };
+        obar = lib.mkOption { type = types.raw; };
+        optional_seed = lib.mkOption { type = types.raw; };
+        submodule = lib.mkOption {
+          type = types.submodule {
+            options.time = lib.mkOption {
+              type = types.int;
+              default = 42;
+            };
+          };
+        };
+      };
+      required = {
+        required_seed = lib.mkOption { type = types.raw; };
+        rfoo = lib.mkOption {
+          type = types.raw;
+          default = 1;
+          readOnly = true;
+        };
+        rbar = lib.mkOption { type = types.raw; };
+      };
+    };
+  };
+  config.expr = {
+    submodule = {
+      time = 100;
+    };
+    wildcard_seed = "bar"; # wildcard
+    required_seed = "bar";
+    optional_seed = "bar";
+    # Test recursive references
+    rfoo = "error"; # Is readOnly
+    rbar = (config.expr.obar + "!"); # required -> optional
+    obar = (config.expr.ofoo + "!"); # optional -> optional
+    ofoo = (config.expr.required_seed + "!"); # optional -> required
+  };
+
+  options.result = mkOption { default = lib.deepSeq config.expr "ok"; };
+}
diff --git a/lib/types/record.nix b/lib/types/record.nix
index 87f4d3b1554d..cb332b16a3cd 100644
--- a/lib/types/record.nix
+++ b/lib/types/record.nix
@@ -2,111 +2,129 @@
 
 let
   inherit (lib)
+    types
     mapAttrs
-    concatMapAttrs
-    zipAttrs
-    removeAttrs
     attrNames
     showOption
-    optional
-    optionalAttrs
-    mergeDefinitions
     mkOptionType
     isAttrs
     ;
 
-  inherit (lib.options)
-    showDefs
-    ;
-
-  inherit (lib.strings)
-    escapeNixIdentifier
+  inherit (types)
+    unspecified
+    optionDescriptionPhrase
     ;
 
   record =
     {
-      fields ? { },
-      freeformType ? null,
-    }@args:
+      optional ? { },
+      required ? { },
+      wildcardType ? null,
+    }:
     let
-      checkField =
-        name: field:
-        if field._type or null != "field" then
-          throw "Record field `${escapeNixIdentifier name}` must be declared with `mkField`."
-        else if (field.optional or false) && (field ? default) then
-          throw "Record field `${escapeNixIdentifier name}` is optional, but a `default` is provided."
-        else
-          field;
-
-      checkFreeformType =
-        type:
-        if type._type or null == "option-type" then
-          type
-        else
-          throw "Record freeformType must be declared with `mkOptionType`.";
-
-      checkedFields = mapAttrs checkField fields;
-      freeformType = if args ? freeformType then checkFreeformType args.freeformType else null;
+      # Matches the behavior of fixupOptionType
+      # Adds types.unspecified for options that have no type
+      fixupFieldType =
+        name:
+        let
+          decl = optional.${name} or required.${name} or null;
+        in
+        if decl != null then decl // { type = decl.type or unspecified; } else null;
     in
     mkOptionType {
       name = "record";
       description =
-        if freeformType == null then "record" else "open record of ${freeformType.description}";
-      descriptionClass = if freeformType == null then "noun" else "composite";
+        if wildcardType == null then
+          "record"
+        else
+          "open record of ${
+            optionDescriptionPhrase (class: class == "noun" || class == "composite") wildcardType
+          }";
+      descriptionClass = if wildcardType == null then "noun" else "composite";
       check = isAttrs;
-      merge =
-        loc: defs:
+      merge.v2 =
+        { loc, defs }:
         let
-          data = zipAttrs (
-            map (
-              def:
-              mapAttrs (_: value: {
-                inherit (def) file;
-                inherit value;
-              }) def.value
-            ) defs
+          pushPositions = map (
+            def:
+            mapAttrs (n: v: {
+              inherit (def) file;
+              value = v;
+            }) def.value
           );
-          fieldValues = concatMapAttrs (
-            fieldName: field:
+
+          # Checks
+          intersection = lib.intersectAttrs optional required;
+          optionalDefault = lib.filterAttrs (_: opt: opt ? default) optional;
+
+          # Definitions + option defaults
+          allDefs =
+            defs
+            ++ (lib.mapAttrsToList (name: opt: {
+              file = (builtins.unsafeGetAttrPos name required).file or "<unknown-file>";
+              value = {
+                ${name} = lib.mkOptionDefault opt.default;
+              };
+            }) (lib.filterAttrs (n: opt: opt ? default) required));
+
+          merged = lib.zipAttrsWith (
+            name: defs:
             let
-              mergedOption = mergeDefinitions (loc ++ [ fieldName ]) field.type (
-                data.${fieldName} or [ ]
-                ++ optional (field ? default) {
-                  value = lib.mkOptionDefault field.default;
-                  file = "the default value of field ${showOption loc}";
-                }
-              );
-              isRequired = !field.optional or false;
+              # elemType = optional.${name}.type or required.${name}.type or wildcardType;
+              elemType = (fixupFieldType name).type or wildcardType;
             in
-            builtins.addErrorContext "while evaluating the field `${fieldName}' of option `${showOption loc}'" (
-              optionalAttrs (isRequired || mergedOption.isDefined) {
-                ${fieldName} = mergedOption.mergedValue;
+            lib.modules.mergeDefinitions (loc ++ [ name ]) elemType defs
+          ) (pushPositions allDefs);
+        in
+        {
+          headError =
+            if intersection != { } then
+              {
+                message = "The following attributes of '${showOption loc}' are both declared in 'optional' and in 'required': ${lib.concatStringsSep ", " (attrNames intersection)}";
+              }
+            else if optionalDefault != { } then
+              {
+                message = "The following attributes of '${showOption loc}' are declared in 'optional' cannot have a default value: ${lib.concatStringsSep ", " (attrNames optionalDefault)}";
               }
-            )
-          ) checkedFields;
-          extraData = removeAttrs data (attrNames checkedFields);
-          extraValues = mapAttrs (
-            name: defs:
-            builtins.addErrorContext "while evaluating freeform value `${name}' of option `${showOption loc}'" (
-              (mergeDefinitions (loc ++ [ name ]) freeformType defs).mergedValue
-            )
-          ) extraData;
-          checkedExtraDefs =
-            if extraData == { } then
-              fieldValues
             else
-              throw ''
-                A definition for option `${showOption loc}' has an unknown fields:
-                ${lib.concatMapAttrsStringSep "\n" (name: defs: "`${name}'${showDefs defs}") extraData}'';
-        in
-        if freeformType == null then checkedExtraDefs else fieldValues // extraValues;
-      nestedTypes = lib.optionalAttrs (freeformType != null) {
-        inherit freeformType;
+              null;
+          # TODO: expose fields, fieldValues and extraValues
+          valueMeta = {
+            attrs = mapAttrs (n: v: v.checkedAndMerged.valueMeta) merged;
+          };
+          value = mapAttrs (
+            name: v:
+            let
+              elemType = (fixupFieldType name).type or wildcardType;
+            in
+            if required ? ${name} then
+              # Non-optional, lazy ?
+              v.mergedValue
+            else
+              # Optional, lazy
+              v.optionalValue.value or elemType.emptyValue.value or v.mergedValue
+          ) merged;
+        };
+      nestedTypes = lib.optionalAttrs (wildcardType != null) {
+        inherit wildcardType;
       };
-      # TODO: include `_freeformOptions`
-      getSubOptions = prefix: lib.mapAttrs (name: field:
-        mergeDefinitions (prefix ++ [ name ]) field.type [ ]
-      ) checkedFields;
+      getSubOptions =
+        prefix:
+        # Since this type doesn't support type merging, we can safely use the original attrs to display documentation.
+        lib.mapAttrs (
+          name: opt:
+          (
+            opt
+            // {
+              loc = prefix ++ [ name ];
+              inherit name;
+              declarations = [
+                (builtins.unsafeGetAttrPos name optional).file or (builtins.unsafeGetAttrPos name required).file
+                  or "<unknown-file>"
+              ];
+            }
+          )
+        ) (mapAttrs (n: o: fixupFieldType n) (optional // required));
     };
 
 in
