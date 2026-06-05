From: "Matt Sturgeon" <matt@sturgeon.me.uk>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/2] lib/tests/modules: test mkRemovedOptionModule
Date: Fri, 05 Jun 2026 20:16:22 +0000
Message-ID: <528556.patch.9bea08a7701e@nixpkgs.nixlore.dev>
In-Reply-To: <528556@nixpkgs.nixlore.dev>
References: <528556@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/528556/commits/9bea08a7701e264fda8762f1456aa31c3d6bc57f
X-GitHub-Login: MattSturgeon
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 lib/tests/modules.sh                       |  6 ++++++
 lib/tests/modules/assertions.nix           | 16 ++++++++++++++++
 lib/tests/modules/mkRemoveOptionModule.nix | 22 ++++++++++++++++++++++
 3 files changed, 44 insertions(+)
 create mode 100644 lib/tests/modules/assertions.nix
 create mode 100644 lib/tests/modules/mkRemoveOptionModule.nix

diff --git a/lib/tests/modules.sh b/lib/tests/modules.sh
index 4eb86ddd4962..1d5c8bda8afc 100755
--- a/lib/tests/modules.sh
+++ b/lib/tests/modules.sh
@@ -773,6 +773,12 @@ checkConfigOutput "^true$" config.result ./doRename-condition.nix ./doRename-con
 checkConfigOutput "^true$" config.result ./doRename-condition.nix ./doRename-condition-no-enable.nix
 checkConfigOutput "^true$" config.result ./doRename-condition.nix ./doRename-condition-migrated.nix
 
+# mkRemoveOptionModule
+checkConfigError 'error: The option `a\.b. can no longer be used since it'\''s been removed\. instructions\s*$' config.a.b ./mkRemoveOptionModule.nix
+checkConfigError 'error: The option `c\.d\.e. can no longer be used since it'\''s been removed\.\s*$' config.c.d.e ./mkRemoveOptionModule.nix
+checkConfigError 'error: list index . in .* is out of range\s*$' config.errors.1 ./mkRemoveOptionModule.nix
+checkConfigOutput '^"The option definition `a\.b. in `example-file. no longer has any effect; please remove it\.\\ninstructions\\n"$' config.errors.0 ./mkRemoveOptionModule.nix
+
 # Anonymous modules get deduplicated by key
 checkConfigOutput '^"pear"$' config.once.raw ./merge-module-with-key.nix
 checkConfigOutput '^"pear\\npear"$' config.twice.raw ./merge-module-with-key.nix
diff --git a/lib/tests/modules/assertions.nix b/lib/tests/modules/assertions.nix
new file mode 100644
index 000000000000..9607f2fcfcad
--- /dev/null
+++ b/lib/tests/modules/assertions.nix
@@ -0,0 +1,16 @@
+{ lib, ... }:
+# Based on <nixpkgs/nixos/modules/misc/assertions.nix>
+{
+  options = {
+    assertions = lib.mkOption {
+      type = lib.types.listOf lib.types.unspecified;
+      default = [ ];
+      internal = true;
+    };
+    warnings = lib.mkOption {
+      type = lib.types.listOf lib.types.str;
+      default = [ ];
+      internal = true;
+    };
+  };
+}
diff --git a/lib/tests/modules/mkRemoveOptionModule.nix b/lib/tests/modules/mkRemoveOptionModule.nix
new file mode 100644
index 000000000000..d328d9f74488
--- /dev/null
+++ b/lib/tests/modules/mkRemoveOptionModule.nix
@@ -0,0 +1,22 @@
+{ lib, config, ... }:
+{
+  imports = [
+    ./assertions.nix
+    (lib.mkRemovedOptionModule [ "a" "b" ] "instructions")
+    (lib.mkRemovedOptionModule [ "c" "d" "e" ] "")
+  ];
+
+  options = {
+    errors = lib.mkOption {
+      type = lib.types.listOf lib.types.str;
+      default = map (x: x.message) (lib.filter (x: !x.assertion) config.assertions);
+    };
+  };
+
+  config = {
+    a.b = lib.mkDefinition {
+      file = "example-file";
+      value = 1234;
+    };
+  };
+}
