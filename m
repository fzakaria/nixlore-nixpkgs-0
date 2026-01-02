From: "Shelvacu" <git@shelvacu.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] lib/strings.escapeNixIdentifier: quote keywords
Date: Fri, 02 Jan 2026 20:13:47 +0000
Message-ID: <476354.patch.5018a33b626c@nixpkgs.nixlore.dev>
In-Reply-To: <476354@nixpkgs.nixlore.dev>
References: <476354@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/476354/commits/5018a33b626c5009072540fdbfa92e79a5ea4668
X-GitHub-Login: shelvacu
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Previously `lib.strings.escapeNixIdentifier "assert"` would return `"assert"`; This is wrong, `assert` is not a valid identifier unless quoted.\

This also fixes `lib.generators.toPretty`: `toPretty {} { "assert" = false; }` would previously return an invalid expression.
---
 lib/strings.nix    | 20 +++++++++++++++++++-
 lib/tests/misc.nix | 18 +++++++++++++++++-
 2 files changed, 36 insertions(+), 2 deletions(-)

diff --git a/lib/strings.nix b/lib/strings.nix
index f3c7018d4403..b2808b6693f4 100644
--- a/lib/strings.nix
+++ b/lib/strings.nix
@@ -1432,9 +1432,27 @@ rec {
     :::
   */
   escapeNixIdentifier =
+    let
+      # see https://nix.dev/manual/nix/2.26/language/identifiers#keywords
+      nixKeywords = [
+        "assert"
+        "else"
+        "if"
+        "in"
+        "inherit"
+        "let"
+        "or"
+        "rec"
+        "then"
+        "with"
+      ];
+    in
     s:
     # Regex from https://github.com/NixOS/nix/blob/d048577909e383439c2549e849c5c2f2016c997e/src/libexpr/lexer.l#L91
-    if match "[a-zA-Z_][a-zA-Z0-9_'-]*" s != null then s else escapeNixString s;
+    if (match "[a-zA-Z_][a-zA-Z0-9_'-]*" s != null) && (!lib.elem s nixKeywords) then
+      s
+    else
+      escapeNixString s;
 
   /**
     Escapes a string `s` such that it is safe to include verbatim in an XML
diff --git a/lib/tests/misc.nix b/lib/tests/misc.nix
index 1d4f33125ff3..6c1a8c54a547 100644
--- a/lib/tests/misc.nix
+++ b/lib/tests/misc.nix
@@ -865,6 +865,21 @@ runTests {
     expected = "'á'";
   };
 
+  testEscapeNixIdentifierNoQuote = {
+    expr = strings.escapeNixIdentifier "foo";
+    expected = ''foo'';
+  };
+
+  testEscapeNixIdentifierNumber = {
+    expr = strings.escapeNixIdentifier "1foo";
+    expected = ''"1foo"'';
+  };
+
+  testEscapeNixIdentifierKeyword = {
+    expr = strings.escapeNixIdentifier "assert";
+    expected = ''"assert"'';
+  };
+
   testSplitStringsDerivation = {
     expr = lib.dropEnd 1 (strings.splitString "/" dummyDerivation);
     expected = strings.splitString "/" builtins.storeDir;
@@ -2785,6 +2800,7 @@ runTests {
         ];
         emptylist = [ ];
         attrs = {
+          "assert" = false;
           foo = null;
           "foo b/ar" = "baz";
         };
@@ -2804,7 +2820,7 @@ runTests {
         functionArgs = "<function, args: {arg?, foo}>";
         list = "[ 3 4 ${function} [ false ] ]";
         emptylist = "[ ]";
-        attrs = "{ foo = null; \"foo b/ar\" = \"baz\"; }";
+        attrs = "{ \"assert\" = false; foo = null; \"foo b/ar\" = \"baz\"; }";
         emptyattrs = "{ }";
         drv = "<derivation ${deriv.name}>";
       };
