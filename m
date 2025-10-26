From: "Aliaksandr" <grubian2@gmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 2/3] treewide: fix typos, except pkgs and nixos directories
Date: Sun, 26 Oct 2025 16:21:40 +0000
Message-ID: <455924.patch.3768e9fb93e9@nixpkgs.nixlore.dev>
In-Reply-To: <455924@nixpkgs.nixlore.dev>
References: <455924@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/455924/commits/3768e9fb93e9e439edbce0406bdd0ffba970639e
X-GitHub-Login: qweered
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 .../08_documentation_request.yml              |  2 +-
 ci/eval/compare/maintainers.nix               |  2 +-
 ci/github-script/merge.js                     |  2 +-
 doc/doc-support/package.nix                   |  1 +
 doc/languages-frameworks/ios.section.md       |  4 +--
 lib/modules.nix                               |  2 +-
 lib/strings.nix                               |  6 ++--
 lib/systems/parse.nix                         |  2 ++
 lib/tests/checkAndMergeCompat.nix             |  4 +--
 lib/tests/misc.nix                            |  4 ++-
 lib/tests/modules.sh                          | 36 +++++++++----------
 .../modules/error-typo-deeply-nested.nix      |  3 +-
 .../modules/error-typo-large-attrset.nix      |  3 +-
 .../freeform-deprecated-malicious-wrong.nix   | 18 ++++++++++
 .../freeform-deprecated-malicious-wrong2.nix  | 19 ++++++++++
 .../modules/freeform-deprecated-malicious.nix | 34 ++++++++++++++++++
 .../freeform-deprecated-malicous-wrong.nix    | 18 ----------
 .../freeform-deprecated-malicous-wrong2.nix   | 19 ----------
 .../modules/freeform-deprecated-malicous.nix  | 34 ------------------
 lib/tests/modules/name-merge-attrsWith-1.nix  |  2 +-
 lib/tests/modules/name-merge-attrsWith-2.nix  |  2 +-
 maintainers/scripts/dep-licenses.sh           |  2 +-
 maintainers/scripts/haskell/hydra-report.hs   |  2 +-
 .../scripts/haskell/update-stackage.sh        |  2 +-
 maintainers/scripts/sha-to-sri.py             |  2 +-
 maintainers/scripts/update-octave-packages    |  2 +-
 26 files changed, 117 insertions(+), 110 deletions(-)
 create mode 100644 lib/tests/modules/freeform-deprecated-malicious-wrong.nix
 create mode 100644 lib/tests/modules/freeform-deprecated-malicious-wrong2.nix
 create mode 100644 lib/tests/modules/freeform-deprecated-malicious.nix
 delete mode 100644 lib/tests/modules/freeform-deprecated-malicous-wrong.nix
 delete mode 100644 lib/tests/modules/freeform-deprecated-malicous-wrong2.nix
 delete mode 100644 lib/tests/modules/freeform-deprecated-malicous.nix

diff --git a/.github/ISSUE_TEMPLATE/08_documentation_request.yml b/.github/ISSUE_TEMPLATE/08_documentation_request.yml
index 0fc240e64cd5..7b02ee97f38e 100644
--- a/.github/ISSUE_TEMPLATE/08_documentation_request.yml
+++ b/.github/ISSUE_TEMPLATE/08_documentation_request.yml
@@ -74,7 +74,7 @@ body:
 
         ---
   - type: "textarea"
-    id: "priorisation"
+    id: "prioritisation"
     attributes:
       label: "Is this issue important to you?"
       description: |
diff --git a/ci/eval/compare/maintainers.nix b/ci/eval/compare/maintainers.nix
index a0180e10f193..daecc1c154da 100644
--- a/ci/eval/compare/maintainers.nix
+++ b/ci/eval/compare/maintainers.nix
@@ -56,7 +56,7 @@ let
       }
     ))
     # No need to match up packages without maintainers with their files.
-    # This also filters out attributes where `packge = null`, which is the
+    # This also filters out attributes where `package = null`, which is the
     # case for libintl, for example.
     (lib.filter (pkg: pkg.users != [ ] || pkg.teams != [ ]))
   ];
diff --git a/ci/github-script/merge.js b/ci/github-script/merge.js
index d4b5e4a0b826..c229713b47c0 100644
--- a/ci/github-script/merge.js
+++ b/ci/github-script/merge.js
@@ -195,7 +195,7 @@ async function handleMerge({
         `:heavy_check_mark: [Queued](${resp.enqueuePullRequest.mergeQueueEntry.mergeQueue.url}) for merge (#306934)`,
       ]
     } catch (e) {
-      log('Enqueing failed', e.response.errors[0].message)
+      log('Enqueuing failed', e.response.errors[0].message)
     }
 
     // If required status checks are not satisfied, yet, the above will fail. In this case
diff --git a/doc/doc-support/package.nix b/doc/doc-support/package.nix
index 4ea169118542..cdea4d5b6c7a 100644
--- a/doc/doc-support/package.nix
+++ b/doc/doc-support/package.nix
@@ -132,6 +132,7 @@ stdenvNoCC.mkDerivation (
       mv out "$dest"
       cp "$dest/index.html" "$dest/manual.html"
 
+      # typos: ignore-next-line
       cp ${roboto.src}/web/Roboto\[ital\,wdth\,wght\].ttf "$dest/Roboto.ttf"
 
       cp ${epub} "$dest/nixpkgs-manual.epub"
diff --git a/doc/languages-frameworks/ios.section.md b/doc/languages-frameworks/ios.section.md
index 62305dcd3c0f..b500b8eafb76 100644
--- a/doc/languages-frameworks/ios.section.md
+++ b/doc/languages-frameworks/ios.section.md
@@ -174,8 +174,8 @@ provided Xcode installation. The script can be started as follows:
 ./result/bin/run-test-simulator
 ```
 
-By default, the script will show an overview of UDID for all available simulator
-instances and asks you to pick one. You can also provide a UDID as a
+By default, the script will show an overview of UUID for all available simulator
+instances and asks you to pick one. You can also provide a UUID as a
 command-line parameter to launch an instance automatically:
 
 ```bash
diff --git a/lib/modules.nix b/lib/modules.nix
index 6d430effcc89..adf25fced8ce 100644
--- a/lib/modules.nix
+++ b/lib/modules.nix
@@ -256,7 +256,7 @@ let
 
       # This function takes an empty attrset as an argument.
       # It could theoretically be replaced with its body,
-      # but such a binding is avoided to allow for earlier grabage collection.
+      # but such a binding is avoided to allow for earlier garbage collection.
       doCollect =
         { }:
         collectModules class (specialArgs.modulesPath or "") (regularModules ++ [ internalModule ]) (
diff --git a/lib/strings.nix b/lib/strings.nix
index 3e7f16b48af0..24fcaa2775f4 100644
--- a/lib/strings.nix
+++ b/lib/strings.nix
@@ -961,7 +961,7 @@ rec {
     ## `lib.strings.stringAsChars` usage example
 
     ```nix
-    stringAsChars (x: if x == "a" then "i" else x) "nax"
+    stringAsChars (x: if x == "h" then "n" else x) "hix"
     => "nix"
     ```
 
@@ -3074,9 +3074,9 @@ rec {
     => false
     levenshteinAtMost 2 "foo" "boa"
     => true
-    levenshteinAtMost 2 "This is a sentence" "this is a sentense."
+    levenshteinAtMost 2 "This is a sentence" "this is a sentence."
     => false
-    levenshteinAtMost 3 "This is a sentence" "this is a sentense."
+    levenshteinAtMost 3 "This is a sentence" "this is a sentence."
     => true
     ```
 
diff --git a/lib/systems/parse.nix b/lib/systems/parse.nix
index 86f8c169d901..f51d582ad40b 100644
--- a/lib/systems/parse.nix
+++ b/lib/systems/parse.nix
@@ -414,6 +414,7 @@ rec {
       || (cpu.family == "m68k" && cpu.bits == 32)
       || (cpu.family == "x86" && cpu.bits == 32)
     then
+      # typos: ignore-next-line
       execFormats.aout
     else
       execFormats.elf;
@@ -522,6 +523,7 @@ rec {
   types.execFormat = enum (attrValues execFormats);
 
   execFormats = setTypes types.openExecFormat {
+    # typos: ignore-next-line
     aout = { }; # a.out
     elf = { };
     macho = { };
diff --git a/lib/tests/checkAndMergeCompat.nix b/lib/tests/checkAndMergeCompat.nix
index 422853dfe34e..2f67436debd5 100644
--- a/lib/tests/checkAndMergeCompat.nix
+++ b/lib/tests/checkAndMergeCompat.nix
@@ -307,7 +307,7 @@ in
       };
     };
   };
-  coerce_attrsOf_str_to_listOf_err_coercer_ouput = getMatrix {
+  coerce_attrsOf_str_to_listOf_err_coercer_output = getMatrix {
     outerTypeName = "coercedTo";
     innerTypeName = "attrsOf_str->listOf_str";
     getType = a: b: a.coercedTo (b.attrsOf b.str) builtins.attrValues (b.listOf b.str);
@@ -323,7 +323,7 @@ in
       };
     };
   };
-  coerce_str_to_int_coercer_ouput = getMatrix {
+  coerce_str_to_int_coercer_output = getMatrix {
     outerTypeName = "coercedTo";
     innerTypeName = "int->str";
     getType = a: b: a.coercedTo b.int toString a.str;
diff --git a/lib/tests/misc.nix b/lib/tests/misc.nix
index d4bdc344deb9..fb65d009e82e 100644
--- a/lib/tests/misc.nix
+++ b/lib/tests/misc.nix
@@ -2528,6 +2528,7 @@ runTests {
       let
         vals = {
           int = 42;
+          # typos: ignore-next-line
           string = ''fo"o'';
           bool = true;
           bool2 = false;
@@ -2538,6 +2539,7 @@ runTests {
       mapAttrs (const (generators.mkValueStringDefault { })) vals;
     expected = {
       int = "42";
+      # typos: ignore-next-line
       string = ''fo"o'';
       bool = "true";
       bool2 = "false";
@@ -3393,7 +3395,7 @@ runTests {
     ];
   };
 
-  testDocOptionVisiblity = {
+  testDocOptionVisibility = {
     expr =
       let
         submodule =
diff --git a/lib/tests/modules.sh b/lib/tests/modules.sh
index aa9d3443fb6a..23ece28cc8f8 100755
--- a/lib/tests/modules.sh
+++ b/lib/tests/modules.sh
@@ -597,24 +597,24 @@ checkConfigOutput '/freeform-submodules.nix"$' config.fooDeclarations.0 ./freefo
 checkConfigOutput '^10$' config.free.xxx.foo ./freeform-submodules.nix
 checkConfigOutput '^10$' config.free.yyy.bar ./freeform-submodules.nix
 
-# Regression of either, due to freeform not beeing checked previously
-checkConfigOutput '^"foo"$' config.either.int ./freeform-deprecated-malicous.nix ./freeform-deprecated-malicous-wrong.nix
-ABORT_ON_WARN=1 checkConfigError "One or more definitions did not pass the type-check of the \'either\' type" config.either.int ./freeform-deprecated-malicous.nix ./freeform-deprecated-malicous-wrong.nix
-checkConfigOutput '^"foo"$' config.eitherBehindNullor.int ./freeform-deprecated-malicous.nix ./freeform-deprecated-malicous-wrong.nix
-ABORT_ON_WARN=1 checkConfigError "One or more definitions did not pass the type-check of the \'either\' type" config.eitherBehindNullor.int ./freeform-deprecated-malicous.nix ./freeform-deprecated-malicous-wrong.nix
-checkConfigOutput '^"foo"$' config.oneOf.int ./freeform-deprecated-malicous.nix ./freeform-deprecated-malicous-wrong.nix
-ABORT_ON_WARN=1 checkConfigError "One or more definitions did not pass the type-check of the \'either\' type" config.oneOf.int ./freeform-deprecated-malicous.nix ./freeform-deprecated-malicous-wrong.nix
-checkConfigOutput '^"foo"$' config.number.str ./freeform-deprecated-malicous.nix ./freeform-deprecated-malicous-wrong.nix
-ABORT_ON_WARN=1 checkConfigError "One or more definitions did not pass the type-check of the \'either\' type" config.number.str ./freeform-deprecated-malicous.nix ./freeform-deprecated-malicous-wrong.nix
-
-checkConfigOutput '^42$' config.either.int ./freeform-deprecated-malicous.nix ./freeform-deprecated-malicous-wrong2.nix
-ABORT_ON_WARN=1 checkConfigError "One or more definitions did not pass the type-check of the \'either\' type" config.either.int ./freeform-deprecated-malicous.nix ./freeform-deprecated-malicous-wrong2.nix
-checkConfigOutput '^42$' config.eitherBehindNullor.int ./freeform-deprecated-malicous.nix ./freeform-deprecated-malicous-wrong2.nix
-ABORT_ON_WARN=1 checkConfigError "One or more definitions did not pass the type-check of the \'either\' type" config.eitherBehindNullor.int ./freeform-deprecated-malicous.nix ./freeform-deprecated-malicous-wrong2.nix
-checkConfigOutput '^42$' config.oneOf.int ./freeform-deprecated-malicous.nix ./freeform-deprecated-malicous-wrong2.nix
-ABORT_ON_WARN=1 checkConfigError "One or more definitions did not pass the type-check of the \'either\' type" config.oneOf.int ./freeform-deprecated-malicous.nix ./freeform-deprecated-malicous-wrong2.nix
-checkConfigOutput '^42$' config.number.str ./freeform-deprecated-malicous.nix ./freeform-deprecated-malicous-wrong2.nix
-ABORT_ON_WARN=1 checkConfigError "One or more definitions did not pass the type-check of the \'either\' type" config.number.str ./freeform-deprecated-malicous.nix ./freeform-deprecated-malicous-wrong2.nix
+# Regression of either, due to freeform not being checked previously
+checkConfigOutput '^"foo"$' config.either.int ./freeform-deprecated-malicious.nix ./freeform-deprecated-malicious-wrong.nix
+ABORT_ON_WARN=1 checkConfigError "One or more definitions did not pass the type-check of the \'either\' type" config.either.int ./freeform-deprecated-malicious.nix ./freeform-deprecated-malicious-wrong.nix
+checkConfigOutput '^"foo"$' config.eitherBehindNullor.int ./freeform-deprecated-malicious.nix ./freeform-deprecated-malicious-wrong.nix
+ABORT_ON_WARN=1 checkConfigError "One or more definitions did not pass the type-check of the \'either\' type" config.eitherBehindNullor.int ./freeform-deprecated-malicious.nix ./freeform-deprecated-malicious-wrong.nix
+checkConfigOutput '^"foo"$' config.oneOf.int ./freeform-deprecated-malicious.nix ./freeform-deprecated-malicious-wrong.nix
+ABORT_ON_WARN=1 checkConfigError "One or more definitions did not pass the type-check of the \'either\' type" config.oneOf.int ./freeform-deprecated-malicious.nix ./freeform-deprecated-malicious-wrong.nix
+checkConfigOutput '^"foo"$' config.number.str ./freeform-deprecated-malicious.nix ./freeform-deprecated-malicious-wrong.nix
+ABORT_ON_WARN=1 checkConfigError "One or more definitions did not pass the type-check of the \'either\' type" config.number.str ./freeform-deprecated-malicious.nix ./freeform-deprecated-malicious-wrong.nix
+
+checkConfigOutput '^42$' config.either.int ./freeform-deprecated-malicious.nix ./freeform-deprecated-malicious-wrong2.nix
+ABORT_ON_WARN=1 checkConfigError "One or more definitions did not pass the type-check of the \'either\' type" config.either.int ./freeform-deprecated-malicious.nix ./freeform-deprecated-malicious-wrong2.nix
+checkConfigOutput '^42$' config.eitherBehindNullor.int ./freeform-deprecated-malicious.nix ./freeform-deprecated-malicious-wrong2.nix
+ABORT_ON_WARN=1 checkConfigError "One or more definitions did not pass the type-check of the \'either\' type" config.eitherBehindNullor.int ./freeform-deprecated-malicious.nix ./freeform-deprecated-malicious-wrong2.nix
+checkConfigOutput '^42$' config.oneOf.int ./freeform-deprecated-malicious.nix ./freeform-deprecated-malicious-wrong2.nix
+ABORT_ON_WARN=1 checkConfigError "One or more definitions did not pass the type-check of the \'either\' type" config.oneOf.int ./freeform-deprecated-malicious.nix ./freeform-deprecated-malicious-wrong2.nix
+checkConfigOutput '^42$' config.number.str ./freeform-deprecated-malicious.nix ./freeform-deprecated-malicious-wrong2.nix
+ABORT_ON_WARN=1 checkConfigError "One or more definitions did not pass the type-check of the \'either\' type" config.number.str ./freeform-deprecated-malicious.nix ./freeform-deprecated-malicious-wrong2.nix
 # Value OK: Fail if a warning is emitted
 ABORT_ON_WARN=1 checkConfigOutput "^42$" config.number.int ./freeform-attrsof-either.nix
 
diff --git a/lib/tests/modules/error-typo-deeply-nested.nix b/lib/tests/modules/error-typo-deeply-nested.nix
index 978bd088494d..cd143f268eba 100644
--- a/lib/tests/modules/error-typo-deeply-nested.nix
+++ b/lib/tests/modules/error-typo-deeply-nested.nix
@@ -35,7 +35,8 @@
 
   config = {
     services.nginx.virtualHosts."example.com" = {
-      # Typo: "certficate" instead of "certificate" (nested within submodule)
+      # typos: ignore: "certficate" instead of "certificate" (nested within submodule)
+      # typos: ignore-next-line
       ssl.certficate = "/path/to/cert";
     };
   };
diff --git a/lib/tests/modules/error-typo-large-attrset.nix b/lib/tests/modules/error-typo-large-attrset.nix
index 0991f9a2c9e2..83a045ed2f8f 100644
--- a/lib/tests/modules/error-typo-large-attrset.nix
+++ b/lib/tests/modules/error-typo-large-attrset.nix
@@ -50,7 +50,8 @@ in
   options = generatedOptions // sensibleOptions;
 
   config = {
-    # Typo: "enble" is distance 1 from "enable"
+    # typos: ignore: "enble" is distance 1 from "enable"
+    # typos: ignore-next-line
     enble = true;
   };
 }
diff --git a/lib/tests/modules/freeform-deprecated-malicious-wrong.nix b/lib/tests/modules/freeform-deprecated-malicious-wrong.nix
new file mode 100644
index 000000000000..4d1e86cf5ae1
--- /dev/null
+++ b/lib/tests/modules/freeform-deprecated-malicious-wrong.nix
@@ -0,0 +1,18 @@
+# Obviously wrong typed
+{
+  config.either = {
+    int = "foo";
+  };
+
+  config.eitherBehindNullor = {
+    int = "foo";
+  };
+
+  config.oneOf = {
+    int = "foo";
+  };
+
+  config.number = {
+    str = "foo";
+  };
+}
diff --git a/lib/tests/modules/freeform-deprecated-malicious-wrong2.nix b/lib/tests/modules/freeform-deprecated-malicious-wrong2.nix
new file mode 100644
index 000000000000..62c2a7befeb5
--- /dev/null
+++ b/lib/tests/modules/freeform-deprecated-malicious-wrong2.nix
@@ -0,0 +1,19 @@
+# freeeformType should have been (attrsOf either)
+# This should also print the warning
+{
+  config.either = {
+    int = 42;
+  };
+
+  config.eitherBehindNullor = {
+    int = 42;
+  };
+
+  config.oneOf = {
+    int = 42;
+  };
+
+  config.number = {
+    str = 42;
+  };
+}
diff --git a/lib/tests/modules/freeform-deprecated-malicious.nix b/lib/tests/modules/freeform-deprecated-malicious.nix
new file mode 100644
index 000000000000..8d9bbdf06f82
--- /dev/null
+++ b/lib/tests/modules/freeform-deprecated-malicious.nix
@@ -0,0 +1,34 @@
+{ lib, ... }:
+let
+  inherit (lib) types mkOption;
+in
+{
+  options.either = mkOption {
+    type = types.submodule {
+      freeformType = (types.either types.int types.int);
+    };
+  };
+
+  options.eitherBehindNullor = mkOption {
+    type = types.submodule {
+      freeformType = types.nullOr (types.either types.int types.int);
+    };
+  };
+
+  options.oneOf = mkOption {
+    type = types.submodule {
+      freeformType = (
+        types.oneOf [
+          types.int
+          types.int
+        ]
+      );
+    };
+  };
+
+  options.number = mkOption {
+    type = types.submodule {
+      freeformType = (types.number); # either int float
+    };
+  };
+}
diff --git a/lib/tests/modules/freeform-deprecated-malicous-wrong.nix b/lib/tests/modules/freeform-deprecated-malicous-wrong.nix
deleted file mode 100644
index 4d1e86cf5ae1..000000000000
--- a/lib/tests/modules/freeform-deprecated-malicous-wrong.nix
+++ /dev/null
@@ -1,18 +0,0 @@
-# Obviously wrong typed
-{
-  config.either = {
-    int = "foo";
-  };
-
-  config.eitherBehindNullor = {
-    int = "foo";
-  };
-
-  config.oneOf = {
-    int = "foo";
-  };
-
-  config.number = {
-    str = "foo";
-  };
-}
diff --git a/lib/tests/modules/freeform-deprecated-malicous-wrong2.nix b/lib/tests/modules/freeform-deprecated-malicous-wrong2.nix
deleted file mode 100644
index 62c2a7befeb5..000000000000
--- a/lib/tests/modules/freeform-deprecated-malicous-wrong2.nix
+++ /dev/null
@@ -1,19 +0,0 @@
-# freeeformType should have been (attrsOf either)
-# This should also print the warning
-{
-  config.either = {
-    int = 42;
-  };
-
-  config.eitherBehindNullor = {
-    int = 42;
-  };
-
-  config.oneOf = {
-    int = 42;
-  };
-
-  config.number = {
-    str = 42;
-  };
-}
diff --git a/lib/tests/modules/freeform-deprecated-malicous.nix b/lib/tests/modules/freeform-deprecated-malicous.nix
deleted file mode 100644
index 8d9bbdf06f82..000000000000
--- a/lib/tests/modules/freeform-deprecated-malicous.nix
+++ /dev/null
@@ -1,34 +0,0 @@
-{ lib, ... }:
-let
-  inherit (lib) types mkOption;
-in
-{
-  options.either = mkOption {
-    type = types.submodule {
-      freeformType = (types.either types.int types.int);
-    };
-  };
-
-  options.eitherBehindNullor = mkOption {
-    type = types.submodule {
-      freeformType = types.nullOr (types.either types.int types.int);
-    };
-  };
-
-  options.oneOf = mkOption {
-    type = types.submodule {
-      freeformType = (
-        types.oneOf [
-          types.int
-          types.int
-        ]
-      );
-    };
-  };
-
-  options.number = mkOption {
-    type = types.submodule {
-      freeformType = (types.number); # either int float
-    };
-  };
-}
diff --git a/lib/tests/modules/name-merge-attrsWith-1.nix b/lib/tests/modules/name-merge-attrsWith-1.nix
index bbfd5fe0bdde..b2dc8c498354 100644
--- a/lib/tests/modules/name-merge-attrsWith-1.nix
+++ b/lib/tests/modules/name-merge-attrsWith-1.nix
@@ -11,7 +11,7 @@ in
         options.mergedName = mkOption {
           default = { };
           type = types.attrsWith {
-            placeholder = "id"; # <- This is beeing tested
+            placeholder = "id"; # <- This is being tested
             elemType = types.submodule {
               options.nested = mkOption {
                 type = types.int;
diff --git a/lib/tests/modules/name-merge-attrsWith-2.nix b/lib/tests/modules/name-merge-attrsWith-2.nix
index 6c6a91ce3850..fd68431710ad 100644
--- a/lib/tests/modules/name-merge-attrsWith-2.nix
+++ b/lib/tests/modules/name-merge-attrsWith-2.nix
@@ -11,7 +11,7 @@ in
         options.mergedName = mkOption {
           default = { };
           type = types.attrsWith {
-            placeholder = "id"; # <- this is beeing tested
+            placeholder = "id"; # <- this is being tested
             elemType = types.submodule {
               options.nested = mkOption {
                 type = types.int;
diff --git a/maintainers/scripts/dep-licenses.sh b/maintainers/scripts/dep-licenses.sh
index 816dcf6d7f76..aeaff532a830 100755
--- a/maintainers/scripts/dep-licenses.sh
+++ b/maintainers/scripts/dep-licenses.sh
@@ -36,7 +36,7 @@ sed '
 
 if test $(wc -l "$tmp/filter.sed" | sed 's/ .*//') == 0; then
   echo 1>&2 "
-No derivation mentionned in the stack trace.  Either your derivation does
+No derivation mentioned in the stack trace.  Either your derivation does
 not use stdenv.mkDerivation or you forgot to use the stdenv adapter named
 traceDrvLicenses.
 
diff --git a/maintainers/scripts/haskell/hydra-report.hs b/maintainers/scripts/haskell/hydra-report.hs
index 263d0aa50e6e..4f6050ab6a74 100755
--- a/maintainers/scripts/haskell/hydra-report.hs
+++ b/maintainers/scripts/haskell/hydra-report.hs
@@ -330,7 +330,7 @@ calculateReverseDependencies depMap =
 getMaintainerMap :: IO MaintainerMap
 getMaintainerMap =
   readJSONLinesProcess nixEvalJobsCommand nixEvalJobsParams
-  -- we ignore unparseable lines since fromJSON will fail on { "attr": …, "error": … }
+  -- we ignore unparsable lines since fromJSON will fail on { "attr": …, "error": … }
   -- entries since they don't have a @meta@ attribute.
   <&> rights
   <&> map (\(JobMaintainers name maintainers) -> (,) name <$> nonEmpty maintainers)
diff --git a/maintainers/scripts/haskell/update-stackage.sh b/maintainers/scripts/haskell/update-stackage.sh
index e049064c7564..4eec559456d2 100755
--- a/maintainers/scripts/haskell/update-stackage.sh
+++ b/maintainers/scripts/haskell/update-stackage.sh
@@ -34,7 +34,7 @@ fi
 # Stackage solver to use, LTS or Nightly
 # (should be capitalized like the display name)
 SOLVER=LTS
-# Stackage solver verson, if any. Use latest if empty
+# Stackage solver version, if any. Use latest if empty
 VERSION=
 TMP_TEMPLATE=update-stackage.XXXXXXX
 readonly SOLVER
diff --git a/maintainers/scripts/sha-to-sri.py b/maintainers/scripts/sha-to-sri.py
index bb02a84e7cac..9f8b1f3d3d48 100755
--- a/maintainers/scripts/sha-to-sri.py
+++ b/maintainers/scripts/sha-to-sri.py
@@ -166,7 +166,7 @@ def atomicFileUpdate(target: Path):
 
     Yields a pair `(original, new)` of open files.
     `original` is the pre-existing file at `target`, open for reading;
-    `new` is an empty, temporary file in the same filder, open for writing.
+    `new` is an empty, temporary file in the same folder, open for writing.
 
     Upon exiting the context, the files are closed; if no exception was
     raised, `new` (atomically) replaces the `target`, otherwise it is deleted.
diff --git a/maintainers/scripts/update-octave-packages b/maintainers/scripts/update-octave-packages
index 49ff2ef71e6b..43b1b3ef58a8 100755
--- a/maintainers/scripts/update-octave-packages
+++ b/maintainers/scripts/update-octave-packages
@@ -30,7 +30,7 @@ INDEX = "https://raw.githubusercontent.com/gnu-octave/packages/main/packages"
 """url of Octave packages' source on GitHub"""
 
 EXTENSIONS = ['tar.gz', 'tar.bz2', 'tar', 'zip']
-"""Permitted file extensions. These are evaluated from left to right and the first occurance is returned."""
+"""Permitted file extensions. These are evaluated from left to right and the first occurrence is returned."""
 
 PRERELEASES = False
 
