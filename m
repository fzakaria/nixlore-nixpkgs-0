From: "Lukas Wurzinger" <lukas@wrz.one>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] lib/cli: add detachArg to toCommandLineGNU
Date: Sat, 28 Feb 2026 15:58:43 +0000
Message-ID: <495240.patch.62d29d545757@nixpkgs.nixlore.dev>
In-Reply-To: <495240@nixpkgs.nixlore.dev>
References: <495240@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/495240/commits/62d29d545757a2c94e9917951f0ac6685832d8bf
X-GitHub-Login: lukaswrz
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 lib/cli.nix        | 99 ++++++++++++++++++++++++++++++++++++++++++----
 lib/tests/misc.nix | 58 +++++++++++++++++----------
 2 files changed, 130 insertions(+), 27 deletions(-)

diff --git a/lib/cli.nix b/lib/cli.nix
index fe2a03a7beef..5327a47d0d06 100644
--- a/lib/cli.nix
+++ b/lib/cli.nix
@@ -208,26 +208,50 @@ rec {
 
     : A function that turns the option argument into a string.
 
+    `detachArg`
+
+    : A function that determines whether the option should be separated from its
+      argument. The use of this option is generally discouraged, except in the
+      case of short options which require an argument, or programs which don't
+      support the `-ovalue`/`--option=value` syntax at all.
+
     # Examples
 
     :::{.example}
-    ## `lib.cli.toCommandLineGNU` usage example
+    ## `lib.cli.toCommandLineGNU` basic usage example
 
     ```nix
-    lib.cli.toCommandLineGNU {} {
+    lib.cli.toCommandLineGNU { } {
       v = true;
-      verbose = [true true false null];
+      verbose = [
+        true
+        true
+        false
+        null
+      ];
       i = ".bak";
-      testsuite = ["unit" "integration"];
-      e = ["s/a/b/" "s/b/c/"];
+      testsuite = [
+        "unit"
+        "integration"
+      ];
+      e = [
+        "s/a/b/"
+        "s/b/c/"
+      ];
       n = false;
-      data = builtins.toJSON {id = 0;};
+      data = builtins.toJSON { id = 0; };
+      p = "";
+      P = "";
+      prompt = "";
     }
     => [
+      "-P"
       "--data={\"id\":0}"
       "-es/a/b/"
       "-es/b/c/"
       "-i.bak"
+      "-p"
+      "--prompt="
       "--testsuite=unit"
       "--testsuite=integration"
       "-v"
@@ -235,7 +259,61 @@ rec {
       "--verbose"
     ]
     ```
+    :::
 
+    :::{.example}
+    ## `lib.cli.toCommandLineGNU` usage with `detachArg`
+
+    ```nix
+    lib.cli.toCommandLineGNU
+      {
+        detachArg =
+          optionName:
+          builtins.elem optionName [
+            "p"
+            "prompt"
+          ];
+      }
+      {
+        v = true;
+        verbose = [
+          true
+          true
+          false
+          null
+        ];
+        i = ".bak";
+        testsuite = [
+          "unit"
+          "integration"
+        ];
+        e = [
+          "s/a/b/"
+          "s/b/c/"
+        ];
+        n = false;
+        data = builtins.toJSON { id = 0; };
+        p = "";
+        P = "";
+        prompt = "";
+      };
+    => [
+      "-P"
+      "--data={\"id\":0}"
+      "-es/a/b/"
+      "-es/b/c/"
+      "-i.bak"
+      "-p"
+      ""
+      "--prompt"
+      ""
+      "--testsuite=unit"
+      "--testsuite=integration"
+      "-v"
+      "--verbose"
+      "--verbose"
+    ]
+    ```
     :::
   */
   toCommandLineGNU =
@@ -243,11 +321,18 @@ rec {
       isLong ? optionName: stringLength optionName > 1,
       explicitBool ? false,
       formatArg ? mkValueString,
+      detachArg ? _: false,
     }:
     let
       optionFormat = optionName: {
         option = if isLong optionName then "--${optionName}" else "-${optionName}";
-        sep = if isLong optionName then "=" else "";
+        sep =
+          if detachArg optionName then
+            null
+          else if isLong optionName then
+            "="
+          else
+            "";
         inherit explicitBool formatArg;
       };
     in
diff --git a/lib/tests/misc.nix b/lib/tests/misc.nix
index e118461a3d35..9693bc004cfa 100644
--- a/lib/tests/misc.nix
+++ b/lib/tests/misc.nix
@@ -3321,32 +3321,50 @@ runTests {
   };
 
   testToCommandLineGNU = {
-    expr = cli.toCommandLineGNU { } {
-      v = true;
-      verbose = [
-        true
-        true
-        false
-        null
-      ];
-      i = ".bak";
-      testsuite = [
-        "unit"
-        "integration"
-      ];
-      e = [
-        "s/a/b/"
-        "s/b/c/"
-      ];
-      n = false;
-      data = builtins.toJSON { id = 0; };
-    };
+    expr =
+      cli.toCommandLineGNU
+        {
+          detachArg =
+            optionName:
+            builtins.elem optionName [
+              "p"
+              "prompt"
+            ];
+        }
+        {
+          v = true;
+          verbose = [
+            true
+            true
+            false
+            null
+          ];
+          i = ".bak";
+          testsuite = [
+            "unit"
+            "integration"
+          ];
+          e = [
+            "s/a/b/"
+            "s/b/c/"
+          ];
+          n = false;
+          data = builtins.toJSON { id = 0; };
+          p = "";
+          P = "";
+          prompt = "";
+        };
 
     expected = [
+      "-P"
       "--data={\"id\":0}"
       "-es/a/b/"
       "-es/b/c/"
       "-i.bak"
+      "-p"
+      ""
+      "--prompt"
+      ""
       "--testsuite=unit"
       "--testsuite=integration"
       "-v"
