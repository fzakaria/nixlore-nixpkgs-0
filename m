From: "Lukas Wurzinger" <lukas@wrz.one>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/2] lib/cli: add listRepr to toCommandLine
Date: Thu, 10 Sep 2026 14:46:08 +0000
Message-ID: <561936.patch.1565666795d2@nixpkgs.nixlore.dev>
In-Reply-To: <561936@nixpkgs.nixlore.dev>
References: <561936@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/561936/commits/1565666795d264cd69e025e440982cc360c492cf
X-GitHub-Login: lukaswrz
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 lib/cli.nix        | 177 +++++++++++++++++++++++++++-------------
 lib/tests/misc.nix | 199 +++++++++++++++++++++++++++++++++++++--------
 2 files changed, 288 insertions(+), 88 deletions(-)

diff --git a/lib/cli.nix b/lib/cli.nix
index fe2a03a7beef..61342dff0ccc 100644
--- a/lib/cli.nix
+++ b/lib/cli.nix
@@ -2,15 +2,18 @@
 
 let
   inherit (lib)
+    attrNames
     concatLists
     concatMap
     escapeShellArgs
     isBool
     isList
+    join
     mapAttrsToList
     oldestSupportedReleaseIsAtLeast
     optional
     stringLength
+    throwIf
     warnIf
     ;
   inherit (lib.generators) mkValueStringDefault;
@@ -266,14 +269,26 @@ rec {
   /**
     Converts an attribute set into a list of command-line arguments.
 
-    This is the most general command-line construction helper in `lib.cli`.
-    It is parameterized by an `optionFormat` function, which defines how each
+    This is the most general command-line conversion function in `lib.cli`. It
+    is parameterized by an `optionFormat` function, which defines how each
     option name and its value are rendered.
 
-    All other helpers in this file are thin wrappers around this function.
+    # Type
 
-    `toCommandLine` returns a *flat list of strings*, suitable for use as `argv`
-    arguments or for further processing (e.g. shell escaping).
+    ```
+    toCommandLine ::
+      (
+        String ->
+          {
+            option :: String,
+            sep :: String | Null,
+            explicitBool :: Bool,
+            formatArg :: Any -> String,
+            listRepr :: "repeat" | "join" | "spread",
+            splitList :: [Any] -> [[Any]],
+          }
+      ) -> AttrSet -> [String]
+    ```
 
     # Inputs
 
@@ -285,38 +300,61 @@ rec {
 
       The returned attribute set must contain:
 
-      - `option` (string):
-        The option flag itself, e.g. `"-v"` or `"--verbose"`.
+      - `option`:
+        The option string, e.g. `"-v"` or `"--verbose"`.
 
-      - `sep` (string or null):
-        How to separate the option from its argument.
-        If `null`, the option and its argument are returned as two separate
-        list elements.
-        If a string (e.g. `"="`), the option and argument are concatenated.
+      - `sep`:
+        How to separate the option from its argument. If `null`, the option and
+        its argument are returned as two separate list elements. If a string
+        (e.g. `"="`), the option and argument are concatenated.
 
-      - `explicitBool` (bool):
+      - `explicitBool`:
         Controls how boolean values are handled:
+
         - `false`:
-          `true` emits only the option flag, `false` emits nothing.
+          `true` emits only the option string (e.g. `"-v"` or `"--verbose"`),
+          `false` emits nothing.
         - `true`:
-          both `true` and `false` are rendered as explicit arguments via
-          `formatArg`.
+          Both `true` and `false` are rendered as explicit arguments via
+          `formatArg`, e.g. `--debug=true` or `--escape=false`.
 
-      Optional fields:
-
-      - `formatArg`:
-        Converts the option value to a string.
+      - `formatArg` (optional):
+        Converts the option argument to a string.
         Defaults to `lib.generators.mkValueStringDefault { }`.
 
+      - `listRepr` (optional):
+        Specifies which representation should be used for lists:
+
+        - `"repeat"`:
+          Repeats the option with different values, e.g.:
+          `--option=foo --option=bar --option=baz`.
+        - `"join"`:
+          Passes the list of arguments into `formatArg`, e.g.:
+          `--option=foo,bar,baz`.
+        - `"spread"`:
+          Outputs the option once and spreads the arguments after it, e.g.:
+          `--option foo bar baz`.
+          The behavior of this representation can be customized via the
+          `splitList` function. `sep` is treated as if it were `null`.
+
+        Defaults to `"repeat"`.
+
+      - `splitList` (optional):
+        The function that will be applied to a top-level list when `listRepr` is
+        `"spread"`. This function can be used to, for example, split the list
+        into lists of 2 elements each if each use of the option only accepts 2
+        arguments.
+        Defaults to `list: [ list ]`.
+
     `attrs`
 
     : An attribute set mapping option names to values.
 
-      Supported value types:
-      - null: omitted entirely
-      - bool: handled according to `explicitBool`
-      - list: each element is rendered as a separate occurrence of the option
-      - any other value: rendered as a single option argument
+      Value types:
+      - `Null`: Omitted entirely.
+      - `Bool`: Handled according to `explicitBool`.
+      - `List`: Handled according to `listRepr`.
+      - Anything else is rendered as a single option argument via `formatArg`.
 
       Empty attribute names are rejected.
 
@@ -377,18 +415,18 @@ rec {
       optionFormat =
         optionName:
         let
-          isLong = builtins.stringLength optionName > 1;
+          isLong = lib.stringLength optionName > 1;
         in
-        {
+        rec {
           option = if isLong then "--${optionName}" else "-${optionName}";
           sep = if isLong then "=" else null;
           explicitBool = true;
           formatArg =
-            value:
-            if builtins.isAttrs value then
-              builtins.toJSON value
-            else
-              lib.generators.mkValueStringDefault { } value;
+            let
+              f = value: if lib.isString value then value else lib.toJSON value;
+            in
+            value: if listRepr == "join" && lib.isList value then lib.join "," (map f value) else f value;
+          listRepr = if optionName == "tags" then "join" else "repeat";
         };
     in
     lib.cli.toCommandLine optionFormat {
@@ -409,12 +447,17 @@ rec {
         id = 0;
         name = "test";
       };
+      tags = [
+        "foo"
+        "bar"
+      ];
     }
     => [
       "--data={\"id\":0,\"name\":\"test\"}"
       "-n"
       "false"
       "--output=result.txt"
+      "--tags=foo,bar"
       "--testsuite=unit"
       "--testsuite=integration"
       "-v"
@@ -436,39 +479,63 @@ rec {
     optionFormat:
     let
       handlePair =
-        k: v:
-        if k == "" then
-          throw "lib.cli.toCommandLine only accepts non-empty option names."
-        else if isList v then
-          concatMap (handleOption k) v
+        spec: name: value:
+        throwIf (name == "") "lib.cli.toCommandLine only accepts non-empty option names." (
+          concatMap (renderOption spec) (prepareValue spec value)
+        );
+
+      prepareValue =
+        spec: value:
+        if !isList value then
+          [ value ]
         else
-          handleOption k v;
-
-      handleOption = k: renderOption (optionFormat k) k;
+          let
+            reprs = {
+              repeat = value;
+              join = [ value ];
+              spread = spec.splitList value;
+            };
+          in
+          reprs.${spec.listRepr}
+            or (throw "lib.cli.toCommandline requires that listRepr is one of: ${join ", " (attrNames reprs)}");
 
       renderOption =
-        {
-          option,
-          sep,
-          explicitBool,
-          formatArg ? mkValueString,
-        }:
-        k: v:
-        if v == null || (!explicitBool && v == false) then
+        spec: value:
+        if value == null || (!spec.explicitBool && value == false) then
           [ ]
-        else if !explicitBool && v == true then
-          [ option ]
+        else if !spec.explicitBool && value == true then
+          [ spec.option ]
+        else if isList value && spec.listRepr == "spread" then
+          [ spec.option ] ++ (map spec.formatArg value)
         else
           let
-            arg = formatArg v;
+            arg = spec.formatArg value;
           in
-          if sep != null then
-            [ "${option}${sep}${arg}" ]
+          if spec.sep != null then
+            [ "${spec.option}${spec.sep}${arg}" ]
           else
             [
-              option
+              spec.option
               arg
             ];
+
+      toSpec =
+        optionName:
+        (
+          {
+            option,
+            sep,
+            explicitBool,
+            formatArg ? mkValueString,
+            listRepr ? "repeat",
+            splitList ? list: [ list ],
+          }@spec:
+          {
+            inherit formatArg listRepr splitList;
+          }
+          // spec
+        )
+          (optionFormat optionName);
     in
-    attrs: concatLists (mapAttrsToList handlePair attrs);
+    attrs: concatLists (mapAttrsToList (name: handlePair (toSpec name) name) attrs);
 }
diff --git a/lib/tests/misc.nix b/lib/tests/misc.nix
index e118461a3d35..a38804a0113f 100644
--- a/lib/tests/misc.nix
+++ b/lib/tests/misc.nix
@@ -45,6 +45,7 @@ let
     concatStrings
     concatStringsSep
     const
+    drop
     escapeXML
     evalModules
     extends
@@ -56,6 +57,7 @@ let
     foldl'
     foldlAttrs
     foldr
+    fromHexString
     functionArgs
     generators
     genList
@@ -66,6 +68,7 @@ let
     groupBy'
     hasAttrByPath
     hasInfix
+    hasPrefix
     id
     ifilter0
     isFunction
@@ -79,11 +82,13 @@ let
     makeIncludePath
     makeOverridable
     mapAttrs
+    mapAttrs'
     mapAttrsToListRecursive
     mapAttrsToListRecursiveCond
     mapCartesianProduct
     matchAttrs
     mergeAttrs
+    mergeAttrsList
     meta
     mod
     nameValuePair
@@ -112,7 +117,6 @@ let
     toBaseDigits
     toExtension
     toHexString
-    fromHexString
     toInt
     toIntBase10
     toShellVars
@@ -3278,45 +3282,174 @@ runTests {
   testToCommandLine = {
     expr =
       let
-        optionFormat = optionName: {
+        optionFormat = optionName: rec {
           option = "-${optionName}";
           sep = "=";
           explicitBool = true;
+          listRepr =
+            if hasPrefix "join-" optionName then
+              "join"
+            else if hasPrefix "spread-" optionName then
+              "spread"
+            else
+              "repeat";
+          formatArg =
+            let
+              f = value: if lib.isString value then value else builtins.toJSON value;
+            in
+            value: if listRepr == "join" && lib.isList value then join "," (map f value) else f value;
+          splitList =
+            let
+              chunk = n: list: if list == [ ] then [ ] else [ (take n list) ] ++ chunk n (drop n list);
+            in
+            chunk 2;
         };
+
+        prefixedTestData =
+          prefix:
+          mapAttrs' (name: value: nameValuePair (prefix + name) value) {
+            zero = 0;
+            int = -42;
+            float = 3.14;
+            true = true;
+            false = false;
+            null = null;
+            empty-string = "";
+            string = "foo";
+            multiline-string = ''
+              foo
+              bar
+            '';
+            empty-attrs = { };
+            attrs = {
+              foo = "bar";
+              baz = "qux";
+            };
+            empty-list = [ ];
+            list-of-strings = [
+              "foo"
+              "bar"
+              "baz"
+            ];
+            list-of-bools = [
+              true
+              true
+              false
+              true
+            ];
+            list-of-any = [
+              0
+              1
+              true
+              true
+              false
+              true
+              null
+              ""
+              "foo"
+              {
+                foo = "bar";
+                baz = "qux";
+              }
+              [
+                "foo"
+                "bar"
+                "baz"
+                [
+                  "foo"
+                  "bar"
+                  "baz"
+                ]
+              ]
+            ];
+          };
       in
-      cli.toCommandLine optionFormat {
-        v = true;
-        verbose = [
-          true
-          true
-          false
-          null
-        ];
-        i = ".bak";
-        testsuite = [
-          "unit"
-          "integration"
-        ];
-        e = [
-          "s/a/b/"
-          "s/b/c/"
-        ];
-        n = false;
-        data = builtins.toJSON { id = 0; };
-      };
+      cli.toCommandLine optionFormat (mergeAttrsList [
+        (prefixedTestData "default-")
+        (prefixedTestData "join-")
+        (prefixedTestData "spread-")
+      ]);
 
     expected = [
-      "-data={\"id\":0}"
-      "-e=s/a/b/"
-      "-e=s/b/c/"
-      "-i=.bak"
-      "-n=false"
-      "-testsuite=unit"
-      "-testsuite=integration"
-      "-v=true"
-      "-verbose=true"
-      "-verbose=true"
-      "-verbose=false"
+      "-default-attrs={\"baz\":\"qux\",\"foo\":\"bar\"}"
+      "-default-empty-attrs={}"
+      "-default-empty-string="
+      "-default-false=false"
+      "-default-float=3.14"
+      "-default-int=-42"
+      "-default-list-of-any=0"
+      "-default-list-of-any=1"
+      "-default-list-of-any=true"
+      "-default-list-of-any=true"
+      "-default-list-of-any=false"
+      "-default-list-of-any=true"
+      "-default-list-of-any="
+      "-default-list-of-any=foo"
+      "-default-list-of-any={\"baz\":\"qux\",\"foo\":\"bar\"}"
+      "-default-list-of-any=[\"foo\",\"bar\",\"baz\",[\"foo\",\"bar\",\"baz\"]]"
+      "-default-list-of-bools=true"
+      "-default-list-of-bools=true"
+      "-default-list-of-bools=false"
+      "-default-list-of-bools=true"
+      "-default-list-of-strings=foo"
+      "-default-list-of-strings=bar"
+      "-default-list-of-strings=baz"
+      "-default-multiline-string=foo\nbar\n"
+      "-default-string=foo"
+      "-default-true=true"
+      "-default-zero=0"
+      "-join-attrs={\"baz\":\"qux\",\"foo\":\"bar\"}"
+      "-join-empty-attrs={}"
+      "-join-empty-list="
+      "-join-empty-string="
+      "-join-false=false"
+      "-join-float=3.14"
+      "-join-int=-42"
+      "-join-list-of-any=0,1,true,true,false,true,null,,foo,{\"baz\":\"qux\",\"foo\":\"bar\"},[\"foo\",\"bar\",\"baz\",[\"foo\",\"bar\",\"baz\"]]"
+      "-join-list-of-bools=true,true,false,true"
+      "-join-list-of-strings=foo,bar,baz"
+      "-join-multiline-string=foo\nbar\n"
+      "-join-string=foo"
+      "-join-true=true"
+      "-join-zero=0"
+      "-spread-attrs={\"baz\":\"qux\",\"foo\":\"bar\"}"
+      "-spread-empty-attrs={}"
+      "-spread-empty-string="
+      "-spread-false=false"
+      "-spread-float=3.14"
+      "-spread-int=-42"
+      "-spread-list-of-any"
+      "0"
+      "1"
+      "-spread-list-of-any"
+      "true"
+      "true"
+      "-spread-list-of-any"
+      "false"
+      "true"
+      "-spread-list-of-any"
+      "null"
+      ""
+      "-spread-list-of-any"
+      "foo"
+      "{\"baz\":\"qux\",\"foo\":\"bar\"}"
+      "-spread-list-of-any"
+      "[\"foo\",\"bar\",\"baz\",[\"foo\",\"bar\",\"baz\"]]"
+      "-spread-list-of-bools"
+      "true"
+      "true"
+      "-spread-list-of-bools"
+      "false"
+      "true"
+      "-spread-list-of-strings"
+      "foo"
+      "bar"
+      "-spread-list-of-strings"
+      "baz"
+      "-spread-multiline-string=foo\nbar\n"
+      "-spread-string=foo"
+      "-spread-true=true"
+      "-spread-zero=0"
     ];
   };
 
