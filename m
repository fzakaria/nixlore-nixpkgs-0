From: "Jason Yundt" <jason@jasonyundt.email>
To: nixpkgs@nixlore.dev
Subject: [PATCH 2/3] lib.strings: init toShellVars'
Date: Mon, 29 Jun 2026 14:03:25 +0000
Message-ID: <536670.patch.16bc8c5f82e1@nixpkgs.nixlore.dev>
In-Reply-To: <536670@nixpkgs.nixlore.dev>
References: <536670@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/536670/commits/16bc8c5f82e10bfb1db2beb083ec3d346c82b6e7
X-GitHub-Login: Jayman2000
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

I’m currently working on contributing to the Linux man-pages project
[1]. In order to build some of the targets from that project’s make
file, you need to run a #!/usr/bin/perl script. I’m currently working on
a FHS environment that will allow me to (at least attempt to) build all
of the targets from the Linux man-pages project’s make file.

While working on creating an FHS environment that allows me to do that,
I wrote some code that looks like this [2]:

> pkgsForTargetPkgs.resholve.writeScriptBin "set-env-vars-then-run-bash"
>   {
>     interpreter = pkgsForTargetPkgs.lib.meta.getExe pkgsForTargetPkgs.bash;
>     inputs = [ pkgsForTargetPkgs.bash ];
>   }
>   ''
>     set -o errexit -o nounset -o pipefail
>
>     ${pkgsForTargetPkgs.lib.strings.toShellVars {
>       TINOS_PFB = "${pkgsForTargetPkgs.texlivePackages.tinos}/fonts/type1/google/tinos/Tinos.pfb";
>       TINOSR_TTF = "${pkgsForTargetPkgs.texlivePackages.tinos}/fonts/truetype/google/tinos/Tinos-Regular.ttf";
>       PDF_TEXT_ENC = "${pkgsForTargetPkgs.groff}/share/groff/current/font/devpdf/enc/text.enc";
>       PDF_TEXT_MAP = "${pkgsForTargetPkgs.groff}/share/groff/current/font/devpdf/map/text.map";
>     }}
>     # TODO: Make sure that this matches the above list of names.
>     export TINOS_PFB TINOSR_TTF PDF_TEXT_ENC PDF_TEXT_MAP
>
>     exec bash
>   ''

The problem with that chunk of code is that I have to manually write all
of the variable names twice: once for the toShellVars call and once for
the export command. Writing all of the variable names twice feels like
busy work and is likely to result in mistakes.

This is not the first situation where I’ve wanted to call toShellVars
and then do something with all of the results. I sometimes find myself
writing a Bash script and thinking “you know, if I wasn’t using
toShellVars, then I would make all of these variables readonly, but
there’s no easy way of doing that with toShellVars so I guess that I
won’t.” Additionally, there have been a few other times where I have
wanted to use toShellVars to create a bunch of exported variables.

The new toShellVars' function is designed to be a great fit for all of
those scenarios that I just described. Instead of having to call
toShellVars and write all of the variable names twice, you can now call
toShellVars' and simply write “export = true;” or “readonly = true;”.

[1]: <https://www.kernel.org/doc/man-pages/>
[2]: <https://codeberg.org/JasonYundt/flake-for-working-on-man-pages/commit/10b6f0af3507013e4e4fb6efee633ab0c205bcb8>
---
 lib/default.nix    |   1 +
 lib/strings.nix    |  80 +++++++++++++++++++++++++++++++++++
 lib/tests/misc.nix | 102 +++++++++++++++++++++++++++++++++++++++++++++
 3 files changed, 183 insertions(+)

diff --git a/lib/default.nix b/lib/default.nix
index ef32dc66e40d..fb7cb231de99 100644
--- a/lib/default.nix
+++ b/lib/default.nix
@@ -363,6 +363,7 @@ let
         toShellVar
         toShellVar'
         toShellVars
+        toShellVars'
         trim
         trimWith
         escapeRegex
diff --git a/lib/strings.nix b/lib/strings.nix
index 24c0cd836d2b..07d8837ce1c8 100644
--- a/lib/strings.nix
+++ b/lib/strings.nix
@@ -1444,6 +1444,86 @@ rec {
   */
   toShellVars = vars: concatStringsSep "\n" (lib.mapAttrsToList toShellVar vars);
 
+  /**
+    Translate an attribute set `vars` into corresponding shell variable
+    declarations using `toShellVar'`.
+
+    This function is similar to `lib.strings.toShellVars` but it has additional
+    options.
+
+    # Inputs
+
+    `vars` (Attribute set where each value is a string, a list of strings or an attribute set where every value is a string)
+
+    : The names and values of the resulting shell variables. See the
+    description for `lib.strings.toShellVar` for more information about the
+    different types of values that can be used.
+
+    `export` (Boolean; _optional_)
+
+    : If `true`, then all of the generated shell variables will be exported using
+    [the POSIX {command}`export` command](https://pubs.opengroup.org/onlinepubs/9799919799/utilities/V3_chap02.html#tag_19_23).
+
+      _Default:_ `false`
+
+    `readonly` (Boolean; _optional_)
+
+    : If `true`, then all of the generated shell variables will be made read-only using
+    [the POSIX {command}`readonly` command](https://pubs.opengroup.org/onlinepubs/9799919799/utilities/V3_chap02.html#tag_19_24).
+
+      _Default:_ `false`
+
+    # Type
+
+    ```
+    toShellVars' :: AttrSet -> String
+    ```
+
+    # Examples
+    :::{.example}
+    ## `lib.strings.toShellVars'` usage example
+
+    ```nix
+    ''
+      # Set a bunch of variables that will get used by the Linux man-pages
+      # project’s make file.
+      ${toShellVars' {
+        vars = {
+          TINOS_PFB = "${pkgs.texlivePackages.tinos}/fonts/type1/google/tinos/Tinos.pfb";
+          TINOSR_TTF = "${pkgs.texlivePackages.tinos}/fonts/truetype/google/tinos/Tinos-Regular.ttf";
+          PDF_TEXT_ENC = "${pkgs.groff}/share/groff/current/font/devpdf/enc/text.enc";
+          PDF_TEXT_MAP = "${pkgs.groff}/share/groff/current/font/devpdf/map/text.map";
+        };
+        # Export the variables so that they can be seen by commands that the
+        # user runs.
+        export = true;
+      }}
+      # Drop the user into an interactive shell so that they can start
+      # contributing to the Linux man-pages project.
+      bash
+    ''
+    ```
+
+    :::
+  */
+  toShellVars' =
+    {
+      vars,
+      export ? false,
+      readonly ? false,
+    }:
+    concatMapAttrsStringSep "\n" (
+      name: value:
+      lib.toShellVar' {
+        inherit
+          name
+          value
+          export
+          readonly
+          ;
+      }
+    ) vars;
+
   /**
     Turn a string `s` into a Nix expression representing that string
 
diff --git a/lib/tests/misc.nix b/lib/tests/misc.nix
index 6108149ffd0b..d981862f2d3a 100644
--- a/lib/tests/misc.nix
+++ b/lib/tests/misc.nix
@@ -117,6 +117,7 @@ let
     toIntBase10
     toShellVar'
     toShellVars
+    toShellVars'
     types
     uniqueStrings
     updateManyAttrsByPath
@@ -1197,6 +1198,107 @@ runTests {
     '';
   };
 
+  testToShellVars' = {
+    expr = ''
+      ${toShellVars' {
+        vars = {
+          string = "Example value";
+          list = [
+            "List item 1"
+            "List item 2"
+            "List item 3"
+          ];
+          attrs = {
+            "First attr" = "First value";
+            "Second attr" = "Second value";
+            "Third attr" = "Third value";
+          };
+        };
+      }}
+
+      ${toShellVars' {
+        vars = {
+          exportedString = "Example exported value";
+          exportedList = [
+            "Exported list item 1"
+            "Exported list item 2"
+            "Exported list item 3"
+          ];
+          exportedAttrs = {
+            "First exported attr" = "First exported value";
+            "Second exported attr" = "Second exported value";
+            "Third exported attr" = "Third exported value";
+          };
+        };
+        export = true;
+      }}
+
+      ${toShellVars' {
+        vars = {
+          readonlyString = "Example read-only value";
+          readonlyList = [
+            "Exported read-only list item 1"
+            "Exported read-only list item 2"
+            "Exported read-only list item 3"
+          ];
+          readonlyAttrs = {
+            "First read-only attr" = "First read-only value";
+            "Second read-only attr" = "Second read-only value";
+            "Third read-only attr" = "Third read-only value";
+          };
+        };
+        readonly = true;
+      }}
+
+      ${toShellVars' {
+        vars = {
+          exportedReadonlyString = "Example exported read-only value";
+          exportedReadonlyList = [
+            "Read-only list item 1"
+            "Read-only list item 2"
+            "Read-only list item 3"
+          ];
+          exportedReadonlyAttrs = {
+            "First exported read-only attr" = "First exported read-only value";
+            "Second exported read-only attr" = "Second exported read-only value";
+            "Third exported read-only attr" = "Third exported read-only value";
+          };
+        };
+        export = true;
+        readonly = true;
+      }}
+    '';
+    expected = ''
+      declare -A attrs=(['First attr']='First value' ['Second attr']='Second value' ['Third attr']='Third value')
+      declare -a list=('List item 1' 'List item 2' 'List item 3')
+      string='Example value'
+
+      declare -A exportedAttrs=(['First exported attr']='First exported value' ['Second exported attr']='Second exported value' ['Third exported attr']='Third exported value')
+      export exportedAttrs
+      declare -a exportedList=('Exported list item 1' 'Exported list item 2' 'Exported list item 3')
+      export exportedList
+      exportedString='Example exported value'
+      export exportedString
+
+      declare -A readonlyAttrs=(['First read-only attr']='First read-only value' ['Second read-only attr']='Second read-only value' ['Third read-only attr']='Third read-only value')
+      readonly readonlyAttrs
+      declare -a readonlyList=('Exported read-only list item 1' 'Exported read-only list item 2' 'Exported read-only list item 3')
+      readonly readonlyList
+      readonlyString='Example read-only value'
+      readonly readonlyString
+
+      declare -A exportedReadonlyAttrs=(['First exported read-only attr']='First exported read-only value' ['Second exported read-only attr']='Second exported read-only value' ['Third exported read-only attr']='Third exported read-only value')
+      export exportedReadonlyAttrs
+      readonly exportedReadonlyAttrs
+      declare -a exportedReadonlyList=('Read-only list item 1' 'Read-only list item 2' 'Read-only list item 3')
+      export exportedReadonlyList
+      readonly exportedReadonlyList
+      exportedReadonlyString='Example exported read-only value'
+      export exportedReadonlyString
+      readonly exportedReadonlyString
+    '';
+  };
+
   testHasInfixFalse = {
     expr = hasInfix "c" "abde";
     expected = false;
