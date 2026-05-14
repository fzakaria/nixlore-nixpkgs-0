From: "Eman Resu" <78693624+quatquatt@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 07/16] stdenv/check-meta: move to within lib/
Date: Thu, 14 May 2026 19:12:26 +0000
Message-ID: <520174.patch.50cf7fe9dce6@nixpkgs.nixlore.dev>
In-Reply-To: <520174@nixpkgs.nixlore.dev>
References: <520174@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/520174/commits/50cf7fe9dce6149dcf84d454ca278888cce1a3f1
X-GitHub-Login: llakala
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

This is going to be used in lib.systems, which isn't allowed to import
from outside the lib folder. We don't actually expose this through lib,
though.
---
 lib/meta-types.nix                 | 210 +++++++++++++++++++++++++++++
 pkgs/stdenv/generic/check-meta.nix |   2 +-
 pkgs/stdenv/generic/meta-types.nix | 209 ----------------------------
 pkgs/stdenv/generic/problems.nix   |   2 +-
 4 files changed, 212 insertions(+), 211 deletions(-)
 create mode 100644 lib/meta-types.nix
 delete mode 100644 pkgs/stdenv/generic/meta-types.nix

diff --git a/lib/meta-types.nix b/lib/meta-types.nix
new file mode 100644
index 000000000000..73512531ae44
--- /dev/null
+++ b/lib/meta-types.nix
@@ -0,0 +1,210 @@
+{ lib }:
+# Simple internal type checks for meta.
+# This file is only intended for internal nixpkgs use.
+# It is not a stable interface and may be changed arbitrarily.
+#
+# TODO: add a method to the module system types
+#       see https://github.com/NixOS/nixpkgs/pull/273935#issuecomment-1854173100
+let
+  inherit (lib)
+    isString
+    isInt
+    isAttrs
+    isList
+    isDerivation
+    all
+    any
+    attrNames
+    attrValues
+    concatMap
+    isFunction
+    isBool
+    concatStringsSep
+    concatMapStringsSep
+    isFloat
+    elem
+    mapAttrs
+    ;
+  isTypeDef = t: isAttrs t && t ? name && isString t.name && t ? verify && isFunction t.verify;
+in
+lib.fix (self: {
+
+  /*
+    `errors type "<context>" value` gives a list of string error messages,
+    each prefixed with "<context>: ", for why `value` is not of type `type`
+
+    Only use this if `type.verify value` is false
+
+    Types can override this by specifying their own `type.errors = ctx: value:` attribute
+
+    This is intentionally not tied into `type.verify`,
+    in order to keep the successful path as fast as possible with minimal allocations
+  */
+  errors =
+    t:
+    t.errors or (ctx: v: [
+      "${ctx}: Invalid value; expected ${t.name}, got\n    ${
+        lib.generators.toPretty { indent = "    "; } v
+      }"
+    ]);
+
+  string = {
+    name = "string";
+    verify = isString;
+  };
+  str = self.string; # Type alias
+
+  any = {
+    name = "any";
+    verify = _: true;
+  };
+
+  int = {
+    name = "int";
+    verify = isInt;
+  };
+
+  float = {
+    name = "float";
+    verify = isFloat;
+  };
+
+  bool = {
+    name = "bool";
+    verify = isBool;
+  };
+
+  attrs = {
+    name = "attrs";
+    verify = isAttrs;
+  };
+
+  list = {
+    name = "list";
+    verify = isList;
+  };
+
+  attrsOf =
+    t:
+    assert isTypeDef t;
+    let
+      inherit (t) verify;
+    in
+    {
+      name = "attrsOf<${t.name}>";
+      verify =
+        # attrsOf<any> can be optimised to just isAttrs
+        if t == self.any then isAttrs else attrs: isAttrs attrs && all verify (attrValues attrs);
+      errors =
+        ctx: attrs:
+        if !isAttrs attrs then
+          self.errors self.attrs ctx attrs
+        else
+          concatMap (
+            name: lib.optionals (!verify attrs.${name}) (self.errors t "${ctx}.${name}" attrs.${name})
+          ) (attrNames attrs);
+    };
+
+  derivation = {
+    name = "derivation";
+    verify = isDerivation;
+  };
+
+  listOf =
+    t:
+    assert isTypeDef t;
+    let
+      inherit (t) verify;
+    in
+    {
+      name = "listOf<${t.name}>";
+      verify =
+        # listOf<any> can be optimised to just isList
+        if t == self.any then isList else v: isList v && all verify v;
+      errors =
+        ctx: v:
+        if !isList v then
+          self.errors self.list ctx v
+        else
+          lib.concatMap ({ valid, errors }: errors) (
+            lib.filter ({ valid, errors }: !valid) (
+              lib.imap0 (i: el: {
+                valid = verify el;
+                errors = self.errors t "${ctx}.${toString i}" el;
+              }) v
+            )
+          );
+    };
+
+  union =
+    types:
+    assert all isTypeDef types;
+    let
+      # Store a list of functions so we don't have to pay the cost of attrset lookups at runtime.
+      funcs = map (t: t.verify) types;
+    in
+    {
+      name = "union<${concatStringsSep "," (map (t: t.name) types)}>";
+      verify = v: any (func: func v) funcs;
+    };
+
+  intersection =
+    types:
+    assert all isTypeDef types;
+    let
+      # Store a list of functions so we don't have to pay the cost of attrset lookups at runtime.
+      funcs = map (t: t.verify) types;
+    in
+    {
+      name = "intersection<${concatStringsSep "," (map (t: t.name) types)}>";
+      verify = v: all (func: func v) funcs;
+    };
+
+  not =
+    t:
+    assert isTypeDef t;
+    let
+      inherit (t) verify;
+    in
+    {
+      name = "not<${t.name}>";
+      verify = v: !(verify v);
+    };
+
+  enum =
+    values:
+    assert isList values && all isString values;
+    {
+      name = "enum<${concatStringsSep "," values}>";
+      verify = v: isString v && elem v values;
+    };
+
+  record =
+    fields:
+    assert isAttrs fields && all isTypeDef (attrValues fields);
+    let
+      # Map attrs directly to the verify function for performance
+      fieldVerifiers = mapAttrs (_: t: t.verify) fields;
+    in
+    {
+      name = "record";
+      verify = v: isAttrs v && all (k: fieldVerifiers ? ${k} && fieldVerifiers.${k} v.${k}) (attrNames v);
+      errors =
+        ctx: v:
+        if !isAttrs v then
+          self.errors self.attrs ctx v
+        else
+          concatMap (
+            k:
+            if fieldVerifiers ? ${k} then
+              lib.optionals (!fieldVerifiers.${k} v.${k}) (self.errors fields.${k} "${ctx}.${k}" v.${k})
+            else
+              [
+                "${ctx}: key '${k}' is unrecognized; expected one of: \n  [${
+                  concatMapStringsSep ", " (x: "'${x}'") (attrNames fields)
+                }]"
+              ]
+          ) (attrNames v);
+    };
+
+})
diff --git a/pkgs/stdenv/generic/check-meta.nix b/pkgs/stdenv/generic/check-meta.nix
index 70c009c3e83a..780e98ed3adc 100644
--- a/pkgs/stdenv/generic/check-meta.nix
+++ b/pkgs/stdenv/generic/check-meta.nix
@@ -300,7 +300,7 @@ let
 
   metaType =
     let
-      types = import ./meta-types.nix { inherit lib; };
+      types = import ../../../lib/meta-types.nix { inherit lib; };
       inherit (types)
         str
         union
diff --git a/pkgs/stdenv/generic/meta-types.nix b/pkgs/stdenv/generic/meta-types.nix
deleted file mode 100644
index 1396243e3002..000000000000
--- a/pkgs/stdenv/generic/meta-types.nix
+++ /dev/null
@@ -1,209 +0,0 @@
-{ lib }:
-# Simple internal type checks for meta.
-# This file is not a stable interface and may be changed arbitrarily.
-#
-# TODO: add a method to the module system types
-#       see https://github.com/NixOS/nixpkgs/pull/273935#issuecomment-1854173100
-let
-  inherit (lib)
-    isString
-    isInt
-    isAttrs
-    isList
-    isDerivation
-    all
-    any
-    attrNames
-    attrValues
-    concatMap
-    isFunction
-    isBool
-    concatStringsSep
-    concatMapStringsSep
-    isFloat
-    elem
-    mapAttrs
-    ;
-  isTypeDef = t: isAttrs t && t ? name && isString t.name && t ? verify && isFunction t.verify;
-in
-lib.fix (self: {
-
-  /*
-    `errors type "<context>" value` gives a list of string error messages,
-    each prefixed with "<context>: ", for why `value` is not of type `type`
-
-    Only use this if `type.verify value` is false
-
-    Types can override this by specifying their own `type.errors = ctx: value:` attribute
-
-    This is intentionally not tied into `type.verify`,
-    in order to keep the successful path as fast as possible with minimal allocations
-  */
-  errors =
-    t:
-    t.errors or (ctx: v: [
-      "${ctx}: Invalid value; expected ${t.name}, got\n    ${
-        lib.generators.toPretty { indent = "    "; } v
-      }"
-    ]);
-
-  string = {
-    name = "string";
-    verify = isString;
-  };
-  str = self.string; # Type alias
-
-  any = {
-    name = "any";
-    verify = _: true;
-  };
-
-  int = {
-    name = "int";
-    verify = isInt;
-  };
-
-  float = {
-    name = "float";
-    verify = isFloat;
-  };
-
-  bool = {
-    name = "bool";
-    verify = isBool;
-  };
-
-  attrs = {
-    name = "attrs";
-    verify = isAttrs;
-  };
-
-  list = {
-    name = "list";
-    verify = isList;
-  };
-
-  attrsOf =
-    t:
-    assert isTypeDef t;
-    let
-      inherit (t) verify;
-    in
-    {
-      name = "attrsOf<${t.name}>";
-      verify =
-        # attrsOf<any> can be optimised to just isAttrs
-        if t == self.any then isAttrs else attrs: isAttrs attrs && all verify (attrValues attrs);
-      errors =
-        ctx: attrs:
-        if !isAttrs attrs then
-          self.errors self.attrs ctx attrs
-        else
-          concatMap (
-            name: lib.optionals (!verify attrs.${name}) (self.errors t "${ctx}.${name}" attrs.${name})
-          ) (attrNames attrs);
-    };
-
-  derivation = {
-    name = "derivation";
-    verify = isDerivation;
-  };
-
-  listOf =
-    t:
-    assert isTypeDef t;
-    let
-      inherit (t) verify;
-    in
-    {
-      name = "listOf<${t.name}>";
-      verify =
-        # listOf<any> can be optimised to just isList
-        if t == self.any then isList else v: isList v && all verify v;
-      errors =
-        ctx: v:
-        if !isList v then
-          self.errors self.list ctx v
-        else
-          lib.concatMap ({ valid, errors }: errors) (
-            lib.filter ({ valid, errors }: !valid) (
-              lib.imap0 (i: el: {
-                valid = verify el;
-                errors = self.errors t "${ctx}.${toString i}" el;
-              }) v
-            )
-          );
-    };
-
-  union =
-    types:
-    assert all isTypeDef types;
-    let
-      # Store a list of functions so we don't have to pay the cost of attrset lookups at runtime.
-      funcs = map (t: t.verify) types;
-    in
-    {
-      name = "union<${concatStringsSep "," (map (t: t.name) types)}>";
-      verify = v: any (func: func v) funcs;
-    };
-
-  intersection =
-    types:
-    assert all isTypeDef types;
-    let
-      # Store a list of functions so we don't have to pay the cost of attrset lookups at runtime.
-      funcs = map (t: t.verify) types;
-    in
-    {
-      name = "intersection<${concatStringsSep "," (map (t: t.name) types)}>";
-      verify = v: all (func: func v) funcs;
-    };
-
-  not =
-    t:
-    assert isTypeDef t;
-    let
-      inherit (t) verify;
-    in
-    {
-      name = "not<${t.name}>";
-      verify = v: !(verify v);
-    };
-
-  enum =
-    values:
-    assert isList values && all isString values;
-    {
-      name = "enum<${concatStringsSep "," values}>";
-      verify = v: isString v && elem v values;
-    };
-
-  record =
-    fields:
-    assert isAttrs fields && all isTypeDef (attrValues fields);
-    let
-      # Map attrs directly to the verify function for performance
-      fieldVerifiers = mapAttrs (_: t: t.verify) fields;
-    in
-    {
-      name = "record";
-      verify = v: isAttrs v && all (k: fieldVerifiers ? ${k} && fieldVerifiers.${k} v.${k}) (attrNames v);
-      errors =
-        ctx: v:
-        if !isAttrs v then
-          self.errors self.attrs ctx v
-        else
-          concatMap (
-            k:
-            if fieldVerifiers ? ${k} then
-              lib.optionals (!fieldVerifiers.${k} v.${k}) (self.errors fields.${k} "${ctx}.${k}" v.${k})
-            else
-              [
-                "${ctx}: key '${k}' is unrecognized; expected one of: \n  [${
-                  concatMapStringsSep ", " (x: "'${x}'") (attrNames fields)
-                }]"
-              ]
-          ) (attrNames v);
-    };
-
-})
diff --git a/pkgs/stdenv/generic/problems.nix b/pkgs/stdenv/generic/problems.nix
index 0f03c393e384..114d586c0df6 100644
--- a/pkgs/stdenv/generic/problems.nix
+++ b/pkgs/stdenv/generic/problems.nix
@@ -242,7 +242,7 @@ rec {
   # The type for meta.problems
   problemsType =
     let
-      types = import ./meta-types.nix { inherit lib; };
+      types = import ../../../lib/meta-types.nix { inherit lib; };
       inherit (types)
         str
         listOf
