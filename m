From: "Lukas Wurzinger" <lukas@wrz.one>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/2] lib/cli: fix ambiguity in toCommandLineGNU
Date: Fri, 27 Feb 2026 17:36:56 +0000
Message-ID: <494884.patch.6e47540d4005@nixpkgs.nixlore.dev>
In-Reply-To: <494884@nixpkgs.nixlore.dev>
References: <494884@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/494884/commits/6e47540d400521bcd959fb713cf1b69df3be3867
X-GitHub-Login: trueNAHO
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 lib/cli.nix        | 139 ++++++++++++++++++++++++++++++++++++++++++---
 lib/tests/misc.nix |  48 ++++++++++++++++
 2 files changed, 180 insertions(+), 7 deletions(-)

diff --git a/lib/cli.nix b/lib/cli.nix
index fe2a03a7beef..0e584026f897 100644
--- a/lib/cli.nix
+++ b/lib/cli.nix
@@ -208,26 +208,44 @@ rec {
 
     : A function that turns the option argument into a string.
 
+    `detachArg`
+
+    : A function that determines whether the option should be separated from its
+      argument.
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
+      s = "";
     }
     => [
       "--data={\"id\":0}"
       "-es/a/b/"
       "-es/b/c/"
       "-i.bak"
+      "-s"
       "--testsuite=unit"
       "--testsuite=integration"
       "-v"
@@ -235,7 +253,107 @@ rec {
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
+            "n"
+            "s"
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
+        s = "";
+      }
+    => [
+      "--data={\"id\":0}"
+      "-es/a/b/"
+      "-es/b/c/"
+      "-i.bak"
+      "-s"
+      ""
+      "--testsuite=unit"
+      "--testsuite=integration"
+      "-v"
+      "--verbose"
+      "--verbose"
+    ]
+    ```
+    :::
+
+    :::{.example}
+    ## `lib.cli.toCommandLineGNU` usage with `detachArg` for all options
+
+    ```nix
+    lib.cli.toCommandLineGNU
+      {
+        detachArg = _: true;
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
+        s = "";
+      }
+    => [
+      "--data"
+      "{\"id\":0}"
+      "-e"
+      "s/a/b/"
+      "-e"
+      "s/b/c/"
+      "-i"
+      ".bak"
+      "-s"
+      ""
+      "--testsuite"
+      "unit"
+      "--testsuite"
+      "integration"
+      "-v"
+      "--verbose"
+      "--verbose"
+    ]
+    ```
     :::
   */
   toCommandLineGNU =
@@ -243,11 +361,18 @@ rec {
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
index 4223f517b839..0901bd55cdd0 100644
--- a/lib/tests/misc.nix
+++ b/lib/tests/misc.nix
@@ -3297,6 +3297,54 @@ runTests {
     ];
   };
 
+  testToCommandLineGNUWithDetachArg = {
+    expr =
+      cli.toCommandLineGNU
+        {
+          detachArg =
+            optionName:
+            builtins.elem optionName [
+              "n"
+              "s"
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
+          s = "";
+        };
+
+    expected = [
+      "--data={\"id\":0}"
+      "-es/a/b/"
+      "-es/b/c/"
+      "-i.bak"
+      "-s"
+      ""
+      "--testsuite=unit"
+      "--testsuite=integration"
+      "-v"
+      "--verbose"
+      "--verbose"
+    ];
+  };
+
   testSanitizeDerivationNameLeadingDots = testSanitizeDerivationName {
     name = "..foo";
     expected = "foo";
