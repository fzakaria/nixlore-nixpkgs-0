From: "Grayson Tinker" <graysontinker@gmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] pkgs/top-level/minfeatures: move from lib/minfeatures
Date: Sun, 12 Jul 2026 20:40:12 +0000
Message-ID: <541192.patch.a8246530cafc@nixpkgs.nixlore.dev>
In-Reply-To: <541192@nixpkgs.nixlore.dev>
References: <541192@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/541192/commits/a8246530cafcff569de8a325910f3e1054011c68
X-GitHub-Login: GraysonTinker
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

This file only applies to `pkgs`, so it makes more sense to have it here.
This also opens up lib/minfeatures.nix for an actual lib-specific minimum, if desired.
---
 default.nix                    |  4 +++-
 lib/README.md                  |  1 -
 lib/minfeatures.nix            | 19 -------------------
 pkgs/README.md                 |  1 +
 pkgs/top-level/minfeatures.nix | 19 +++++++++++++++++++
 5 files changed, 23 insertions(+), 21 deletions(-)
 delete mode 100644 lib/minfeatures.nix
 create mode 100644 pkgs/top-level/minfeatures.nix

diff --git a/default.nix b/default.nix
index 747bdf57e74f..ecbc6e05a562 100644
--- a/default.nix
+++ b/default.nix
@@ -1,5 +1,7 @@
 let
-  missingFeatures = map ({ description, ... }: description) (import ./lib/minfeatures.nix).missing;
+  missingFeatures =
+    map ({ description, ... }: description)
+      (import ./pkgs/top-level/minfeatures.nix).missing;
 in
 
 if missingFeatures != [ ] then
diff --git a/lib/README.md b/lib/README.md
index d7c757a15c8c..87e1f5a5e4b8 100644
--- a/lib/README.md
+++ b/lib/README.md
@@ -19,7 +19,6 @@ This file evaluates to an attribute set containing two separate kinds of attribu
   Example: `lib.take` is an alias for `lib.lists.take`.
 
 Most files in this directory are definitions of sub-libraries, but there are a few others:
-- [`minfeatures.nix`](minfeatures.nix): A list of conditions for the used Nix version to match that are required to evaluate Nixpkgs.
 - [`tests`](tests): Tests, see [Running tests](#running-tests)
   - [`release.nix`](tests/release.nix): A derivation aggregating all tests
   - [`misc.nix`](tests/misc.nix): Evaluation unit tests for most sub-libraries
diff --git a/lib/minfeatures.nix b/lib/minfeatures.nix
deleted file mode 100644
index da804a854942..000000000000
--- a/lib/minfeatures.nix
+++ /dev/null
@@ -1,19 +0,0 @@
-let
-  features = [
-    {
-      description = "the `nixVersion` builtin";
-      condition = builtins ? nixVersion;
-    }
-    {
-      description = "`builtins.nixVersion` reports at least 2.18";
-      condition = builtins ? nixVersion && builtins.compareVersions "2.18" builtins.nixVersion != 1;
-    }
-  ];
-
-  evaluated = builtins.partition ({ condition, ... }: condition) features;
-in
-{
-  all = features;
-  supported = evaluated.right;
-  missing = evaluated.wrong;
-}
diff --git a/pkgs/README.md b/pkgs/README.md
index 2f1f0434d3e2..f94ccb96880a 100644
--- a/pkgs/README.md
+++ b/pkgs/README.md
@@ -7,6 +7,7 @@ See the [CONTRIBUTING.md](../CONTRIBUTING.md) document for more general informat
 
 - [`top-level`](./top-level): Entrypoints, package set aggregations
   - [`impure.nix`](./top-level/impure.nix), [`default.nix`](./top-level/default.nix), [`config.nix`](./top-level/config.nix): Definitions for the evaluation entry point of `import <nixpkgs>`
+  - [`minfeatures.nix`](./top-level/minfeatures.nix): A list of conditions for the used Nix version to match that are required to evaluate Nixpkgs.
   - [`stage.nix`](./top-level/stage.nix), [`all-packages.nix`](./top-level/all-packages.nix), [`by-name-overlay.nix`](./top-level/by-name-overlay.nix), [`splice.nix`](./top-level/splice.nix): Definitions for the top-level attribute set made available through `import <nixpkgs> {…}`
   - `*-packages.nix`, [`linux-kernels.nix`](./top-level/linux-kernels.nix), [`unixtools.nix`](./top-level/unixtools.nix): Aggregations of nested package sets defined in `development`
   - [`aliases.nix`](./top-level/aliases.nix), [`python-aliases.nix`](./top-level/python-aliases.nix): Aliases for package definitions that have been renamed or removed
diff --git a/pkgs/top-level/minfeatures.nix b/pkgs/top-level/minfeatures.nix
new file mode 100644
index 000000000000..da804a854942
--- /dev/null
+++ b/pkgs/top-level/minfeatures.nix
@@ -0,0 +1,19 @@
+let
+  features = [
+    {
+      description = "the `nixVersion` builtin";
+      condition = builtins ? nixVersion;
+    }
+    {
+      description = "`builtins.nixVersion` reports at least 2.18";
+      condition = builtins ? nixVersion && builtins.compareVersions "2.18" builtins.nixVersion != 1;
+    }
+  ];
+
+  evaluated = builtins.partition ({ condition, ... }: condition) features;
+in
+{
+  all = features;
+  supported = evaluated.right;
+  missing = evaluated.wrong;
+}
