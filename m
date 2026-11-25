From: "quantenzitrone" <general@dev.quantenzitrone.eu>
To: nixpkgs@nixlore.dev
Subject: [PATCH 2/3] pkgs/sets: init directory structure for package set definitions
Date: Wed, 25 Nov 2026 05:30:32 +0000
Message-ID: <592831.patch.8291051f0808@nixpkgs.nixlore.dev>
In-Reply-To: <592831@nixpkgs.nixlore.dev>
References: <592831@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/592831/commits/8291051f08083768cb2b28955d248ad0ad076e03
X-GitHub-Login: quantenzitrone
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/README.md                  |   1 +
 pkgs/sets/README.md             | 108 ++++++++++++++++++++++++++++++++
 pkgs/top-level/package-sets.nix |  59 +++++++++++++++++
 pkgs/top-level/stage.nix        |   4 ++
 4 files changed, 172 insertions(+)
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
index 000000000000..825337dc529c
--- /dev/null
+++ b/pkgs/sets/README.md
@@ -0,0 +1,108 @@
+# Package sets
+
+
+Package sets here _must_ have a sub directory called `by-name/`
+and the files `overrides.nix`, `functions.nix`, `aliases.nix` and `manual-packages.nix`.
+
+Package sets here _may_ have a file `packageset.nix` which results in them not being autocalled.
+All package sets without this file are autocalled.
+
+## `by-name/`
+
+Is a sharded directory structure for isolated package definitions as defined by RFC 140.
+This sharded structure is checked in the CI by `nixpkgs-vet`.
+If there are no packages that fit into this structure, it may be empty.
+
+## `overrides.nix`
+
+Is an overlay containing overrides for packages in the `by-name` structure.
+This is something we try to keep empty (`final: prev: {}`).
+Most, maybe all, overrides can be inlined in the package.
+e.g.
+```nix
+final: prev: {
+  # inlineability debateable since it complicates overriding
+  fooFull = final.foo.override {
+    withMeow = true;
+    withBeep = true;
+  };
+
+  # useless inlineable override
+  bar = final.callPackage by-name/bar/package.nix {
+    foo = final.fooFull;
+  };
+}
+```
+
+## `functions.nix`
+Is an overlay containing definitons of functions
+like `buildFishPlugin`, `buildPythonPackage`.
+e.g.
+```nix
+final: prev: {
+  buildFooBarPackage = import ./buildFooBarPackage final;
+}
+```
+
+## `aliases.nix`
+Is an overlay containing aliases for packages in package sets behind `optionalAttrs config.allowAliases`
+like `top-level/aliases.nix` does for the top-level.
+e.g.
+```nix
+final: prev:
+let
+  inherit (final) lib;
+in
+{
+  # (warnAlias would have to move to lib for this)
+  fooo = lib.warnAlias "'fooo' has been renamed to 'foo'" final.foo;
+  awawa_1 = builtins.throw "'awawa_1' has been deprecated, please use a newer version of 'awawa' like 'awawa_2'";
+}
+```
+
+## `manual-packages.nix`
+Is an overlay containing derivations outside the `by-name` structure like
+- auto generated packages
+- the migration of (large) package sets can initially keep the `by-name` structure empty and
+  only fill it gradually, simplifying the migration of large package sets
+
+
+## `packageset.nix`
+
+The `packageset.nix` _must_ handle the calling of the `by-name` structure
+(which should be easy by using `pkgs/top-level/by-name-overlay.nix`)
+as well as the files `overrides.nix`, `functions.nix`, `aliases.nix` and `manual-packages.nix`.
+Since the `packageset.nix` is not automatically called
+there is no need to place any more restrictions on this file,
+which allows package sets to be flexible.
+Calling these package sets should be done in a file in `pkgs/top-level` e.g.
+- `top-level/package-sets.nix` → have all package sets in one place
+- `top-level/all-packages.nix` → only have autocalled packages in a separate file → file is small
+
+e.g.
+```nix
+{
+  lib,
+  newScope,
+}:
+python:
+lib.makeScope newScope (
+  self:
+  lib.fix (
+    lib.extend
+      (x: {
+        inherit python;
+      })
+      [
+        (import ../../top-level/by-name-overlay.nix ./by-name)
+        (lib.extends (
+          self: super:
+          lib.optionalAttrs self.config.allowAliases (import (../sets/${name}/aliases.nix) self super)
+        ))
+        (import ./functions.nix)
+        (import ./manual-packages.nix)
+        (import ./overrides.nix)
+      ]
+  )
+)
+```
diff --git a/pkgs/top-level/package-sets.nix b/pkgs/top-level/package-sets.nix
new file mode 100644
index 000000000000..bc4a58b17e7b
--- /dev/null
+++ b/pkgs/top-level/package-sets.nix
@@ -0,0 +1,59 @@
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
+      # overlay all autocalled by-name packages
+      (lib.extends (
+        self: super:
+        lib.optionalAttrs (lib.pathExists ../sets/${name}/by-name) (
+          import ./by-name-overlay.nix ../sets/${name}/by-name self super
+        )
+      ))
+
+      # overlay aliases
+      (lib.extends (
+        self: super:
+        lib.optionalAttrs config.allowAliases (
+          import ../sets/${name}/aliases.nix self super # wrap!
+        )
+      ))
+
+      # overlay functions
+      (lib.extends (import ../sets/${name}/functions.nix))
+
+      # overlay manual packages
+      (lib.extends (import ../sets/${name}/manual-packages.nix))
+
+      # overlay overrides
+      (lib.extends (import ../sets/${name}/overrides.nix))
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
index e42a77c8a111..a9c6c94583ea 100644
--- a/pkgs/top-level/stage.nix
+++ b/pkgs/top-level/stage.nix
@@ -16,6 +16,9 @@ let
   # this value gets reused even if this file is imported multiple times,
   # thanks to Nix's import-value cache.
   autoCalledPackages = import ./by-name-overlay.nix ../by-name;
+
+  # An overlay to call package sets in ../sets.
+  packageSets = import ./package-sets.nix;
 in
 
 {
@@ -363,6 +366,7 @@ let
       trivialBuilders
       splice
       autoCalledPackages
+      packageSets
       allPackages
       otherPackageSets
       aliases
