From: "cinereal" <cinereal@riseup.net>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/2] lib.options.renderOptionValue: show multi-line strings as plain code blocks
Date: Tue, 31 Mar 2026 10:09:52 +0000
Message-ID: <505254.patch.c89e8c4986b2@nixpkgs.nixlore.dev>
In-Reply-To: <505254@nixpkgs.nixlore.dev>
References: <505254@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/505254/commits/c89e8c4986b2c0acfbda9eaaf459b28695403d39
X-GitHub-Login: KiaraGrouwstra
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Fixes a bug in option documentation rendering that showed escaping sequences
in renderings of multi-line string definitions for `example` and `defaultText`.

These stemmed from rendering by Nix `''...''` syntax in `toPretty`, yielding escape sequences:

- `''` -> `'''`
- `${` -> `''${`

This changes fixes this by detecting multi-line strings in `renderOptionValue`,
and using `literalMD` with a plain code block
instead of `literalExpression` with `toPretty` output.
This shows the string content directly without any Nix-specific escaping.

Single-line strings continue to use `literalExpression` (producing a
double-quoted Nix string), which already handles `''` and `${` correctly
without confusing escapes.
---
 lib/options.nix    | 23 +++++++++++++++++------
 lib/tests/misc.nix | 47 ++++++++++++++++++++++++++++++++++++++++++++++
 2 files changed, 64 insertions(+), 6 deletions(-)

diff --git a/lib/options.nix b/lib/options.nix
index 0cda30fc3544..512ed17408c0 100644
--- a/lib/options.nix
+++ b/lib/options.nix
@@ -664,12 +664,23 @@ rec {
     if v ? _type && v ? text then
       v
     else
-      literalExpression (
-        lib.generators.toPretty {
-          multiline = true;
-          allowPrettyValues = true;
-        } v
-      );
+      let
+        lines = lib.splitString "\n" v;
+        displayLines = if isString v && last lines == "" then take (length lines - 1) lines else lines;
+        # Multi-line strings would be wrapped in `''...''` by `toPretty`,
+        # which adds escape sequences (`''` → `'''`, `${` → `''${`) we don't want in docs.
+        # Show all multi-line strings as plain Nix code blocks instead.
+        useRawBlock = isString v && length lines > 1;
+      in
+      if useRawBlock then
+        literalMD ("```nix\n" + concatStringsSep "\n" displayLines + "\n```")
+      else
+        literalExpression (
+          lib.generators.toPretty {
+            multiline = true;
+            allowPrettyValues = true;
+          } v
+        );
 
   /**
     For use in the `defaultText` and `example` option attributes. Causes the
diff --git a/lib/tests/misc.nix b/lib/tests/misc.nix
index da0979756720..ab45b9daaddb 100644
--- a/lib/tests/misc.nix
+++ b/lib/tests/misc.nix
@@ -2936,6 +2936,53 @@ runTests {
     expected = "«foo»";
   };
 
+  # renderOptionValue shows all multi-line raw strings as plain Nix code blocks to avoid
+  # both the `''...''` wrapper noise and confusing escape sequences (`''` → `'''`,
+  # `${` → `''${`) that `toPretty` would produce.
+  testRenderOptionValueMultilineString = {
+    expr = lib.options.renderOptionValue "line one\nline two\n";
+    expected = {
+      _type = "literalMD";
+      text = "```nix\nline one\nline two\n```";
+    };
+  };
+
+  testRenderOptionValueMultilineStringWithQuotes = {
+    # `''` would produce `'''` in `''...''` form
+    expr = lib.options.renderOptionValue ("line with '' quotes\nmore\n");
+    expected = {
+      _type = "literalMD";
+      text = "```nix\nline with '' quotes\nmore\n```";
+    };
+  };
+
+  testRenderOptionValueMultilineStringWithInterpolation = {
+    # `${` would produce `''${` in `''...''` form
+    expr = lib.options.renderOptionValue ("has $" + "{interpolation}\nmore\n");
+    expected = {
+      _type = "literalMD";
+      text = "```nix\nhas $" + "{interpolation}\nmore\n```";
+    };
+  };
+
+  testRenderOptionValueSingleContentLineWithTrailingNewline = {
+    # A single content line with trailing newline (e.g. `programs.npm.npmrc`) is still
+    # multi-line per `lib.splitString "\n"` and must use the plain code block form.
+    expr = lib.options.renderOptionValue ("prefix = $" + "{HOME}/.npm\n");
+    expected = {
+      _type = "literalMD";
+      text = "```nix\nprefix = $" + "{HOME}/.npm\n```";
+    };
+  };
+
+  testRenderOptionValueSinglelineString = {
+    expr = lib.options.renderOptionValue "just a string";
+    expected = {
+      _type = "literalExpression";
+      text = "\"just a string\"";
+    };
+  };
+
   testToPlistUnescaped = {
     expr = mapAttrs (const (generators.toPlist { })) {
       value = {
