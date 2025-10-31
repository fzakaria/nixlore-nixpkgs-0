From: "Elisha Hastings" <tshakah@gmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] lib.strings: Add toPascalCase, toKebabCase and toSnakeCase
Date: Fri, 31 Oct 2025 15:01:13 +0000
Message-ID: <457268.patch.fe90814e1f10@nixpkgs.nixlore.dev>
In-Reply-To: <457268@nixpkgs.nixlore.dev>
References: <457268@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/457268/commits/fe90814e1f107c24b82edbb88f13bc2c442510bb
X-GitHub-Login: tshakah
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

These round out the string coversions to handle any of the most common
formats. I'm adding these as I require two of them to simplify some
modules I'm writing, and it would be odd to leave out the
third.
---
 lib/default.nix    |   3 +
 lib/strings.nix    | 163 +++++++++++++++++++++++++++++++++++++++++++++
 lib/tests/misc.nix |  81 ++++++++++++++++++++++
 3 files changed, 247 insertions(+)

diff --git a/lib/default.nix b/lib/default.nix
index e10332ca58dd..1baef10b2942 100644
--- a/lib/default.nix
+++ b/lib/default.nix
@@ -349,6 +349,9 @@ let
         toLower
         toUpper
         toCamelCase
+        toSnakeCase
+        toPascalCase
+        toKebabCase
         toSentenceCase
         addContextFrom
         splitString
diff --git a/lib/strings.nix b/lib/strings.nix
index 5d3183bcef06..df4ae727925e 100644
--- a/lib/strings.nix
+++ b/lib/strings.nix
@@ -1619,6 +1619,169 @@ rec {
       concatStrings (map (addContextFrom str) ([ first ] ++ rest))
     );
 
+  /**
+    Converts a string to snake_case. Handles camelCase, PascalCase,
+    kebab-case strings as well as strings delimited by spaces.
+
+    # Inputs
+
+    `string`
+    : The string to convert to snake_case
+
+    # Type
+
+    ```
+    toSnakeCase :: string -> string
+    ```
+
+    # Examples
+    :::{.example}
+    ## `lib.strings.toSnakeCase` usage example
+
+    ```nix
+    toSnakeCase "hello-world"
+    => "hello_world"
+    toSnakeCase "helloWorld"
+    => "hello_world"
+    toSnakeCase "hello world"
+    => "hello_world"
+    toSnakeCase "HelloWorld"
+    => "hello_world"
+    ```
+
+    :::
+  */
+  toSnakeCase =
+    str:
+    lib.throwIfNot (isString str) "toSnakeCase does only accepts string values, but got ${typeOf str}" (
+      let
+        separators = splitStringBy (
+          prev: curr:
+          elem curr [
+            "-"
+            "_"
+            " "
+          ]
+        ) false str;
+
+        parts = lib.flatten (
+          map (splitStringBy (
+            prev: curr: match "[a-z]" prev != null && match "[A-Z]" curr != null
+          ) true) separators
+        );
+      in
+      join "_" (map (addContextFrom str) (map toLower parts))
+    );
+
+  /**
+    Converts a string to PascalCase. Handles camelCase, snake_case,
+    kebab-case strings as well as strings delimited by spaces.
+
+    # Inputs
+
+    `string`
+    : The string to convert to PascalCase
+
+    # Type
+
+    ```
+    toPascalCase :: string -> string
+    ```
+
+    # Examples
+    :::{.example}
+    ## `lib.strings.toPascalCase` usage example
+
+    ```nix
+    toPascalCase "hello-world"
+    => "HelloWorld"
+    toPascalCase "helloWorld"
+    => "HelloWorld"
+    toPascalCase "hello world"
+    => "HelloWorld"
+    toPascalCase "hello_world"
+    => "HelloWorld"
+    ```
+
+    :::
+  */
+  toPascalCase =
+    str:
+    lib.throwIfNot (isString str) "toPascalCase does only accepts string values, but got ${typeOf str}"
+      (
+        let
+          separators = splitStringBy (
+            prev: curr:
+            elem curr [
+              "-"
+              "_"
+              " "
+            ]
+          ) false str;
+
+          parts = lib.flatten (
+            map (splitStringBy (
+              prev: curr: match "[a-z]" prev != null && match "[A-Z]" curr != null
+            ) true) separators
+          );
+        in
+        concatStrings (map (addContextFrom str) (map toSentenceCase parts))
+      );
+
+  /**
+    Converts a string to kebab-case. Handles camelCase, snake_case,
+    PascalCase strings as well as strings delimited by spaces.
+
+    # Inputs
+
+    `string`
+    : The string to convert to kebab-case
+
+    # Type
+
+    ```
+    toKebabCase :: string -> string
+    ```
+
+    # Examples
+    :::{.example}
+    ## `lib.strings.toKebabCase` usage example
+
+    ```nix
+    toKebabCase "HelloWorld"
+    => "hello-world"
+    toKebabCase "helloWorld"
+    => "hello-world"
+    toKebabCase "hello world"
+    => "hello-world"
+    toKebabCase "hello_world"
+    => "hello-world"
+    ```
+
+    :::
+  */
+  toKebabCase =
+    str:
+    lib.throwIfNot (isString str) "toKebabCase does only accepts string values, but got ${typeOf str}" (
+      let
+        separators = splitStringBy (
+          prev: curr:
+          elem curr [
+            "-"
+            "_"
+            " "
+          ]
+        ) false str;
+
+        parts = lib.flatten (
+          map (splitStringBy (
+            prev: curr: match "[a-z]" prev != null && match "[A-Z]" curr != null
+          ) true) separators
+        );
+      in
+      join "-" (map (addContextFrom str) (map toLower parts))
+    );
+
   /**
     Appends string context from string like object `src` to `target`.
 
diff --git a/lib/tests/misc.nix b/lib/tests/misc.nix
index 2ec670262649..1ef47b7e583c 100644
--- a/lib/tests/misc.nix
+++ b/lib/tests/misc.nix
@@ -1016,6 +1016,87 @@ runTests {
 
   testToCamelCasePath = testingThrow (strings.toCamelCase ./.);
 
+  testToSnakeCase = {
+    expr = strings.toSnakeCase "Hello world";
+    expected = "hello_world";
+  };
+
+  testToSnakeCaseFromSnake = {
+    expr = strings.toSnakeCase "hello_world";
+    expected = "hello_world";
+  };
+
+  testToSnakeCaseFromKebab = {
+    expr = strings.toSnakeCase "hello-world";
+    expected = "hello_world";
+  };
+
+  testToSnakeCaseFromCamel = {
+    expr = strings.toSnakeCase "helloWorld";
+    expected = "hello_world";
+  };
+
+  testToSnakeCaseFromPascal = {
+    expr = strings.toSnakeCase "HelloWorld";
+    expected = "hello_world";
+  };
+
+  testToSnakeCasePath = testingThrow (strings.toSnakeCase ./.);
+
+  testToPascalCase = {
+    expr = strings.toPascalCase "Hello world";
+    expected = "HelloWorld";
+  };
+
+  testToPascalCaseFromSnake = {
+    expr = strings.toPascalCase "hello_world";
+    expected = "HelloWorld";
+  };
+
+  testToPascalCaseFromKebab = {
+    expr = strings.toPascalCase "hello-world";
+    expected = "HelloWorld";
+  };
+
+  testToPascalCaseFromCamel = {
+    expr = strings.toPascalCase "helloWorld";
+    expected = "HelloWorld";
+  };
+
+  testToPascalCaseFromPascal = {
+    expr = strings.toPascalCase "HelloWorld";
+    expected = "HelloWorld";
+  };
+
+  testToPascalCasePath = testingThrow (strings.toPascalCase ./.);
+
+  testToKebabCase = {
+    expr = strings.toKebabCase "Hello world";
+    expected = "hello-world";
+  };
+
+  testToKebabCaseFromSnake = {
+    expr = strings.toKebabCase "hello_world";
+    expected = "hello-world";
+  };
+
+  testToKebabCaseFromKebab = {
+    expr = strings.toKebabCase "hello-world";
+    expected = "hello-world";
+  };
+
+  testToKebabCaseFromCamel = {
+    expr = strings.toKebabCase "helloWorld";
+    expected = "hello-world";
+  };
+
+  testToKebabCaseFromPascal = {
+    expr = strings.toKebabCase "HelloWorld";
+    expected = "hello-world";
+  };
+
+  testToKebabCasePath = testingThrow (strings.toKebabCase ./.);
+
   testToInt = testAllTrue [
     # Naive
     (123 == toInt "123")
