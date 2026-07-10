From: "MrQubo" <v06d7irhc@mozmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] lib.modules: Add deep options merging to deferredModule
Date: Fri, 10 Jul 2026 12:55:14 +0000
Message-ID: <540333.patch.7cef6c8e2ca3@nixpkgs.nixlore.dev>
In-Reply-To: <540333@nixpkgs.nixlore.dev>
References: <540333@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/540333/commits/7cef6c8e2ca39147a0f040f8567bca69faeb58ed
X-GitHub-Login: MrQubo
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Resolves #540291
---
 lib/modules.nix                               | 31 ++++++++++++++++---
 lib/tests/modules.sh                          |  9 ++++++
 ...-deferred-module-deep-option-duplicate.nix | 10 ++++++
 .../declare-deferred-module-deep-option.nix   | 10 ++++++
 .../declare-deferred-module-merged-option.nix | 18 +++++++++++
 .../declare-deferred-module-nested-option.nix | 12 +++++++
 lib/tests/modules/declare-deferred-module.nix | 16 ++++++++++
 .../modules/define-deferred-module-values.nix |  5 +++
 8 files changed, 106 insertions(+), 5 deletions(-)
 create mode 100644 lib/tests/modules/declare-deferred-module-deep-option-duplicate.nix
 create mode 100644 lib/tests/modules/declare-deferred-module-deep-option.nix
 create mode 100644 lib/tests/modules/declare-deferred-module-merged-option.nix
 create mode 100644 lib/tests/modules/declare-deferred-module-nested-option.nix
 create mode 100644 lib/tests/modules/declare-deferred-module.nix
 create mode 100644 lib/tests/modules/define-deferred-module-values.nix

diff --git a/lib/modules.nix b/lib/modules.nix
index a206ed6ed8e2..ca264b827d85 100644
--- a/lib/modules.nix
+++ b/lib/modules.nix
@@ -854,7 +854,7 @@ let
       );
 
       # Convert an option tree decl to a submodule option decl
-      optionTreeToOption =
+      optionTreeToSubmoduleOption =
         decl:
         if isOption decl.options then
           decl
@@ -872,6 +872,21 @@ let
             };
           };
 
+      # Convert an option tree decl to a deferred module option decl
+      optionTreeToDeferredModuleOption =
+        decl:
+        if isOption decl.options then
+          decl
+        else
+          decl
+          // {
+            options = mkOption {
+              type = types.deferredModuleWith {
+                staticModules = [ { options = decl.options; } ];
+              };
+            };
+          };
+
       resultsByName = mapAttrs (
         name: decls:
         # We're descending into attribute ‘name’.
@@ -894,8 +909,6 @@ let
             unmatchedDefns = [ ];
           }
         else if optionDecls != [ ] then
-          if
-            all (x: x.options.type.name or null == "submodule") optionDecls
           # Raw options can only be merged into submodules. Merging into
           # attrsets might be nice, but ambiguous. Suppose we have
           # attrset as a `attrsOf submodule`. User declares option
@@ -905,9 +918,17 @@ let
           #  c. reject and require "<name>" as a reminder that it behaves like (b).
           #  d. magically combine (a) and (c).
           # All of the above are merely syntax sugar though.
-          then
+          if all (x: x.options.type.name or null == "submodule") optionDecls then
+            let
+              opt = fixupOptionType loc (mergeOptionDecls loc (map optionTreeToSubmoduleOption decls));
+            in
+            {
+              matchedOptions = evalOptionValue loc opt defns';
+              unmatchedDefns = [ ];
+            }
+          else if all (x: x.options.type.name or null == "deferredModule") optionDecls then
             let
-              opt = fixupOptionType loc (mergeOptionDecls loc (map optionTreeToOption decls));
+              opt = fixupOptionType loc (mergeOptionDecls loc (map optionTreeToDeferredModuleOption decls));
             in
             {
               matchedOptions = evalOptionValue loc opt defns';
diff --git a/lib/tests/modules.sh b/lib/tests/modules.sh
index 94aeea299e04..645c8e9e8d9f 100755
--- a/lib/tests/modules.sh
+++ b/lib/tests/modules.sh
@@ -282,6 +282,7 @@ checkConfigOutput '^true$' config.value.trueFalse ./boolByOr.nix
 checkConfigOutput '^true$' config.value.falseTrue ./boolByOr.nix
 checkConfigOutput '^true$' config.value.trueTrue ./boolByOr.nix
 
+# Submodule deep options
 checkConfigOutput '^1$' config.bare-submodule.nested ./declare-bare-submodule.nix ./declare-bare-submodule-nested-option.nix
 checkConfigOutput '^2$' config.bare-submodule.deep ./declare-bare-submodule.nix ./declare-bare-submodule-deep-option.nix
 checkConfigOutput '^42$' config.bare-submodule.nested ./declare-bare-submodule.nix ./declare-bare-submodule-nested-option.nix ./declare-bare-submodule-deep-option.nix ./define-bare-submodule-values.nix
@@ -475,6 +476,14 @@ checkConfigOutput '"beta"' config.nodes.foo.settingsDict.c ./deferred-module.nix
 # errors from the default module are reported with accurate location
 checkConfigError 'In `the-file-that-contains-the-bad-config.nix, via option default'\'': "bogus"' config.nodes.foo.bottom ./deferred-module.nix
 checkConfigError '.*lib/tests/modules/deferred-module-error.nix, via option deferred [(]:anon-1:anon-1:anon-1[)] does not look like a module.' config.result ./deferred-module-error.nix
+# deep options
+checkConfigOutput '^"merged-default"$' config.final.merged ./declare-deferred-module.nix ./declare-deferred-module-merged-option.nix
+checkConfigOutput '^"nested-default"$' config.final.nested ./declare-deferred-module.nix ./declare-deferred-module-nested-option.nix
+checkConfigOutput '^"deep-default"$' config.final.deep ./declare-deferred-module.nix ./declare-deferred-module-deep-option.nix
+checkConfigOutput '^"merged"$' config.final.merged ./declare-deferred-module.nix ./declare-deferred-module-merged-option.nix ./declare-deferred-module-nested-option.nix ./declare-deferred-module-deep-option.nix ./define-deferred-module-values.nix
+checkConfigOutput '^"nested"$' config.final.nested ./declare-deferred-module.nix ./declare-deferred-module-merged-option.nix ./declare-deferred-module-nested-option.nix ./declare-deferred-module-deep-option.nix ./define-deferred-module-values.nix
+checkConfigOutput '^"deep"$' config.final.deep ./declare-deferred-module.nix ./declare-deferred-module-merged-option.nix ./declare-deferred-module-nested-option.nix ./declare-deferred-module-deep-option.nix ./define-deferred-module-values.nix
+checkConfigError 'The option .deep. in .*/declare-deferred-module-deep-option.nix. is already declared in .*/declare-deferred-module-deep-option-duplicate.nix' config.final.deep ./declare-deferred-module.nix ./declare-deferred-module-deep-option.nix  ./declare-deferred-module-deep-option-duplicate.nix
 
 # Check the file location information is propagated into submodules
 checkConfigOutput the-file.nix config.submodule.internalFiles.0 ./submoduleFiles.nix
diff --git a/lib/tests/modules/declare-deferred-module-deep-option-duplicate.nix b/lib/tests/modules/declare-deferred-module-deep-option-duplicate.nix
new file mode 100644
index 000000000000..58adb64b8cdb
--- /dev/null
+++ b/lib/tests/modules/declare-deferred-module-deep-option-duplicate.nix
@@ -0,0 +1,10 @@
+{ lib, ... }:
+let
+  inherit (lib) mkOption types;
+in
+{
+  options.deferred-module.deep = mkOption {
+    type = types.str;
+    default = "deep-default";
+  };
+}
diff --git a/lib/tests/modules/declare-deferred-module-deep-option.nix b/lib/tests/modules/declare-deferred-module-deep-option.nix
new file mode 100644
index 000000000000..58adb64b8cdb
--- /dev/null
+++ b/lib/tests/modules/declare-deferred-module-deep-option.nix
@@ -0,0 +1,10 @@
+{ lib, ... }:
+let
+  inherit (lib) mkOption types;
+in
+{
+  options.deferred-module.deep = mkOption {
+    type = types.str;
+    default = "deep-default";
+  };
+}
diff --git a/lib/tests/modules/declare-deferred-module-merged-option.nix b/lib/tests/modules/declare-deferred-module-merged-option.nix
new file mode 100644
index 000000000000..667481d56d50
--- /dev/null
+++ b/lib/tests/modules/declare-deferred-module-merged-option.nix
@@ -0,0 +1,18 @@
+{ lib, ... }:
+let
+  inherit (lib) mkOption types;
+in
+{
+  options.deferred-module = mkOption {
+    type = types.deferredModuleWith {
+      staticModules = [
+        {
+          options.merged = mkOption {
+            type = types.str;
+            default = "merged-default";
+          };
+        }
+      ];
+    };
+  };
+}
diff --git a/lib/tests/modules/declare-deferred-module-nested-option.nix b/lib/tests/modules/declare-deferred-module-nested-option.nix
new file mode 100644
index 000000000000..89910b770823
--- /dev/null
+++ b/lib/tests/modules/declare-deferred-module-nested-option.nix
@@ -0,0 +1,12 @@
+{ lib, ... }:
+let
+  inherit (lib) mkOption types;
+in
+{
+  config.deferred-module = {
+    options.nested = mkOption {
+      type = types.str;
+      default = "nested-default";
+    };
+  };
+}
diff --git a/lib/tests/modules/declare-deferred-module.nix b/lib/tests/modules/declare-deferred-module.nix
new file mode 100644
index 000000000000..229223881095
--- /dev/null
+++ b/lib/tests/modules/declare-deferred-module.nix
@@ -0,0 +1,16 @@
+{ config, lib, ... }:
+let
+  inherit (lib) mkOption types;
+in
+{
+  options.final = mkOption {
+    type = types.submoduleWith {
+      modules = [ config.deferred-module ];
+    };
+  };
+
+  options.deferred-module = mkOption {
+    type = types.deferredModule;
+    default = { };
+  };
+}
diff --git a/lib/tests/modules/define-deferred-module-values.nix b/lib/tests/modules/define-deferred-module-values.nix
new file mode 100644
index 000000000000..f17a94041f24
--- /dev/null
+++ b/lib/tests/modules/define-deferred-module-values.nix
@@ -0,0 +1,5 @@
+{
+  deferred-module.merged = "merged";
+  deferred-module.nested = "nested";
+  deferred-module.deep = "deep";
+}
