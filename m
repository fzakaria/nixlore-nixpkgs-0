From: "Johannes Kirschbauer" <hsjobeki@gmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 3/3] lib/types.either: add tests for warning in legacy case
Date: Fri, 05 Sep 2025 16:02:36 +0000
Message-ID: <440459.patch.b3cf9ce0f9d0@nixpkgs.nixlore.dev>
In-Reply-To: <440459@nixpkgs.nixlore.dev>
References: <440459@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/440459/commits/b3cf9ce0f9d01b9c1dc4b7e04fb8b28f79ee68c4
X-GitHub-Login: hsjobeki
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 lib/tests/modules.sh                          | 22 ++++++++++++
 lib/tests/modules/freeform-attrsof-either.nix | 14 ++++++++
 .../freeform-deprecated-malicous-wrong.nix    | 18 ++++++++++
 .../freeform-deprecated-malicous-wrong2.nix   | 19 +++++++++++
 .../modules/freeform-deprecated-malicous.nix  | 34 +++++++++++++++++++
 5 files changed, 107 insertions(+)
 create mode 100644 lib/tests/modules/freeform-attrsof-either.nix
 create mode 100644 lib/tests/modules/freeform-deprecated-malicous-wrong.nix
 create mode 100644 lib/tests/modules/freeform-deprecated-malicous-wrong2.nix
 create mode 100644 lib/tests/modules/freeform-deprecated-malicous.nix

diff --git a/lib/tests/modules.sh b/lib/tests/modules.sh
index fbbccd8172f6..3b402b7d856c 100755
--- a/lib/tests/modules.sh
+++ b/lib/tests/modules.sh
@@ -550,6 +550,28 @@ checkConfigOutput '/freeform-submodules.nix"$' config.fooDeclarations.0 ./freefo
 checkConfigOutput '^10$' config.free.xxx.foo ./freeform-submodules.nix
 checkConfigOutput '^10$' config.free.yyy.bar ./freeform-submodules.nix
 
+# Regression of either, due to freeform not beeing checked previously
+checkConfigOutput '^"foo"$' config.either.int ./freeform-deprecated-malicous.nix ./freeform-deprecated-malicous-wrong.nix
+NIX_ABORT_ON_WARN=1 checkConfigError "One or more definitions did not pass the type-check of the \'either\' type" config.either.int ./freeform-deprecated-malicous.nix ./freeform-deprecated-malicous-wrong.nix
+checkConfigOutput '^"foo"$' config.eitherBehindNullor.int ./freeform-deprecated-malicous.nix ./freeform-deprecated-malicous-wrong.nix
+NIX_ABORT_ON_WARN=1 checkConfigError "One or more definitions did not pass the type-check of the \'either\' type" config.eitherBehindNullor.int ./freeform-deprecated-malicous.nix ./freeform-deprecated-malicous-wrong.nix
+checkConfigOutput '^"foo"$' config.oneOf.int ./freeform-deprecated-malicous.nix ./freeform-deprecated-malicous-wrong.nix
+NIX_ABORT_ON_WARN=1 checkConfigError "One or more definitions did not pass the type-check of the \'either\' type" config.oneOf.int ./freeform-deprecated-malicous.nix ./freeform-deprecated-malicous-wrong.nix
+checkConfigOutput '^"foo"$' config.number.str ./freeform-deprecated-malicous.nix ./freeform-deprecated-malicous-wrong.nix
+NIX_ABORT_ON_WARN=1 checkConfigError "One or more definitions did not pass the type-check of the \'either\' type" config.number.str ./freeform-deprecated-malicous.nix ./freeform-deprecated-malicous-wrong.nix
+
+checkConfigOutput '^42$' config.either.int ./freeform-deprecated-malicous.nix ./freeform-deprecated-malicous-wrong2.nix
+NIX_ABORT_ON_WARN=1 checkConfigError "One or more definitions did not pass the type-check of the \'either\' type" config.either.int ./freeform-deprecated-malicous.nix ./freeform-deprecated-malicous-wrong2.nix
+checkConfigOutput '^42$' config.eitherBehindNullor.int ./freeform-deprecated-malicous.nix ./freeform-deprecated-malicous-wrong2.nix
+NIX_ABORT_ON_WARN=1 checkConfigError "One or more definitions did not pass the type-check of the \'either\' type" config.eitherBehindNullor.int ./freeform-deprecated-malicous.nix ./freeform-deprecated-malicous-wrong2.nix
+checkConfigOutput '^42$' config.oneOf.int ./freeform-deprecated-malicous.nix ./freeform-deprecated-malicous-wrong2.nix
+NIX_ABORT_ON_WARN=1 checkConfigError "One or more definitions did not pass the type-check of the \'either\' type" config.oneOf.int ./freeform-deprecated-malicous.nix ./freeform-deprecated-malicous-wrong2.nix
+checkConfigOutput '^42$' config.number.str ./freeform-deprecated-malicous.nix ./freeform-deprecated-malicous-wrong2.nix
+NIX_ABORT_ON_WARN=1 checkConfigError "One or more definitions did not pass the type-check of the \'either\' type" config.number.str ./freeform-deprecated-malicous.nix ./freeform-deprecated-malicous-wrong2.nix
+# Value OK: Fail if a warning is emitted
+NIX_ABORT_ON_WARN=1 checkConfigOutput "^42$" config.number.int ./freeform-attrsof-either.nix
+
+
 ## types.anything
 # Check that attribute sets are merged recursively
 checkConfigOutput '^null$' config.value.foo ./types-anything/nested-attrs.nix
diff --git a/lib/tests/modules/freeform-attrsof-either.nix b/lib/tests/modules/freeform-attrsof-either.nix
new file mode 100644
index 000000000000..3d6ea05a88ef
--- /dev/null
+++ b/lib/tests/modules/freeform-attrsof-either.nix
@@ -0,0 +1,14 @@
+{ lib, ... }:
+let
+  inherit (lib) types mkOption;
+in
+{
+  options.number = mkOption {
+    type = types.submodule ({
+      freeformType = types.attrsOf (types.either types.int types.int);
+    });
+    default = {
+      int = 42;
+    }; # should not emit a warning
+  };
+}
diff --git a/lib/tests/modules/freeform-deprecated-malicous-wrong.nix b/lib/tests/modules/freeform-deprecated-malicous-wrong.nix
new file mode 100644
index 000000000000..4d1e86cf5ae1
--- /dev/null
+++ b/lib/tests/modules/freeform-deprecated-malicous-wrong.nix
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
diff --git a/lib/tests/modules/freeform-deprecated-malicous-wrong2.nix b/lib/tests/modules/freeform-deprecated-malicous-wrong2.nix
new file mode 100644
index 000000000000..62c2a7befeb5
--- /dev/null
+++ b/lib/tests/modules/freeform-deprecated-malicous-wrong2.nix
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
diff --git a/lib/tests/modules/freeform-deprecated-malicous.nix b/lib/tests/modules/freeform-deprecated-malicous.nix
new file mode 100644
index 000000000000..47d5bd2f69dd
--- /dev/null
+++ b/lib/tests/modules/freeform-deprecated-malicous.nix
@@ -0,0 +1,34 @@
+{ lib, ... }:
+let
+  inherit (lib) types mkOption;
+in
+{
+  options.either = mkOption {
+    type = types.submodule ({
+      freeformType = (types.either types.int types.int);
+    });
+  };
+
+  options.eitherBehindNullor = mkOption {
+    type = types.submodule ({
+      freeformType = types.nullOr (types.either types.int types.int);
+    });
+  };
+
+  options.oneOf = mkOption {
+    type = types.submodule ({
+      freeformType = (
+        types.oneOf [
+          types.int
+          types.int
+        ]
+      );
+    });
+  };
+
+  options.number = mkOption {
+    type = types.submodule ({
+      freeformType = (types.number); # either int float
+    });
+  };
+}
