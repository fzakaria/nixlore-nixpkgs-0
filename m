From: "r-vdp" <ramses@well-founded.dev>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] nixos/modules: show warning and continue on self import
Date: Fri, 01 Sep 2023 16:05:51 +0000
Message-ID: <252806.patch.6c7061daf67f@nixpkgs.nixlore.dev>
In-Reply-To: <252806@nixpkgs.nixlore.dev>
References: <252806@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/252806/commits/6c7061daf67f78ae108a01b8f7cf9ddc6e34fcd4
X-GitHub-Login: r-vdp
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Before this PR, when a module recursively imports itself, the module
system would throw a stack overflow.
After this change, we show a warning and continue the evaluation.

To track the modules that we've already seen, we keep track of their
module keys in an attr set and at every recursive step we verify that
none of the keys of the new modules is already present in this set.
If any such key is found, we print a warning and ignore the recursive
import.

Fixes #252096
---
 lib/modules.nix                 | 38 ++++++++++++++++++++++++---------
 lib/tests/modules.sh            |  2 ++
 lib/tests/modules/recursive.nix | 13 +++++++++++
 3 files changed, 43 insertions(+), 10 deletions(-)
 create mode 100644 lib/tests/modules/recursive.nix

diff --git a/lib/modules.nix b/lib/modules.nix
index 5c2fb48868c1..5e0b6cdb2afa 100644
--- a/lib/modules.nix
+++ b/lib/modules.nix
@@ -393,16 +393,34 @@ let
             disabled = concatLists (catAttrs "disabled" modules);
             inherit modules;
           };
-        in parentFile: parentKey: initialModules: args: collectResults (imap1 (n: x:
-          let
-            module = checkModule (loadModule args parentFile "${parentKey}:anon-${toString n}" x);
-            collectedImports = collectStructuredModules module._file module.key module.imports args;
-          in {
-            key = module.key;
-            module = module;
-            modules = collectedImports.modules;
-            disabled = (if module.disabledModules != [] then [{ file = module._file; disabled = module.disabledModules; }] else []) ++ collectedImports.disabled;
-          }) initialModules);
+
+          doCollectStructuredModules =
+            keysVisited:
+            parentFile:
+            parentKey:
+            initialModules:
+            args:
+            let
+              filterDuplicateKeys = lib.filter (module:
+                let visited = lib.hasAttr (builtins.unsafeDiscardStringContext module.key) keysVisited;
+                in lib.warnIf visited "the module ${module.key} imports itself recursively." (!visited));
+              checkedModules = filterDuplicateKeys (
+                lib.imap1 (n: m: checkModule (loadModule args parentFile "${parentKey}:anon-${toString n}" m))
+                  initialModules
+              );
+            in
+            collectResults (map (module:
+              let
+                newKeysVisited = keysVisited // { ${builtins.unsafeDiscardStringContext module.key} = true; };
+                collectedImports = doCollectStructuredModules newKeysVisited module._file module.key module.imports args;
+              in {
+                inherit (module) key;
+                inherit module;
+                inherit (collectedImports) modules;
+                disabled = (if module.disabledModules != [] then [{ file = module._file; disabled = module.disabledModules; }] else []) ++ collectedImports.disabled;
+              }) checkedModules);
+        in
+        doCollectStructuredModules {};
 
       # filterModules :: String -> { disabled, modules } -> [ Module ]
       #
diff --git a/lib/tests/modules.sh b/lib/tests/modules.sh
index 2c5e4cdbcec1..2684505cd1e7 100755
--- a/lib/tests/modules.sh
+++ b/lib/tests/modules.sh
@@ -444,6 +444,8 @@ checkConfigOutput '^"The option `a\.b. defined in `.*/doRename-warnings\.nix. ha
 checkConfigOutput '^"pear"$' config.once.raw ./merge-module-with-key.nix
 checkConfigOutput '^"pear\\npear"$' config.twice.raw ./merge-module-with-key.nix
 
+checkConfigOutput '^true$' config.success ./recursive.nix
+
 cat <<EOF
 ====== module tests ======
 $pass Pass
diff --git a/lib/tests/modules/recursive.nix b/lib/tests/modules/recursive.nix
new file mode 100644
index 000000000000..a354b31f7741
--- /dev/null
+++ b/lib/tests/modules/recursive.nix
@@ -0,0 +1,13 @@
+{ lib, ... }:
+
+{
+  imports = [
+    ./recursive.nix
+  ];
+
+  options.success = lib.mkOption {
+    type = lib.types.bool;
+  };
+
+  config.success = true;
+}
