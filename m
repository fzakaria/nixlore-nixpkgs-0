From: "Aliaksandr" <grubian2@gmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 6/7] top-level/stage: clean up stage definitions
Date: Sun, 19 Jul 2026 00:16:37 +0000
Message-ID: <543362.patch.26b99e068347@nixpkgs.nixlore.dev>
In-Reply-To: <543362@nixpkgs.nixlore.dev>
References: <543362@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/543362/commits/26b99e0683476aae23e216a0a2b701f0ced5c6aa
X-GitHub-Login: qweered
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Assisted-by: codex with gpt-5.6-sol-high
---
 pkgs/top-level/stage.nix | 65 ++++++++++++++++++++--------------------
 1 file changed, 33 insertions(+), 32 deletions(-)

diff --git a/pkgs/top-level/stage.nix b/pkgs/top-level/stage.nix
index a00d950f8f9e..874abc247029 100644
--- a/pkgs/top-level/stage.nix
+++ b/pkgs/top-level/stage.nix
@@ -5,9 +5,9 @@
   all the packages in the Nix Packages collection for some particular platform
   for some particular stage.
 
-  Default arguments are only provided for bootstrapping
-  arguments. Normal users should not import this directly but instead
-  import `pkgs/default.nix` or `default.nix`.
+  Default arguments are only provided for bootstrapping arguments. Normal
+  users should not import this directly, but instead import `pkgs/default.nix`
+  or `default.nix`.
 */
 
 let
@@ -72,8 +72,10 @@ in
   # outside of the store.  Thus, GCC, GFortran, & co. must always look for files
   # in standard system directories (/usr/include, etc.)
   noSysDirs ?
-    stdenv.buildPlatform.system != "x86_64-solaris"
-    && stdenv.buildPlatform.system != "x86_64-kfreebsd-gnu",
+    !lib.elem stdenv.buildPlatform.system [
+      "x86_64-solaris"
+      "x86_64-kfreebsd-gnu"
+    ],
 
   # The configuration attribute set
   config,
@@ -85,20 +87,20 @@ in
 
 let
   stdenvAdapters =
-    self: super:
+    self: _:
     let
-      res = import ../stdenv/adapters.nix {
+      adapters = import ../stdenv/adapters.nix {
         inherit lib config;
         pkgs = self;
       };
     in
-    res
+    adapters
     // {
-      stdenvAdapters = res;
+      stdenvAdapters = adapters;
     };
 
   trivialBuilders =
-    self: super:
+    self: _:
     import ../build-support/trivial-builders {
       inherit lib;
       inherit (self) config;
@@ -106,15 +108,15 @@ let
       inherit (self.pkgsBuildHost) jq shellcheck-minimal lndir;
     };
 
-  stdenvBootstappingAndPlatforms =
-    self: super:
+  stdenvBootstrapAndPlatforms =
+    self: _:
     let
       withFallback =
         thisPkgs:
         (if adjacentPackages == null then self else thisPkgs) // { recurseForDerivations = false; };
     in
     {
-      # Here are package sets of from related stages. They are all in the form
+      # Here are package sets from related stages. They are all in the form
       # `pkgs{theirHost}{theirTarget}`. For example, `pkgsBuildHost` means their
       # host platform is our build platform, and their target platform is our host
       # platform. We only care about their host/target platforms, not their build
@@ -131,7 +133,7 @@ let
       pkgsTargetTarget = withFallback adjacentPackages.pkgsTargetTarget;
 
       # Older names for package sets. Use these when only the host platform of the
-      # package set matter (i.e. use `buildPackages` where any of `pkgsBuild*`
+      # package set matters (i.e. use `buildPackages` where any of `pkgsBuild*`
       # would do, and `targetPackages` when any of `pkgsTarget*` would do (if we
       # had more than just `pkgsTargetTarget`).)
       buildPackages = self.pkgsBuildHost;
@@ -141,25 +143,25 @@ let
       inherit stdenv stdenvNoCC;
     };
 
-  splice = self: super: import ./splice.nix lib self (adjacentPackages != null);
+  splice = self: _: import ./splice.nix lib self (adjacentPackages != null);
 
   allPackages =
     self: super:
     let
-      res = import ./all-packages.nix {
+      packages = import ./all-packages.nix {
         inherit
           lib
           noSysDirs
           config
           overlays
           ;
-      } res self super;
+      } packages self super;
 
-      conflictingAttrs = lib.intersectAttrs res super;
+      conflictingAttrs = lib.intersectAttrs packages super;
     in
     assert lib.assertMsg (conflictingAttrs == { })
       "The following attributes were defined both in `pkgs/top-level/all-packages.nix` and elsewhere, most likely in `pkgs/by-name/`: ${lib.concatStringsSep ", " (lib.attrNames conflictingAttrs)}";
-    res;
+    packages;
 
   aliases = self: super: lib.optionalAttrs config.allowAliases (import ./aliases.nix lib self super);
 
@@ -189,10 +191,9 @@ let
   # attributes to refer to the original attributes (e.g. "foo =
   # ... pkgs.foo ...").
   configOverrides =
-    self: super:
-    lib.optionalAttrs allowCustomOverrides ((config.packageOverrides or (super: { })) super);
+    _: super: lib.optionalAttrs allowCustomOverrides ((config.packageOverrides or (_: { })) super);
 
-  # Convenience attributes for instantitating package sets. Each of
+  # Convenience attributes for instantiating package sets. Each of
   # these will instantiate a new version of allPackages. Currently the
   # following package sets are provided:
   #
@@ -200,13 +201,13 @@ let
   # - pkgsMusl
   # - pkgsi686Linux
   # NOTE: add new non-critical package sets to "pkgs/top-level/variants.nix"
-  otherPackageSets = self: super: {
+  otherPackageSets = self: _: {
     # This maps each entry in lib.systems.examples to its own package
     # set. Each of these will contain all packages cross compiled for
     # that target system. For instance, pkgsCross.raspberryPi.hello,
     # will refer to the "hello" package built for the ARM6-based
     # Raspberry Pi.
-    pkgsCross = lib.mapAttrs (n: crossSystem: nixpkgsFun { inherit crossSystem; }) lib.systems.examples;
+    pkgsCross = lib.mapAttrs (_: crossSystem: nixpkgsFun { inherit crossSystem; }) lib.systems.examples;
 
     # All packages built for i686 Linux.
     # Used by wine, firefox with debugging version of Flash, ...
@@ -217,7 +218,7 @@ let
       if !config.allowAliases || isSupported then
         nixpkgsFun {
           overlays = [
-            (self': super': {
+            (_: super': {
               pkgsi686Linux = super';
               # Overrides pkgsi686Linux.stdenv.mkDerivation to produce only broken derivations,
               # when used on a non x86_64-linux platform in CI.
@@ -258,7 +259,7 @@ let
         self
       else
         nixpkgsFun {
-          localSystem = lib.systems.elaborate "${stdenv.hostPlatform.parsed.cpu.name}-linux";
+          localSystem.system = "${stdenv.hostPlatform.parsed.cpu.name}-linux";
         };
 
     # Extend the package set with zero or more overlays. This preserves
@@ -285,7 +286,7 @@ let
     pkgsStatic = nixpkgsFun {
       overlays = [
         (
-          self': super':
+          _: super':
           {
             pkgsStatic = super';
           }
@@ -315,7 +316,7 @@ let
   # Not throws because those would be ignored by nix-env, which is what CI uses to evaluate everything
   # See also ./default.nix, which removes these attributes entirely from the end result
   internallyDisallowedAttrPathsOverlay =
-    final: prev:
+    _: prev:
     # Generally only set by CI, don't want to cause a performance hit for users
     if config.attrPathsDisallowedForInternalUse == [ ] then
       { }
@@ -332,12 +333,12 @@ let
         }
       ) config.attrPathsDisallowedForInternalUse) prev;
 
-  # The complete chain of package set builders, applied from top to bottom.
-  # stdenvOverlays must be last as it brings package forward from the
+  # The complete chain of package set layers, applied from top to bottom.
+  # stdenvOverrides must be last as it brings packages forward from the
   # previous bootstrapping phases which have already been overlaid.
-  toFix = lib.foldl' (lib.flip lib.extends) (self: { }) (
+  toFix = lib.foldl' (lib.flip lib.extends) (_: { }) (
     [
-      stdenvBootstappingAndPlatforms
+      stdenvBootstrapAndPlatforms
       stdenvAdapters
       trivialBuilders
       splice
