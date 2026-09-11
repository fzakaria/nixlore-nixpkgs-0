From: "jopejoe1" <jopejoe1@missing.ninja>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] lib.licenses: improve doc-comments
Date: Fri, 11 Sep 2026 13:05:14 +0000
Message-ID: <562286.patch.295b7d18054e@nixpkgs.nixlore.dev>
In-Reply-To: <562286@nixpkgs.nixlore.dev>
References: <562286@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/562286/commits/295b7d18054ea572227bab5da0830253f5b9b4bf
X-GitHub-Login: jopejoe1
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

I was missing some understanding about the structure of doc-comments as
I wrote these improved thes with a better understanding of how those get rendered.
---
 lib/licenses/helpers.nix   | 128 +++++++++++++++++++++++--------------
 lib/licenses/operators.nix |  76 +++++++++++++---------
 2 files changed, 125 insertions(+), 79 deletions(-)

diff --git a/lib/licenses/helpers.nix b/lib/licenses/helpers.nix
index 37721489f77a..b0a4b492df8c 100644
--- a/lib/licenses/helpers.nix
+++ b/lib/licenses/helpers.nix
@@ -22,22 +22,31 @@ rec {
   /**
     Evaluate a license expression for a given predicate.
 
-    # Example
+    # Inputs
+
+    `predicate`
+    : Predicate which should get used for checking licenses
+
+    `permissive`
+    : Whether to apply checks permissive or reciprocal
+
+    `license`
+    : License expression which should be evaluated
 
-    ```nix
-    evaluateProperty (x: x.free) true (with lib.licenses; AND [ ncsa (WITH asl20 llvm-exception) ])
-    ```
     # Type
 
     ```
-    evaluateProperty :: Function -> Bool -> AttrSet -> Bool
+    evaluateProperty :: (a -> Bool) -> Bool -> { [String] :: a } -> Bool
     ```
 
-    # Arguments
+    # Example
+    :::{.example}
+    ## `lib.licenses.evaluateProperty usage example`
 
-    - [predicate] checks for each license included in the license expression
-    - [permissive] whether to apply checks permissive or reciprocal
-    - [license] license expression to check
+    ```nix
+    evaluateProperty (x: x.free) true (with lib.licenses; AND [ ncsa (WITH asl20 llvm-exception) ])
+    => true
+    ```
   */
   evaluateProperty =
     predicate: permissive:
@@ -53,22 +62,31 @@ rec {
     Evaluate a license expression for a given property name. The property must
     be defined as a boolean attribute of all licenses passed.
 
-    # Example
+    # Inputs
+
+    `name`
+    : Name of the Attribute which should be checked
+
+    `permissive`
+    : Whether to apply checks permissive or reciprocal
+
+    `license`
+    : License expression which should be evaluated
 
-    ```nix
-    evaluateNamedProperty "deprecated" true (with lib.licenses; AND [ ncsa (WITH asl20 llvm-exception) ])
-    ```
     # Type
 
     ```
-    evaluateProperty :: String -> Bool -> AttrSet -> Bool
+    evaluateNamedProperty :: String -> Bool -> AttrSet -> Bool
     ```
 
-    # Arguments
+    # Example
+    :::{.example}
+    ## `lib.licenses.evaluateNamedProperty` usage example
 
-    - [name] name of the attribute to check
-    - [permissive] whether to apply checks permissive or reciprocal
-    - [license] license expression to check
+    ```nix
+    evaluateNamedProperty "deprecated" true (with lib.licenses; AND [ ncsa (WITH asl20 llvm-exception) ])
+    => false
+    ```
   */
   evaluateNamedProperty =
     name: permissive:
@@ -83,12 +101,10 @@ rec {
   /**
     Check whether a license expression is free.
 
-    # Example
+    # Inputs
 
-    ```nix
-    isFree (with lib.licenses; (AND [ ncsa (WITH asl20 llvm-exception) ]))
-    => true
-    ```
+    `license`
+    : License expression which should be evaluated
 
     # Type
 
@@ -96,21 +112,24 @@ rec {
     isFree :: AttrSet -> Bool
     ```
 
-    # Arguments
+    # Example
+    :::{.example}
+    ## `lib.licenses.isFree` usage example
 
-    - [license] License expression to check if free
+    ```nix
+    isFree (with lib.licenses; (AND [ ncsa (WITH asl20 llvm-exception) ]))
+    => true
+    ```
   */
   isFree = evaluateNamedProperty "free" true;
 
   /**
     Check whether a license expression is redistributable.
 
-    # Example
+    # Inputs
 
-    ```nix
-    isRedistributable (with lib.licenses; (AND [ ncsa (WITH asl20 llvm-exception) ]))
-    => true
-    ```
+    `license`
+    : License expression which should be evaluated
 
     # Type
 
@@ -118,44 +137,52 @@ rec {
     isRedistributable :: AttrSet -> Bool
     ```
 
-    # Arguments
+    # Example
+    :::{.example}
+    ## `lib.licenses.isRedistributable` usage example
 
-    - [license] License expression to check if redistributable
+    ```nix
+    isRedistributable (with lib.licenses; (AND [ ncsa (WITH asl20 llvm-exception) ]))
+    => true
+    ```
   */
   isRedistributable = evaluateNamedProperty "redistributable" true;
 
   /**
     Check whether any of the given licenses is required in the license expression.
 
-    # Example
+    # Inputs
 
-    ```nix
-    containsLicenses [ lib.licenses.asl20 ] (with lib.licenses; (AND [ ncsa (WITH asl20 llvm-exception) ]))
-    => true
-    ```
+    `licenses`
+    : List of licenses which are tested
+
+    `license`
+    : License expression which should be evaluated
 
     # Type
 
     ```
-    containsLicenses :: List -> AttrSet -> Bool
+    containsLicenses :: [AttrSet] -> AttrSet -> Bool
     ```
 
-    # Arguments
+    # Example
+    :::{.example}
+    ## `lib.licenses.containsLicenses` usage example
 
-    - [licenses] List of licenses to look
-    - [license] License expression to check
+    ```nix
+    containsLicenses [ lib.licenses.asl20 ] (with lib.licenses; (AND [ ncsa (WITH asl20 llvm-exception) ]))
+    => true
+    ```
   */
   containsLicenses = licenses: evaluateProperty (x: elem x licenses) false;
 
   /**
     Convert a license expression to an SPDX license expression string.
 
-    # Example
+    # Inputs
 
-    ```nix
-    toSPDX (with lib.licenses; AND [ ncsa (WITH asl20 llvm-exception) ])
-    => "NCSA AND (Apache-2.0 WITH LLVM-exception)"
-    ```
+    `license`
+    : License expression which to convert to an spdx expression
 
     # Type
 
@@ -163,9 +190,14 @@ rec {
     toSPDX :: AttrSet -> String
     ```
 
-    # Arguments
+    # Example
+    :::{.example}
+    ## `lib.licenses.toSPDX` usage example
 
-    - [license] License expression which to convert to spdx expression
+    ```nix
+    toSPDX (with lib.licenses; AND [ ncsa (WITH asl20 llvm-exception) ])
+    => "NCSA AND (Apache-2.0 WITH LLVM-exception)"
+    ```
   */
   toSPDX =
     license:
diff --git a/lib/licenses/operators.nix b/lib/licenses/operators.nix
index db7cc25d37c6..b5326473b6da 100644
--- a/lib/licenses/operators.nix
+++ b/lib/licenses/operators.nix
@@ -3,22 +3,25 @@
     This should be used when there is a choice of which license expression to use.
     This is a disjunctive binary "OR" operator.
 
-    # Example
+    # Inputs
 
-    ```nix
-    OR [ lib.licenses.mit lib.licenses.asl20 ]
-    => { licenseType = "compound"; operator = "OR"; licenses = [ lib.licenses.mit lib.licenses.asl20 ] };
-    ```
+    `licenses`
+    : Possible licenses to choose from
 
     # Type
 
     ```
-    OR :: List -> AttrSet
+    OR :: [AttrSet] -> AttrSet
     ```
 
-    # Arguments
+    # Example
+    :::{.example}
+    ## `lib.licenses.OR` usage example
 
-    - [licenses] Possible licenses to choose from
+    ```nix
+    OR [ lib.licenses.mit lib.licenses.asl20 ]
+    => { licenseType = "compound"; operator = "OR"; licenses = [ lib.licenses.mit lib.licenses.asl20 ] };
+    ```
   */
   OR = licenses: {
     licenseType = "compound";
@@ -30,22 +33,25 @@
      Create a compound licenses where the user needs to follow both licenses,
      eqivialent of spdx `and` modifier.
 
-    # Example
+    # Inputs
 
-    ```nix
-    AND [ lib.licenses.mit lib.licenses.asl20 ]
-    => { licenseType = "compound"; operator = "AND"; licenses = [ lib.licenses.mit lib.licenses.asl20 ] };
-    ```
+    `licenses`
+    : Licenses required to use
 
     # Type
 
     ```
-    AND :: List -> AttrSet
+    AND :: [AttrsSet] -> AttrSet
     ```
 
-    # Arguments
+    # Example
+    :::{.example}
+    ## `lib.licenses.AND` usage example
 
-    - [licenses] Licenses required to use
+    ```nix
+    AND [ lib.licenses.mit lib.licenses.asl20 ]
+    => { licenseType = "compound"; operator = "AND"; licenses = [ lib.licenses.mit lib.licenses.asl20 ] };
+    ```
   */
   AND = licenses: {
     licenseType = "compound";
@@ -57,12 +63,13 @@
      Create a licenses exception where a license has a license exception,
      eqivialent of spdx `with` modifier.
 
-    # Example
+    # Inputs
 
-    ```nix
-    WITH lib.licenses.lgpl21Only lib.licenses.ocamlLgplLinkingException
-    => { licenseType = "exception"; operator = "WITH"; license = lib.licenses.lgpl21Only; exception = lib.licenses.ocamlLgplLinkingException; };
-    ```
+    `license`
+    : License to which the exception applies
+
+    `exception`
+    : Exception to apply
 
     # Type
 
@@ -70,10 +77,14 @@
     WITH :: AttrSet -> AttrSet -> AttrSet
     ```
 
-    # Arguments
+    # Example
+    :::{.example}
+    ## `lib.licenses.WITH` usage example
 
-    - [license] License to which the exception applies
-    - [exception] Exception to apply
+    ```nix
+    WITH lib.licenses.lgpl21Only lib.licenses.ocamlLgplLinkingException
+    => { licenseType = "exception"; operator = "WITH"; license = lib.licenses.lgpl21Only; exception = lib.licenses.ocamlLgplLinkingException; };
+    ```
   */
   WITH = license: exception: {
     licenseType = "exception";
@@ -85,12 +96,10 @@
      Create a licenses which can be upgraded to any later version of itself,
      eqivialent of spdx `+` modifier
 
-    # Example
+    # Inputs
 
-    ```nix
-    PLUS lib.licenses.eupl11
-    => { licenseType = "plus"; operator = "+"; license = lib.licenses.eupl11; };
-    ```
+    `license`
+    : License to which apply an exception
 
     # Type
 
@@ -98,9 +107,14 @@
     PLUS :: AttrSet -> AttrSet
     ```
 
-    # Arguments
+    # Example
+    :::{.example}
+    ## `lib.licenses.PLUS` usage example
 
-    - [license] License to wich apply an exception
+    ```nix
+    PLUS lib.licenses.eupl11
+    => { licenseType = "plus"; operator = "+"; license = lib.licenses.eupl11; };
+    ```
   */
   PLUS = license: {
     licenseType = "plus";
