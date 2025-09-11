From: "Wolfgang Walther" <walther@technowledgy.de>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/6] lib.makeAlias: init with by-name support
Date: Thu, 11 Sep 2025 15:33:28 +0000
Message-ID: <442066.patch.5416614eb4d1@nixpkgs.nixlore.dev>
In-Reply-To: <442066@nixpkgs.nixlore.dev>
References: <442066@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/442066/commits/5416614eb4d1883a0c85f07a46441270f45c57fd
X-GitHub-Login: wolfgangwalther
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 lib/customisation.nix                        | 29 ++++++++++++++++++++
 lib/default.nix                              |  1 +
 pkgs/by-name/do/docker-sync/package.nix      |  5 ++++
 pkgs/by-name/fo/follow/package.nix           |  5 ++++
 pkgs/by-name/op/open-timeline-io/package.nix |  5 ++++
 pkgs/by-name/po/postcss-cli/package.nix      |  5 ++++
 pkgs/top-level/aliases.nix                   |  4 ---
 pkgs/top-level/by-name-overlay.nix           | 24 +++++++++++-----
 8 files changed, 67 insertions(+), 11 deletions(-)
 create mode 100644 pkgs/by-name/do/docker-sync/package.nix
 create mode 100644 pkgs/by-name/fo/follow/package.nix
 create mode 100644 pkgs/by-name/op/open-timeline-io/package.nix
 create mode 100644 pkgs/by-name/po/postcss-cli/package.nix

diff --git a/lib/customisation.nix b/lib/customisation.nix
index 16f248cd1b20..1666477590e1 100644
--- a/lib/customisation.nix
+++ b/lib/customisation.nix
@@ -365,6 +365,35 @@ rec {
     else
       mapAttrs mkAttrOverridable pkgs;
 
+  makeAlias =
+    let
+      currentRelease = lib.versions.majorMinor lib.version;
+    in
+    self: name:
+    {
+      type,
+      package ? null,
+      reason ? null,
+      release ? null,
+    }:
+    assert type == "alias";
+    if release == null then
+      self.${package}
+    else if release != currentRelease then
+      if package == null then
+        abort "Throw for '${name}' was added in ${release}. The alias must now be removed."
+      else
+        abort "Warning for '${name}' was added in ${release}. The alias must now be converted to a throw."
+    else if package == null || !self.config.allowAliases then
+      {
+        type = "error";
+        meta = throw "'${name}' was removed because it was ${reason}.";
+      }
+    else
+      lib.warnOnInstantiate
+        "'${name}' was renamed to '${package}'. The alias will be removed in the next release."
+        self.${package};
+
   /**
     Add attributes to each output of a derivation without changing
     the derivation itself and check a given condition when evaluating.
diff --git a/lib/default.nix b/lib/default.nix
index 1008025d8d18..2a7029c08735 100644
--- a/lib/default.nix
+++ b/lib/default.nix
@@ -394,6 +394,7 @@ let
         makeOverridable
         callPackageWith
         callPackagesWith
+        makeAlias
         extendDerivation
         hydraJob
         makeScope
diff --git a/pkgs/by-name/do/docker-sync/package.nix b/pkgs/by-name/do/docker-sync/package.nix
new file mode 100644
index 000000000000..66715a3e4aac
--- /dev/null
+++ b/pkgs/by-name/do/docker-sync/package.nix
@@ -0,0 +1,5 @@
+{
+  type = "alias";
+  release = "25.11";
+  reason = "broken and unmaintained";
+}
diff --git a/pkgs/by-name/fo/follow/package.nix b/pkgs/by-name/fo/follow/package.nix
new file mode 100644
index 000000000000..8c4287addc9a
--- /dev/null
+++ b/pkgs/by-name/fo/follow/package.nix
@@ -0,0 +1,5 @@
+{
+  type = "alias";
+  release = "25.05";
+  package = "folo";
+}
diff --git a/pkgs/by-name/op/open-timeline-io/package.nix b/pkgs/by-name/op/open-timeline-io/package.nix
new file mode 100644
index 000000000000..c004808128f4
--- /dev/null
+++ b/pkgs/by-name/op/open-timeline-io/package.nix
@@ -0,0 +1,5 @@
+{
+  type = "alias";
+  release = "25.11";
+  package = "opentimelineio";
+}
diff --git a/pkgs/by-name/po/postcss-cli/package.nix b/pkgs/by-name/po/postcss-cli/package.nix
new file mode 100644
index 000000000000..5151ff426304
--- /dev/null
+++ b/pkgs/by-name/po/postcss-cli/package.nix
@@ -0,0 +1,5 @@
+{
+  type = "alias";
+  release = "25.05";
+  reason = "broken";
+}
diff --git a/pkgs/top-level/aliases.nix b/pkgs/top-level/aliases.nix
index c0a8bebea550..dedec70982d7 100644
--- a/pkgs/top-level/aliases.nix
+++ b/pkgs/top-level/aliases.nix
@@ -771,7 +771,6 @@ mapAliases {
   docker_27 = throw "'docker_27' has been removed because it has been unmaintained since May 2025. Use docker_28 or newer instead."; # Added 2025-06-15
   docker-compose_1 = throw "'docker-compose_1' has been removed because it has been unmaintained since May 2021. Use docker-compose instead."; # Added 2024-07-29
   docker-distribution = distribution; # Added 2023-12-26
-  docker-sync = throw "'docker-sync' has been removed because it was broken and unmaintained"; # Added 2025-08-26
   dolphin-emu-beta = dolphin-emu; # Added 2023-02-11
   dolphinEmu = throw "'dolphinEmu' has been renamed to/replaced by 'dolphin-emu'"; # Converted to throw 2024-10-17
   dolphinEmuMaster = throw "'dolphinEmuMaster' has been renamed to/replaced by 'dolphin-emu-beta'"; # Converted to throw 2024-10-17
@@ -926,7 +925,6 @@ mapAliases {
   fmt_8 = throw "fmt_8 has been removed as it is obsolete and was no longer used in the tree"; # Added 2024-11-12
   fntsample = throw "fntsample has been removed as it is unmaintained upstream"; # Added 2025-04-21
   foldingathome = throw "'foldingathome' has been renamed to/replaced by 'fahclient'"; # Converted to throw 2024-10-17
-  follow = lib.warnOnInstantiate "follow has been renamed to folo" folo; # Added 2025-05-18
   forgejo-actions-runner = forgejo-runner; # Added 2024-04-04
   fornalder = throw "'fornalder' has been removed as it is unmaintained upstream"; # Added 2025-01-25
   foundationdb71 = throw "foundationdb71 has been removed; please upgrade to foundationdb73"; # Added 2024-12-28
@@ -1839,7 +1837,6 @@ mapAliases {
   openssl_3_0 = openssl_3; # Added 2022-06-27
   opensycl = lib.warnOnInstantiate "'opensycl' has been renamed to 'adaptivecpp'" adaptivecpp; # Added 2024-12-04
   opensyclWithRocm = lib.warnOnInstantiate "'opensyclWithRocm' has been renamed to 'adaptivecppWithRocm'" adaptivecppWithRocm; # Added 2024-12-04
-  open-timeline-io = lib.warnOnInstantiate "'open-timeline-io' has been renamed to 'opentimelineio'" opentimelineio; # Added 2025-08-10
   opentofu-ls = lib.warnOnInstantiate "'opentofu-ls' has been renamed to 'tofu-ls'" tofu-ls; # Added 2025-06-10
   openvdb_11 = throw "'openvdb_11' has been removed in favor of the latest version'"; # Added 2025-05-03
   opera = throw "'opera' has been removed due to lack of maintenance in nixpkgs"; # Added 2025-05-19
@@ -1958,7 +1955,6 @@ mapAliases {
   pgroonga = throw "'pgroonga' has been removed. Use 'postgresqlPackages.pgroonga' instead."; # Added 2025-07-19
   pgtap = throw "'pgtap' has been removed. Use 'postgresqlPackages.pgtap' instead."; # Added 2025-07-19
   plv8 = throw "'plv8' has been removed. Use 'postgresqlPackages.plv8' instead."; # Added 2025-07-19
-  postcss-cli = throw "postcss-cli has been removed because it was broken"; # added 2025-03-24
   postgis = throw "'postgis' has been removed. Use 'postgresqlPackages.postgis' instead."; # Added 2025-07-19
   tegaki-zinnia-japanese = throw "'tegaki-zinnia-japanese' has been removed due to lack of maintenance"; # Added 2025-09-10
   tet = throw "'tet' has been removed for lack of maintenance"; # Added 2025-10-12
diff --git a/pkgs/top-level/by-name-overlay.nix b/pkgs/top-level/by-name-overlay.nix
index 9a011439596a..66ad4d40d928 100644
--- a/pkgs/top-level/by-name-overlay.nix
+++ b/pkgs/top-level/by-name-overlay.nix
@@ -19,8 +19,12 @@ let
     mergeAttrsList
     ;
 
-  # Package files for a single shard
-  # Type: String -> String -> AttrsOf Path
+  inherit (lib.customisation)
+    makeAlias
+    ;
+
+  # Package imports for a single shard
+  # Type: String -> String -> AttrsOf Any
   namesForShard =
     shard: type:
     if type != "directory" then
@@ -32,14 +36,14 @@ let
       # Additionally in either of those alternatives, we would have to duplicate the hardcoding of "README.md"
       { }
     else
-      mapAttrs (name: _: baseDirectory + "/${shard}/${name}/package.nix") (
+      mapAttrs (name: _: import (baseDirectory + "/${shard}/${name}/package.nix")) (
         readDir (baseDirectory + "/${shard}")
       );
 
-  # The attribute set mapping names to the package files defining them
+  # The attribute set mapping names to the package expressions defining them
   # This is defined up here in order to allow reuse of the value (it's kind of expensive to compute)
   # if the overlay has to be applied multiple times
-  packageFiles = mergeAttrsList (mapAttrsToList namesForShard (readDir baseDirectory));
+  packages = mergeAttrsList (mapAttrsToList namesForShard (readDir baseDirectory));
 in
 # TODO: Consider optimising this using `builtins.deepSeq packageFiles`,
 # which could free up the above thunks and reduce GC times.
@@ -53,6 +57,12 @@ self: super:
   # and whether it's defined by this file here or `all-packages.nix`.
   # TODO: This can be removed once `pkgs/by-name` can handle custom `callPackage` arguments without `all-packages.nix` (or any other way of achieving the same result).
   # Because at that point the code in ./stage.nix can be changed to not allow definitions in `all-packages.nix` to override ones from `pkgs/by-name` anymore and throw an error if that happens instead.
-  _internalCallByNamePackageFile = file: self.callPackage file { };
+  _internalCallByNamePackageFile = fn: self.callPackage fn { };
 }
-// mapAttrs (name: self._internalCallByNamePackageFile) packageFiles
+// mapAttrs (
+  name: value:
+  if value.type or null == "alias" then
+    makeAlias self name value
+  else
+    self._internalCallByNamePackageFile value
+) packages
