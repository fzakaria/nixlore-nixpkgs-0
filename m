From: "Jason Yundt" <jason@jasonyundt.email>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/3] lib.strings: init toShellVar'
Date: Mon, 29 Jun 2026 14:03:24 +0000
Message-ID: <536670.patch.ac886339ba76@nixpkgs.nixlore.dev>
In-Reply-To: <536670@nixpkgs.nixlore.dev>
References: <536670@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/536670/commits/ac886339ba767d8792cf70783adde25b9f27c214
X-GitHub-Login: Jayman2000
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

The main motivation behind this change is to prepare for a future
commit. That future commit will add a toShellVars' function. The
toShellVars' function will be similar to the toShellVars function, but
it will repeatedly call toShellVar' instead of toShellVar.

At the moment, the only shell variable attributes that toShellVar'
supports are the export and readonly attributes. I chose those two
attributes for two reasons:

1. As far as I know, those are the only two attributes that a
   POSIX-compliant shell is guaranteed to support. POSIX-compliant
   shells may support other attributes, but support is not guaranteed by
   the POSIX standard.

2. On multiple different occasions, I have personally run into
   situations where I want to turn a value in the Nix expression
   language into an exported or read-only shell variable. I don’t think
   that I have ever run into a situation where I’ve wanted to turn a Nix
   value into, say, a local shell variable.
---
 lib/default.nix    |   1 +
 lib/strings.nix    |  66 +++++++++++++++++++++++
 lib/tests/misc.nix | 130 +++++++++++++++++++++++++++++++++++++++++++++
 3 files changed, 197 insertions(+)

diff --git a/lib/default.nix b/lib/default.nix
index 56baba8708c5..ef32dc66e40d 100644
--- a/lib/default.nix
+++ b/lib/default.nix
@@ -361,6 +361,7 @@ let
         isStringLike
         isValidPosixName
         toShellVar
+        toShellVar'
         toShellVars
         trim
         trimWith
diff --git a/lib/strings.nix b/lib/strings.nix
index ccd8457289b5..24c0cd836d2b 100644
--- a/lib/strings.nix
+++ b/lib/strings.nix
@@ -1343,6 +1343,72 @@ rec {
       else
         "${name}=${escapeShellArg value}";
 
+  /**
+    Translate a Nix value into a shell variable declaration, with proper escaping.
+
+    This function is the same as `toShellVar`, but it takes an attribute set as
+    its argument and has additional options.
+
+    # Inputs
+
+    `name` (String)
+
+    : The name of the resulting shell variable.
+
+    `value` (String, list of strings or attribute set where every value is a string)
+
+    : The value of the resulting shell variable. See the description for
+    `lib.strings.toShellVar` for more information about the different types of
+    values that can be used.
+
+    `export` (Boolean; _optional_)
+
+    : If `true`, then the generated shell variable will be exported using [the
+    POSIX {command}`export` command](https://pubs.opengroup.org/onlinepubs/9799919799/utilities/V3_chap02.html#tag_19_23).
+
+      _Default:_ `false`
+
+    `readonly` (Boolean; _optional_)
+
+    : If `true`, then the generated shell variable will be made read-only using
+    [the POSIX {command}`readonly` command](https://pubs.opengroup.org/onlinepubs/9799919799/utilities/V3_chap02.html#tag_19_24).
+
+      _Default:_ `false`
+
+    # Type
+
+    ```
+    toShellVar' :: AttrSet -> String
+    ```
+
+    # Examples
+    :::{.example}
+    ## `lib.strings.toShellVar'` usage example
+
+    ```nix
+    ''
+      ${toShellVar' {
+        name = "DOOMWADDIR";
+        value = "${pkgs.freedoom}/share/games/doom";
+        export = true;
+      }}
+      crispy-doom -iwad freedoom2.wad
+    ''
+    ```
+
+    :::
+  */
+  toShellVar' =
+    {
+      name,
+      value,
+      export ? false,
+      readonly ? false,
+    }:
+    (toShellVar name value)
+    + (optionalString export "\nexport ${escapeShellArg name}")
+    + (optionalString readonly "\nreadonly ${escapeShellArg name}");
+
   /**
     Translate an attribute set `vars` into corresponding shell variable declarations
     using `toShellVar`.
diff --git a/lib/tests/misc.nix b/lib/tests/misc.nix
index cfbf0d93b2e4..6108149ffd0b 100644
--- a/lib/tests/misc.nix
+++ b/lib/tests/misc.nix
@@ -115,6 +115,7 @@ let
     fromHexString
     toInt
     toIntBase10
+    toShellVar'
     toShellVars
     types
     uniqueStrings
@@ -1032,6 +1033,135 @@ runTests {
     expected = "&quot;test&quot; &apos;test&apos; &lt; &amp; &gt;";
   };
 
+  testToShellVar' = {
+    expr = ''
+      ${toShellVar' {
+        name = "string";
+        value = "Example value";
+      }}
+      ${toShellVar' {
+        name = "list";
+        value = [
+          "List item 1"
+          "List item 2"
+          "List item 3"
+        ];
+      }}
+      ${toShellVar' {
+        name = "attrs";
+        value = {
+          "First attr" = "First value";
+          "Second attr" = "Second value";
+          "Third attr" = "Third value";
+        };
+      }}
+
+      ${toShellVar' {
+        name = "exportedString";
+        value = "Example exported value";
+        export = true;
+      }}
+      ${toShellVar' {
+        name = "exportedList";
+        value = [
+          "Exported list item 1"
+          "Exported list item 2"
+          "Exported list item 3"
+        ];
+        export = true;
+      }}
+      ${toShellVar' {
+        name = "exportedAttrs";
+        value = {
+          "First exported attr" = "First exported value";
+          "Second exported attr" = "Second exported value";
+          "Third exported attr" = "Third exported value";
+        };
+        export = true;
+      }}
+
+      ${toShellVar' {
+        name = "readonlyString";
+        value = "Example read-only value";
+        readonly = true;
+      }}
+      ${toShellVar' {
+        name = "readonlyList";
+        value = [
+          "Read-only list item 1"
+          "Read-only list item 2"
+          "Read-only list item 3"
+        ];
+        readonly = true;
+      }}
+      ${toShellVar' {
+        name = "readonlyAttrs";
+        value = {
+          "First read-only attr" = "First read-only value";
+          "Second read-only attr" = "Second read-only value";
+          "Third read-only attr" = "Third read-only value";
+        };
+        readonly = true;
+      }}
+
+      ${toShellVar' {
+        name = "exportedReadonlyString";
+        value = "Example exported read-only value";
+        export = true;
+        readonly = true;
+      }}
+      ${toShellVar' {
+        name = "exportedReadonlyList";
+        value = [
+          "Exported read-only list item 1"
+          "Exported read-only list item 2"
+          "Exported read-only list item 3"
+        ];
+        export = true;
+        readonly = true;
+      }}
+      ${toShellVar' {
+        name = "exportedReadonlyAttrs";
+        value = {
+          "First exported read-only attr" = "First exported read-only value";
+          "Second exported read-only attr" = "Second exported read-only value";
+          "Third exported read-only attr" = "Third exported read-only value";
+        };
+        export = true;
+        readonly = true;
+      }}
+    '';
+    expected = ''
+      string='Example value'
+      declare -a list=('List item 1' 'List item 2' 'List item 3')
+      declare -A attrs=(['First attr']='First value' ['Second attr']='Second value' ['Third attr']='Third value')
+
+      exportedString='Example exported value'
+      export exportedString
+      declare -a exportedList=('Exported list item 1' 'Exported list item 2' 'Exported list item 3')
+      export exportedList
+      declare -A exportedAttrs=(['First exported attr']='First exported value' ['Second exported attr']='Second exported value' ['Third exported attr']='Third exported value')
+      export exportedAttrs
+
+      readonlyString='Example read-only value'
+      readonly readonlyString
+      declare -a readonlyList=('Read-only list item 1' 'Read-only list item 2' 'Read-only list item 3')
+      readonly readonlyList
+      declare -A readonlyAttrs=(['First read-only attr']='First read-only value' ['Second read-only attr']='Second read-only value' ['Third read-only attr']='Third read-only value')
+      readonly readonlyAttrs
+
+      exportedReadonlyString='Example exported read-only value'
+      export exportedReadonlyString
+      readonly exportedReadonlyString
+      declare -a exportedReadonlyList=('Exported read-only list item 1' 'Exported read-only list item 2' 'Exported read-only list item 3')
+      export exportedReadonlyList
+      readonly exportedReadonlyList
+      declare -A exportedReadonlyAttrs=(['First exported read-only attr']='First exported read-only value' ['Second exported read-only attr']='Second exported read-only value' ['Third exported read-only attr']='Third exported read-only value')
+      export exportedReadonlyAttrs
+      readonly exportedReadonlyAttrs
+    '';
+  };
+
   testToShellVars = {
     expr = ''
       ${toShellVars {
