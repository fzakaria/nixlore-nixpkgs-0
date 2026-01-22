From: "quantenzitrone" <general@dev.quantenzitrone.eu>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/5] pkgs/sets: init directory structure for package set definitions
Date: Thu, 22 Jan 2026 04:26:38 +0000
Message-ID: <482538.patch.b62dbc33a3f3@nixpkgs.nixlore.dev>
In-Reply-To: <482538@nixpkgs.nixlore.dev>
References: <482538@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/482538/commits/b62dbc33a3f3fa19fda6f22d9b0be686aeafef37
X-GitHub-Login: quantenzitrone
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/README.md                  |   1 +
 pkgs/sets/README.md             | 142 ++++++++++++++++++++++++++++++++
 pkgs/top-level/package-sets.nix |  88 ++++++++++++++++++++
 pkgs/top-level/stage.nix        |  16 ++++
 4 files changed, 247 insertions(+)
 create mode 100644 pkgs/sets/README.md
 create mode 100644 pkgs/top-level/package-sets.nix

diff --git a/pkgs/README.md b/pkgs/README.md
index 7b98737bac68..c95fec5dde49 100644
--- a/pkgs/README.md
+++ b/pkgs/README.md
@@ -20,6 +20,7 @@ See the [CONTRIBUTING.md](../CONTRIBUTING.md) document for more general informat
 - [`pkgs-lib`](./pkgs-lib): Definitions for utilities that need packages but are not needed for packages
 - [`test`](./test): Tests not directly associated with any specific packages
 - [`by-name`](./by-name): Top-level packages organised by name ([docs](./by-name/README.md))
+- [`sets`](./sets): Package sets ([docs](./sets/README.md)).
 - All other directories loosely categorise top-level package definitions, see [category hierarchy][categories]
 
 ## Quick Start to Adding a Package
diff --git a/pkgs/sets/README.md b/pkgs/sets/README.md
new file mode 100644
index 000000000000..5cf71c1aa0e2
--- /dev/null
+++ b/pkgs/sets/README.md
@@ -0,0 +1,142 @@
+# Package sets
+
+Package sets are defined here.
+Most of them will get auto called through `pkgs/top-level/package-sets.nix`.
+
+Any package set that has file `packageset.nix` is not automatically called.
+
+There are several special files and directories:
+
+## `by-name/` (optional)
+
+Is a sharded directory structure for isolated package definitions as defined by RFC 140.
+This sharded structure is checked in the CI by `nixpkgs-vet`.
+
+## `functions.nix` (required)
+
+Is an overlay containing definitons of functions
+like `buildFishPlugin`, `buildPythonPackage`.
+e.g.
+```nix
+self: super: {
+  buildFooBarPackage = import ./buildFooBarPackage self;
+}
+```
+
+## `manual-packages.nix` (required)
+
+Is an overlay containing derivations outside the `by-name` structure like
+- auto generated packages
+- the migration of package sets will initially keep the `by-name` structure empty and
+  only fill it gradually, simplifying the migration of large package sets
+
+e.g.
+```nix
+self: super:
+import ./generated.nix self super
+// {
+  foo = self.callPackage ./non-by-name/foobar;
+}
+```
+
+## `aliases.nix` (required)
+
+Is an overlay containing aliases for packages in the package set
+like `pkgs/top-level/aliases.nix` does for the top-level.
+e.g.
+```nix
+self: super:
+let
+  inherit (self.pkgs) lib;
+in
+{
+  # (warnAlias would have to move to lib for this)
+  fooo = lib.warnAlias "'fooo' has been renamed to 'foo'" self.foo;
+  awawa_1 = builtins.throw "'awawa_1' has been removed, please use a newer version of 'awawa' like 'awawa_2'";
+}
+```
+
+## `packageset.nix` (optional)
+
+The entry point to a package set.
+If it exists, it must be manually called from `pkgs/top-level/package-sets.nix`.
+
+The `packageset.nix` MUST handle:
+- the calling of the `by-name` structure (using `pkgs/top-level/by-name-overlay.nix`)
+- overlaying the files `functions.nix`, `manual-packages.nix`, `aliases.nix`.
+- asserting that each overlay does not override packages from the previous overlay.
+
+e.g. for fooPackages
+```nix
+{
+  lib,
+  newScope,
+}:
+foo:
+let
+  dirname = "fooPackages";
+in
+lib.pipe (x: { inherit foo; }) [
+  # overlay all autocalled by-name packages
+  (lib.extends (
+    self: super:
+    let
+      res = import ../../top-level/by-name-overlay.nix ./by-name self super;
+      conflictingAttrs = lib.intersectAttrs res super;
+    in
+    assert lib.assertMsg (conflictingAttrs == { }) (
+      "The following attributes were defined both in `pkgs/sets/${dirname}/by-name` and elsewhere: "
+      + "${lib.concatStringsSep ", " (lib.attrNames conflictingAttrs)}"
+    );
+    res
+  ))
+
+  # overlay functions
+  (lib.extends (
+    self: super:
+    let
+      res = import ./functions.nix self super;
+      conflictingAttrs = lib.intersectAttrs res super;
+    in
+    assert lib.assertMsg (conflictingAttrs == { }) (
+      "The following attributes were defined both in `pkgs/sets/${dirname}/functions.nix` and elsewhere, "
+      + "most likely in `pkgs/sets/${dirname}/by-name/`: "
+      + (lib.concatStringsSep ", " (lib.attrNames conflictingAttrs))
+    );
+    res
+  ))
+
+  # overlay manual packages
+  (lib.extends (
+    self: super:
+    let
+      res = import ./manual-packages.nix self super;
+      conflictingAttrs = lib.intersectAttrs res super;
+    in
+    assert lib.assertMsg (conflictingAttrs == { }) (
+      "The following attributes were defined both in `pkgs/sets/${dirname}/manual-packages.nix` and elsewhere, "
+      + "most likely in `pkgs/sets/${dirname}/by-name/` or `pkgs/sets/${dirname}/functions.nix`: "
+      + (lib.concatStringsSep ", " (lib.attrNames conflictingAttrs))
+    );
+    res
+  ))
+
+  # overlay aliases
+  (lib.extends (
+    self: super:
+    let
+      res = import ./aliases.nix self super;
+      conflictingAttrs = builtins.intersectAttrs res super;
+    in
+    assert lib.assertMsg (conflictingAttrs == { }) (
+      "The following attributes were defined both in `pkgs/sets/${dirname}/aliases.nix` and elsewhere, "
+      + "most likely in `pkgs/sets/${dirname}/by-name/`, `pkgs/sets/${dirname}/functions.nix` or `pkgs/sets/${dirname}/manual-packages.nix`: "
+      + (lib.concatStringsSep ", " (lib.attrNames conflictingAttrs))
+    );
+    (lib.optionalAttrs config.allowAliases res)
+  ))
+
+  # make a new scope
+  (lib.makeScope self.newScope)
+]
+```
diff --git a/pkgs/top-level/package-sets.nix b/pkgs/top-level/package-sets.nix
new file mode 100644
index 000000000000..83afde3fbc8f
--- /dev/null
+++ b/pkgs/top-level/package-sets.nix
@@ -0,0 +1,88 @@
+self: super:
+let
+  # Because of Nix's import-value cache, importing lib is free
+  lib = import ../../lib;
+
+  inherit (self)
+    config
+    ;
+in
+
+# autocalled sets
+lib.pipe ../sets [
+  builtins.readDir
+  # filter out non directories like README.md
+  (lib.filterAttrs (_: value: value == "directory"))
+
+  # filter out manually called package sets
+  (lib.filterAttrs (name: _: !(lib.pathExists ../sets/${name}/packageset.nix)))
+
+  # autocall
+  (lib.mapAttrs (
+    name: _:
+    lib.pipe (self: { }) [
+
+      # overlay all autocalled by-name packages
+      (lib.extends (
+        self: super:
+        lib.optionalAttrs (lib.pathExists ../sets/${name}/by-name) (
+          import ./by-name-overlay.nix ../sets/${name}/by-name self super
+        )
+      ))
+
+      # overlay functions
+      (lib.extends (
+        self: super:
+        let
+          res = import ../sets/${name}/functions.nix self super;
+          conflictingAttrs = lib.intersectAttrs res super;
+        in
+        assert lib.assertMsg (conflictingAttrs == { }) (
+          "The following attributes were defined both in `pkgs/sets/${name}/functions.nix` and elsewhere, "
+          + "most likely in `pkgs/sets/${name}/by-name/`: "
+          + (lib.concatStringsSep ", " (lib.attrNames conflictingAttrs))
+        );
+        res
+      ))
+
+      # overlay manual packages
+      (lib.extends (
+        self: super:
+        let
+          res = import ../sets/${name}/manual-packages.nix self super;
+          conflictingAttrs = builtins.intersectAttrs res super;
+        in
+        assert lib.assertMsg (conflictingAttrs == { }) (
+          "The following attributes were defined both in `pkgs/sets/${name}/manual-packages.nix` and elsewhere, "
+          + "most likely in `pkgs/sets/${name}/by-name/` or `pkgs/sets/${name}/functions.nix`: "
+          + (lib.concatStringsSep ", " (lib.attrNames conflictingAttrs))
+        );
+        res
+      ))
+
+      # overlay aliases
+      (lib.extends (
+        self: super:
+        let
+          res = import ../sets/${name}/aliases.nix self super;
+          conflictingAttrs = builtins.intersectAttrs res super;
+        in
+        assert lib.assertMsg (conflictingAttrs == { }) (
+          "The following attributes were defined both in `pkgs/sets/${name}/aliases.nix` and elsewhere, "
+          + "most likely in `pkgs/sets/${name}/by-name/`, `pkgs/sets/${name}/functions.nix` or `pkgs/sets/${name}/manual-packages.nix`: "
+          + (lib.concatStringsSep ", " (lib.attrNames conflictingAttrs))
+        );
+        (lib.optionalAttrs config.allowAliases res)
+      ))
+
+      # make a new scope and recurse into it
+      (lib.makeScope self.newScope)
+      lib.recurseIntoAttrs
+    ]
+  ))
+]
+
+# manually called sets
+// {
+
+}
diff --git a/pkgs/top-level/stage.nix b/pkgs/top-level/stage.nix
index e42a77c8a111..c10226fef95f 100644
--- a/pkgs/top-level/stage.nix
+++ b/pkgs/top-level/stage.nix
@@ -16,6 +16,21 @@ let
   # this value gets reused even if this file is imported multiple times,
   # thanks to Nix's import-value cache.
   autoCalledPackages = import ./by-name-overlay.nix ../by-name;
+
+  # An overlay to call package sets in ../sets.
+  packageSets =
+    self: super:
+    let
+      res = import ./package-sets.nix self super;
+      conflictingAttrs = builtins.intersectAttrs res super;
+    in
+    assert
+      (conflictingAttrs == { })
+      ||
+        throw "The following attributes were defined both in `pkgs/top-level/package-sets.nix` and elsewhere, "
+        + "most likely in `pkgs/by-name/` or `pkgs/top-level/all-packages.nix`: "
+        + "${builtins.concatStringsSep ", " (builtins.attrNames conflictingAttrs)}";
+    res;
 in
 
 {
@@ -363,6 +378,7 @@ let
       trivialBuilders
       splice
       autoCalledPackages
+      packageSets
       allPackages
       otherPackageSets
       aliases
