From: "Matt Sturgeon" <matt@sturgeon.me.uk>
To: nixpkgs@nixlore.dev
Subject: [PATCH 2/2] lib.modules.mkRemovedOptionModule: show full path of submodule options
Date: Fri, 05 Jun 2026 20:16:23 +0000
Message-ID: <528556.patch.6a4ce13f90f7@nixpkgs.nixlore.dev>
In-Reply-To: <528556@nixpkgs.nixlore.dev>
References: <528556@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/528556/commits/6a4ce13f90f79c9435cb348d123b64ab5e30c204
X-GitHub-Login: MattSturgeon
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 lib/modules.nix                            | 27 +++++++++++-----------
 lib/tests/modules.sh                       |  6 ++++-
 lib/tests/modules/mkRemoveOptionModule.nix | 22 ++++++++++++++++++
 3 files changed, 40 insertions(+), 15 deletions(-)

diff --git a/lib/modules.nix b/lib/modules.nix
index 2820aa921bf2..05e171ae79bd 100644
--- a/lib/modules.nix
+++ b/lib/modules.nix
@@ -1710,26 +1710,25 @@ let
   mkRemovedOptionModule =
     optionName: replacementInstructions:
     { options, ... }:
+    let
+      opt = getAttrFromPath optionName options;
+    in
     {
       options = setAttrByPath optionName (mkOption {
         visible = false;
         apply =
           x:
-          throw "The option `${showOption optionName}' can no longer be used since it's been removed. ${replacementInstructions}";
+          throw "The option `${opt}' can no longer be used since it's been removed. ${replacementInstructions}";
       });
-      config.assertions =
-        let
-          opt = getAttrFromPath optionName options;
-        in
-        [
-          {
-            assertion = !opt.isDefined;
-            message = ''
-              The option definition `${showOption optionName}' in ${showFiles opt.files} no longer has any effect; please remove it.
-              ${replacementInstructions}
-            '';
-          }
-        ];
+      config.assertions = [
+        {
+          assertion = !opt.isDefined;
+          message = ''
+            The option definition `${opt}' in ${showFiles opt.files} no longer has any effect; please remove it.
+            ${replacementInstructions}
+          '';
+        }
+      ];
     };
 
   /**
diff --git a/lib/tests/modules.sh b/lib/tests/modules.sh
index 1d5c8bda8afc..aa5fa73a2d3c 100755
--- a/lib/tests/modules.sh
+++ b/lib/tests/modules.sh
@@ -776,8 +776,12 @@ checkConfigOutput "^true$" config.result ./doRename-condition.nix ./doRename-con
 # mkRemoveOptionModule
 checkConfigError 'error: The option `a\.b. can no longer be used since it'\''s been removed\. instructions\s*$' config.a.b ./mkRemoveOptionModule.nix
 checkConfigError 'error: The option `c\.d\.e. can no longer be used since it'\''s been removed\.\s*$' config.c.d.e ./mkRemoveOptionModule.nix
-checkConfigError 'error: list index . in .* is out of range\s*$' config.errors.1 ./mkRemoveOptionModule.nix
+checkConfigError 'error: list index . in .* is out of range\s*$' config.errors.3 ./mkRemoveOptionModule.nix
 checkConfigOutput '^"The option definition `a\.b. in `example-file. no longer has any effect; please remove it\.\\ninstructions\\n"$' config.errors.0 ./mkRemoveOptionModule.nix
+# mkRemoveOptionModule in submodule
+checkConfigError 'error: The option `submodules\.x\.sub\.opt. can no longer be used since it'\''s been removed\. suboption\s*$' config.submodules.x.sub.opt ./mkRemoveOptionModule.nix
+checkConfigOutput '^"The option definition `submodules\.y\.sub\.opt. in `another-file. no longer has any effect; please remove it\.\\nsuboption\\n"$' config.errors.1 ./mkRemoveOptionModule.nix
+checkConfigOutput '^"The option definition `submodules\.z\.sub\.opt. in `another-file. no longer has any effect; please remove it\.\\nsuboption\\n"$' config.errors.2 ./mkRemoveOptionModule.nix
 
 # Anonymous modules get deduplicated by key
 checkConfigOutput '^"pear"$' config.once.raw ./merge-module-with-key.nix
diff --git a/lib/tests/modules/mkRemoveOptionModule.nix b/lib/tests/modules/mkRemoveOptionModule.nix
index d328d9f74488..6452155edf98 100644
--- a/lib/tests/modules/mkRemoveOptionModule.nix
+++ b/lib/tests/modules/mkRemoveOptionModule.nix
@@ -11,6 +11,14 @@
       type = lib.types.listOf lib.types.str;
       default = map (x: x.message) (lib.filter (x: !x.assertion) config.assertions);
     };
+    submodules = lib.mkOption {
+      type = lib.types.attrsOf (
+        lib.types.submodule [
+          ./assertions.nix
+          (lib.mkRemovedOptionModule [ "sub" "opt" ] "suboption")
+        ]
+      );
+    };
   };
 
   config = {
@@ -18,5 +26,19 @@
       file = "example-file";
       value = 1234;
     };
+
+    submodules = lib.mkDefinition {
+      file = "another-file";
+      value = {
+        x = {
+          # empty
+        };
+        y.sub.opt = "err1";
+        z.sub.opt = "err2";
+      };
+    };
+
+    # Propagate submodule assertions
+    assertions = lib.concatMap (x: x.assertions) (lib.attrValues config.submodules);
   };
 }
