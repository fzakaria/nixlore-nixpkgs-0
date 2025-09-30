From: "yunfachi" <yunfachi@gmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 48/48] lib/tests/modules/option-type-merging-with-add-check: init
Date: Tue, 30 Sep 2025 17:03:14 +0000
Message-ID: <447536.patch.03671f73d423@nixpkgs.nixlore.dev>
In-Reply-To: <447536@nixpkgs.nixlore.dev>
References: <447536@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/447536/commits/03671f73d42385178fa5a46ae6a74eaf6beb23fb
X-GitHub-Login: yunfachi
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 lib/tests/modules.sh                          |  3 +++
 .../option-type-merging-with-add-check.nix    | 19 +++++++++++++++++++
 2 files changed, 22 insertions(+)
 create mode 100644 lib/tests/modules/option-type-merging-with-add-check.nix

diff --git a/lib/tests/modules.sh b/lib/tests/modules.sh
index 2a36f1031c6c..315317b30462 100755
--- a/lib/tests/modules.sh
+++ b/lib/tests/modules.sh
@@ -496,6 +496,9 @@ checkConfigOutput '^"extendedSimple \(extended simple\)"$' options.extendedSimpl
 checkConfigOutput '^"description-based-extendedDescription"$' options.extendedDescriptionOption.type.name ./option-type-extending.nix
 checkConfigOutput '^"description-based-extendedDescription"$' options.extendedDescriptionOption.type.description ./option-type-extending.nix
 
+# Check option type merging with addCheck types
+checkConfigError 'Always fails. No value allowed.' config.foo ./option-type-merging-with-add-check.nix
+
 # Check option type merging with extended types
 checkConfigError 'A definition for option .foo. is not of type .string.. Definition values:\n\s*- In .*: "wrong start"' config.foo ./option-type-merging-with-extended.nix
 
diff --git a/lib/tests/modules/option-type-merging-with-add-check.nix b/lib/tests/modules/option-type-merging-with-add-check.nix
new file mode 100644
index 000000000000..1b0924f33b08
--- /dev/null
+++ b/lib/tests/modules/option-type-merging-with-add-check.nix
@@ -0,0 +1,19 @@
+{ lib, ... }:
+let
+  stringWithCheck = lib.types.addCheck lib.types.str (v: throw "Always fails. No value allowed.");
+in
+{
+  imports = [
+    {
+      options.foo = lib.mkOption {
+        type = stringWithCheck;
+        default = "foo";
+      };
+    }
+    {
+      options.foo = lib.mkOption {
+        type = stringWithCheck;
+      };
+    }
+  ];
+}
