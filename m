From: "Johannes Kirschbauer" <hsjobeki@gmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] lib: init strings.join
Date: Fri, 26 Sep 2025 08:57:38 +0000
Message-ID: <446278.patch.b37ac6a920b2@nixpkgs.nixlore.dev>
In-Reply-To: <446278@nixpkgs.nixlore.dev>
References: <446278@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/446278/commits/b37ac6a920b2287839fbd9f87c9071fb9d5150d9
X-GitHub-Login: hsjobeki
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 lib/default.nix    |  1 +
 lib/strings.nix    | 30 ++++++++++++++++++++++++++++++
 lib/tests/misc.nix | 10 ++++++++++
 3 files changed, 41 insertions(+)

diff --git a/lib/default.nix b/lib/default.nix
index 3eb2ecc308a4..de38409b8c67 100644
--- a/lib/default.nix
+++ b/lib/default.nix
@@ -331,6 +331,7 @@ let
         hasInfix
         hasPrefix
         hasSuffix
+        join
         stringToCharacters
         stringAsChars
         escape
diff --git a/lib/strings.nix b/lib/strings.nix
index 359e1a4cd8db..9e091d40b12e 100644
--- a/lib/strings.nix
+++ b/lib/strings.nix
@@ -41,6 +41,36 @@ rec {
     unsafeDiscardStringContext
     ;
 
+  /**
+    Concatenates a list of strings with a separator between each element.
+
+    # Inputs
+
+    `sep`
+    : Separator to add between elements
+
+    `list`
+    : List of strings that will be joined
+
+    # Type
+
+    ```
+    join :: string -> [ string ] -> string
+    ```
+
+    # Examples
+    :::{.example}
+    ## `lib.strings.join` usage example
+
+    ```nix
+    join ", " ["foo" "bar"]
+    => "foo, bar"
+    ```
+
+    :::
+  */
+  join = builtins.concatStringsSep;
+
   /**
     Concatenate a list of strings.
 
diff --git a/lib/tests/misc.nix b/lib/tests/misc.nix
index a9c78defdffb..e36e2d128d3d 100644
--- a/lib/tests/misc.nix
+++ b/lib/tests/misc.nix
@@ -69,6 +69,7 @@ let
     id
     ifilter0
     isStorePath
+    join
     lazyDerivation
     length
     lists
@@ -435,6 +436,15 @@ runTests {
 
   # STRINGS
 
+  testJoin = {
+    expr = join "," [
+      "a"
+      "b"
+      "c"
+    ];
+    expected = "a,b,c";
+  };
+
   testConcatMapStrings = {
     expr = concatMapStrings (x: x + ";") [
       "a"
