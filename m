From: "Philip Taron" <philip.taron@gmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 03/19] lib/modules: make fixupOptionType idempotent
Date: Thu, 05 Nov 2026 00:39:06 +0000
Message-ID: <583396.patch.d17afffc0aaf@nixpkgs.nixlore.dev>
In-Reply-To: <583396@nixpkgs.nixlore.dev>
References: <583396@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/583396/commits/d17afffc0aafbad08ca3b42801d7b6954dd6d34b
X-GitHub-Login: philiptaron
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

fixupOptionType substitutes the submodules collected in `options` into
the option's type, then clears `options`. Applied a second time, it
substituted that empty list, dropping every submodule from the type.

With no submodules left to substitute, there is nothing to fix up, so
return the option as-is. This lets mergeOptionDecls do the fixup itself
without breaking callers that still call fixupOptionType afterwards.
---
 lib/modules.nix                               |  4 ++-
 lib/tests/modules.sh                          |  1 +
 .../test-fixupOptionType-idempotent.nix       | 35 +++++++++++++++++++
 3 files changed, 39 insertions(+), 1 deletion(-)
 create mode 100644 lib/tests/modules/test-fixupOptionType-idempotent.nix

diff --git a/lib/modules.nix b/lib/modules.nix
index 2daf54b8da0c..7560d90aeec4 100644
--- a/lib/modules.nix
+++ b/lib/modules.nix
@@ -1550,7 +1550,9 @@ let
   # TODO: Merge this into mergeOptionDecls
   fixupOptionType =
     loc: opt:
-    if opt.type.getSubModules or null == null then
+    # With no submodules left to substitute, there's nothing to fix up.
+    # This makes fixupOptionType idempotent.
+    if opt.type.getSubModules or null == null || opt.options or [ ] == [ ] then
       if opt ? type then opt else opt // { type = types.unspecified; }
     else
       opt
diff --git a/lib/tests/modules.sh b/lib/tests/modules.sh
index 9de415536dd1..72ca379f40df 100755
--- a/lib/tests/modules.sh
+++ b/lib/tests/modules.sh
@@ -175,6 +175,7 @@ checkConfigError "In module .*test-push-down-non-attrs.nix., you're trying to de
 checkConfigError "In module .*test-push-down-non-attrs-nested.nix., you're trying to define a value of type \`bool'\n\s*rather than an attribute set for the option\n\s*\`a\.b'!" config.a.b.c ./test-push-down-non-attrs-nested.nix
 
 checkConfigOutput '^true$' config.result ./test-mergeAttrDefinitionsWithPrio.nix
+checkConfigOutput '^true$' config.result ./test-fixupOptionType-idempotent.nix
 
 # Check that a module argument is passed, also when a default is available
 # (but not needed)
diff --git a/lib/tests/modules/test-fixupOptionType-idempotent.nix b/lib/tests/modules/test-fixupOptionType-idempotent.nix
new file mode 100644
index 000000000000..761fd8353728
--- /dev/null
+++ b/lib/tests/modules/test-fixupOptionType-idempotent.nix
@@ -0,0 +1,35 @@
+{ lib, ... }:
+
+let
+  inherit (lib) mkOption types;
+  decl = file: name: {
+    _file = file;
+    pos = null;
+    options = mkOption {
+      type = types.submodule { options.${name} = mkOption { type = types.int; }; };
+    };
+  };
+  merged =
+    lib.mergeOptionDecls
+      [ "s" ]
+      [
+        (decl "a.nix" "x")
+        (decl "b.nix" "y")
+      ];
+  once = lib.fixupOptionType [ "s" ] merged;
+  twice = lib.fixupOptionType [ "s" ] once;
+  subOptions = opt: lib.attrNames (removeAttrs (opt.type.getSubOptions [ ]) [ "_module" ]);
+in
+
+{
+  options.result = mkOption { };
+  config.result =
+    assert
+      subOptions once == [
+        "x"
+        "y"
+      ];
+    # Fixing up an already fixed-up option must not drop its submodules.
+    assert subOptions twice == subOptions once;
+    true;
+}
