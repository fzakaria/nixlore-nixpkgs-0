From: "Eman Resu" <elevenaka11@gmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 05/12] lib/modules/mergeDefinitions: partially apply primop
Date: Wed, 02 Dec 2026 06:58:56 +0000
Message-ID: <596454.patch.fccb2b343a58@nixpkgs.nixlore.dev>
In-Reply-To: <596454@nixpkgs.nixlore.dev>
References: <596454@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/596454/commits/fccb2b343a5887812e2562c76d2f8d0db1deb366
X-GitHub-Login: llakala
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 lib/modules.nix | 229 ++++++++++++++++++++++++------------------------
 1 file changed, 116 insertions(+), 113 deletions(-)

diff --git a/lib/modules.nix b/lib/modules.nix
index a6a66698ffa1..40b899c22e22 100644
--- a/lib/modules.nix
+++ b/lib/modules.nix
@@ -1367,131 +1367,134 @@ let
     '';
 
   # Merge definitions of a value of a given type.
-  mergeDefinitions = loc: type: defs: rec {
-    defsFinal' =
-      # Fast path: the overwhelming majority of options have exactly one
-      # definition whose value carries no property wrapper
-      # (mkIf/mkMerge/mkOverride/mkOrder/definition). In that case the
-      # discharge/filter/sort pipeline below is a no-op but still allocates
-      # several intermediate lists and closures. Detect it up front and hand the
-      # original singleton straight to the type merge.
-      if
-        length defs == 1
-        && addErrorContext "while evaluating definitions from `${(head defs).file}':" (
-          !(head defs).value ? _type
+  mergeDefinitions =
+    let
+      normalizeDefs = concatMap (
+        { file, value, ... }@def:
+        addErrorContext "while evaluating definitions from `${file}':" (
+          if value ? _type then
+            map (
+              v:
+              if v._type or null == "definition" then
+                v
+              else
+                {
+                  inherit file;
+                  value = v;
+                }
+            ) (dischargeProperties value)
+          else
+            [
+              def
+            ]
         )
-      then
-        {
-          values = defs;
-          highestPrio = defaultOverridePriority;
-        }
-      else
-        let
-          # Process mkMerge and mkIf properties.
-          defsNormalized = concatMap (
-            { file, value, ... }@def:
-            addErrorContext "while evaluating definitions from `${file}':" (
-              if value ? _type then
-                map (
-                  v:
-                  if v._type or null == "definition" then
-                    v
-                  else
-                    {
-                      inherit file;
-                      value = v;
-                    }
-                ) (dischargeProperties value)
+      );
+    in
+    loc: type: defs: rec {
+      defsFinal' =
+        # Fast path: the overwhelming majority of options have exactly one
+        # definition whose value carries no property wrapper
+        # (mkIf/mkMerge/mkOverride/mkOrder/definition). In that case the
+        # discharge/filter/sort pipeline below is a no-op but still allocates
+        # several intermediate lists and closures. Detect it up front and hand the
+        # original singleton straight to the type merge.
+        if
+          length defs == 1
+          && addErrorContext "while evaluating definitions from `${(head defs).file}':" (
+            !(head defs).value ? _type
+          )
+        then
+          {
+            values = defs;
+            highestPrio = defaultOverridePriority;
+          }
+        else
+          let
+            defsNormalized = normalizeDefs defs;
+
+            # Process mkOverride properties.
+            defsFiltered = filterOverrides' defsNormalized;
+          in
+          {
+            values =
+              # Sort mkOrder properties.
+              if any (def: def.value._type or "" == "order") defsFiltered.values then
+                sortProperties defsFiltered.values
               else
-                [
-                  def
-                ]
-            )
-          ) defs;
+                defsFiltered.values;
+            highestPrio = defsFiltered.highestPrio;
+          };
+      defsFinal = defsFinal'.values;
 
-          # Process mkOverride properties.
-          defsFiltered = filterOverrides' defsNormalized;
-        in
-        {
-          values =
-            # Sort mkOrder properties.
-            if any (def: def.value._type or "" == "order") defsFiltered.values then
-              sortProperties defsFiltered.values
+      # Type-check the remaining definitions, and merge them. Or throw if no definitions.
+      mergedValue =
+        if isDefined then
+          if type.merge ? v2 then
+            # check and merge share the same closure
+            # .headError is either not-present, null, or a string describing the error
+            if checkedAndMerged.headError or null != null then
+              throw "A definition for option `${showOption loc}' is not of type `${type.description}'. TypeError: ${checkedAndMerged.headError.message}"
             else
-              defsFiltered.values;
-          highestPrio = defsFiltered.highestPrio;
-        };
-    defsFinal = defsFinal'.values;
-
-    # Type-check the remaining definitions, and merge them. Or throw if no definitions.
-    mergedValue =
-      if isDefined then
-        if type.merge ? v2 then
-          # check and merge share the same closure
-          # .headError is either not-present, null, or a string describing the error
-          if checkedAndMerged.headError or null != null then
-            throw "A definition for option `${showOption loc}' is not of type `${type.description}'. TypeError: ${checkedAndMerged.headError.message}"
+              checkedAndMerged.value
+          else if all (def: type.check def.value) defsFinal then
+            type.merge loc defsFinal
           else
-            checkedAndMerged.value
-        else if all (def: type.check def.value) defsFinal then
-          type.merge loc defsFinal
+            let
+              allInvalid = filter (def: !type.check def.value) defsFinal;
+            in
+            throw "A definition for option `${showOption loc}' is not of type `${type.description}'. Definition values:${showDefs allInvalid}"
+        else if type.emptyValue ? value then
+          type.emptyValue.value
         else
-          let
-            allInvalid = filter (def: !type.check def.value) defsFinal;
-          in
-          throw "A definition for option `${showOption loc}' is not of type `${type.description}'. Definition values:${showDefs allInvalid}"
-      else if type.emptyValue ? value then
-        type.emptyValue.value
-      else
-        # (nixos-option detects this specific error message and gives it special
-        # handling.  If changed here, please change it there too.)
-        throw
-          "The option `${showOption loc}' was accessed but has no value defined. Try setting the option.";
+          # (nixos-option detects this specific error message and gives it special
+          # handling.  If changed here, please change it there too.)
+          throw
+            "The option `${showOption loc}' was accessed but has no value defined. Try setting the option.";
 
-    checkedAndMerged =
-      (
-        # This function (which is immediately applied) checks that type.merge
-        # returns the proper attrset.
-        # Once use of the merge.v2 feature has propagated, consider removing this
-        # for an estimated one thousandth performance improvement (NixOS by nr.thunks).
-        {
-          headError,
-          value,
-          valueMeta,
-        }@args:
-        args
-      )
+      checkedAndMerged =
         (
-          if type.merge ? v2 then
-            if type.check.isV2MergeCoherent or false then
-              let
-                r = type.merge.v2 {
-                  inherit loc;
-                  defs = defsFinal;
-                };
-              in
-              r
-              // {
-                valueMeta = r.valueMeta // {
-                  _internal = {
-                    inherit type;
+          # This function (which is immediately applied) checks that type.merge
+          # returns the proper attrset.
+          # Once use of the merge.v2 feature has propagated, consider removing this
+          # for an estimated one thousandth performance improvement (NixOS by nr.thunks).
+          {
+            headError,
+            value,
+            valueMeta,
+          }@args:
+          args
+        )
+          (
+            if type.merge ? v2 then
+              if type.check.isV2MergeCoherent or false then
+                let
+                  r = type.merge.v2 {
+                    inherit loc;
+                    defs = defsFinal;
                   };
-                };
-              }
+                in
+                r
+                // {
+                  valueMeta = r.valueMeta // {
+                    _internal = {
+                      inherit type;
+                    };
+                  };
+                }
+              else
+                throwNoV2MergeCoherence loc type
             else
-              throwNoV2MergeCoherence loc type
-          else
-            {
-              headError = null;
-              value = mergedValue;
-              valueMeta = { };
-            }
-        );
+              {
+                headError = null;
+                value = mergedValue;
+                valueMeta = { };
+              }
+          );
 
-    isDefined = defsFinal != [ ];
+      isDefined = defsFinal != [ ];
 
-    optionalValue = if isDefined then { value = mergedValue; } else { };
-  };
+      optionalValue = if isDefined then { value = mergedValue; } else { };
+    };
 
   /**
     Given a config set, expand mkMerge properties, and push down the
