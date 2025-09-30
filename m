From: "yunfachi" <yunfachi@gmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 47/48] lib/tests/modules/option-type-merging-with-extended: init
Date: Tue, 30 Sep 2025 17:03:13 +0000
Message-ID: <447536.patch.fcf2af9973f7@nixpkgs.nixlore.dev>
In-Reply-To: <447536@nixpkgs.nixlore.dev>
References: <447536@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/447536/commits/fcf2af9973f74ab66c0a5595bfc6cd42acf11b34
X-GitHub-Login: yunfachi
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 lib/tests/modules.sh                          |  3 +++
 .../option-type-merging-with-extended.nix     | 21 +++++++++++++++++++
 2 files changed, 24 insertions(+)
 create mode 100644 lib/tests/modules/option-type-merging-with-extended.nix

diff --git a/lib/tests/modules.sh b/lib/tests/modules.sh
index c40adf48adf1..2a36f1031c6c 100755
--- a/lib/tests/modules.sh
+++ b/lib/tests/modules.sh
@@ -496,6 +496,9 @@ checkConfigOutput '^"extendedSimple \(extended simple\)"$' options.extendedSimpl
 checkConfigOutput '^"description-based-extendedDescription"$' options.extendedDescriptionOption.type.name ./option-type-extending.nix
 checkConfigOutput '^"description-based-extendedDescription"$' options.extendedDescriptionOption.type.description ./option-type-extending.nix
 
+# Check option type merging with extended types
+checkConfigError 'A definition for option .foo. is not of type .string.. Definition values:\n\s*- In .*: "wrong start"' config.foo ./option-type-merging-with-extended.nix
+
 # Test type.functor.wrapped deprecation warning
 # should emit the warning on:
 # - merged types
diff --git a/lib/tests/modules/option-type-merging-with-extended.nix b/lib/tests/modules/option-type-merging-with-extended.nix
new file mode 100644
index 000000000000..9fe5ebbf4d2b
--- /dev/null
+++ b/lib/tests/modules/option-type-merging-with-extended.nix
@@ -0,0 +1,21 @@
+{ lib, ... }:
+{
+  imports = [
+    {
+      options.foo = lib.mkOption {
+        type = lib.types.str;
+      };
+    }
+    {
+      options.foo = lib.mkOption {
+        type = lib.types.str.extend (
+          final: prev: {
+            check = x: prev.check x && lib.strings.hasPrefix "start" x;
+          }
+        );
+      };
+    }
+  ];
+
+  config.foo = "wrong start";
+}
