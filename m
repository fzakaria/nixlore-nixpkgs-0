From: "quantenzitrone" <general@dev.quantenzitrone.eu>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/3] pkgs/sets: init directory structure for packageset definitions
Date: Thu, 22 Jan 2026 04:52:36 +0000
Message-ID: <482543.patch.ee86ad70f050@nixpkgs.nixlore.dev>
In-Reply-To: <482543@nixpkgs.nixlore.dev>
References: <482543@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/482543/commits/ee86ad70f05079b30c475cea6061538feca46dbb
X-GitHub-Login: quantenzitrone
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/README.md                 |  1 +
 pkgs/sets/README.md            |  5 +++++
 pkgs/top-level/packagesets.nix | 12 ++++++++++++
 pkgs/top-level/stage.nix       |  4 ++++
 4 files changed, 22 insertions(+)
 create mode 100644 pkgs/sets/README.md
 create mode 100644 pkgs/top-level/packagesets.nix

diff --git a/pkgs/README.md b/pkgs/README.md
index 4118b92c2e14..7abcc8489645 100644
--- a/pkgs/README.md
+++ b/pkgs/README.md
@@ -20,6 +20,7 @@ See the [CONTRIBUTING.md](../CONTRIBUTING.md) document for more general informat
 - [`pkgs-lib`](./pkgs-lib): Definitions for utilities that need packages but are not needed for packages
 - [`test`](./test): Tests not directly associated with any specific packages
 - [`by-name`](./by-name): Top-level packages organised by name ([docs](./by-name/README.md))
+- [`sets`](./sets): Nested package sets ([docs](./sets/README.md)).
 - All other directories loosely categorise top-level packages definitions, see [category hierarchy][categories]
 
 ## Quick Start to Adding a Package
diff --git a/pkgs/sets/README.md b/pkgs/sets/README.md
new file mode 100644
index 000000000000..56c1a0bd6ab1
--- /dev/null
+++ b/pkgs/sets/README.md
@@ -0,0 +1,5 @@
+# Package sets
+
+All folders here containing a `packageset.nix` will be autocalled as a package set with `recurseIntoAttrs (callPackage sets/<name>/packageset.nix {})`, however since package sets often depend on some other package version, this directory stucture is relatively loose.
+
+Calling package sets that cannot be autocalled should be done in [`pkgs/top-level/packagesets.nix`](../top-level/packagesets.nix).
diff --git a/pkgs/top-level/packagesets.nix b/pkgs/top-level/packagesets.nix
new file mode 100644
index 000000000000..070e1a852ebe
--- /dev/null
+++ b/pkgs/top-level/packagesets.nix
@@ -0,0 +1,12 @@
+self: super:
+let
+  # Because of Nix's import-value cache, importing lib is free
+  lib = import ../../lib;
+in
+(lib.pipe ../sets [
+  builtins.readDir
+  (lib.filterAttrs (name: _: lib.pathIsRegularFile ../sets/${name}/packageset.nix))
+  (builtins.mapAttrs (
+    name: _: lib.recurseIntoAttrs (self.callPackage ../sets/${name}/packageset.nix { })
+  ))
+])
diff --git a/pkgs/top-level/stage.nix b/pkgs/top-level/stage.nix
index 926a132a3805..2ab9c44aaab6 100644
--- a/pkgs/top-level/stage.nix
+++ b/pkgs/top-level/stage.nix
@@ -16,6 +16,9 @@ let
   # this value gets reused even if this file is imported multiple times,
   # thanks to Nix's import-value cache.
   autoCalledPackages = import ./by-name-overlay.nix ../by-name;
+
+  # An overlay to call package sets in ../sets.
+  packageSets = import ./packagesets.nix;
 in
 
 {
@@ -341,6 +344,7 @@ let
       trivialBuilders
       splice
       autoCalledPackages
+      packageSets
       allPackages
       otherPackageSets
       aliases
