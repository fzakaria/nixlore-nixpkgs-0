From: "Aliaksandr" <grubian2@gmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 2/5] nixos/nixpkgs.config: forward definitions through the `config` argument
Date: Sun, 09 Aug 2026 22:04:20 +0000
Message-ID: <550916.patch.97bfd41854ab@nixpkgs.nixlore.dev>
In-Reply-To: <550916@nixpkgs.nixlore.dev>
References: <550916@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/550916/commits/97bfd41854abad6b7d76eb6f04c82e1169e2dbbc
X-GitHub-Login: qweered
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

`_configDefinitions` was a second, internal channel feeding the same
`lib.evalModules` call that `config` already feeds: a list of
`{ file, value }` that `pkgs/top-level/default.nix` immediately mapped
into modules, while `config` was wrapped into a module right next to it.
Keeping the two apart needed an invariant check in `checked` and, since
the package set variants override `config`, a special case in
`nixpkgsFun`.

Let `config` accept a list of modules instead, and have the NixOS module
translate `definitionsWithLocations` before handing them over. Merging
semantics, definition priorities and source locations are unchanged, and
`pkgs/top-level` no longer needs to know about the NixOS module system's
internal representation of definitions.

This removes the workaround added in the previous commit, along with the
`_configDefinitions` argument, the invariant check, and the explicit
`config = { }` that kept `impure.nix` from reading `NIXPKGS_CONFIG` --
real modules are now always passed.

Assisted-by: claude-code with claude-opus-5[1m]-high
---
 nixos/modules/misc/nixpkgs.nix | 20 +++++++++-------
 pkgs/test/config-nix-unit.nix  | 43 +++++++++++++++++++++++-----------
 pkgs/top-level/default.nix     | 39 ++++++++++--------------------
 3 files changed, 52 insertions(+), 50 deletions(-)

diff --git a/nixos/modules/misc/nixpkgs.nix b/nixos/modules/misc/nixpkgs.nix
index 7b0fed338073..685ec3cb4d64 100644
--- a/nixos/modules/misc/nixpkgs.nix
+++ b/nixos/modules/misc/nixpkgs.nix
@@ -34,7 +34,15 @@ let
     ++ lib.optional (opt.localSystem.highestPrio < (lib.mkOptionDefault { }).priority) opt.localSystem
     ++ lib.optional (opt.crossSystem.highestPrio < (lib.mkOptionDefault { }).priority) opt.crossSystem;
 
-  _configDefinitions = opt.config.definitionsWithLocations;
+  # Forward the `nixpkgs.config` definitions unevaluated, so that Nixpkgs
+  # performs the single authoritative evaluation of `pkgs/top-level/config.nix`
+  # and merging follows the usual module system semantics.
+  #
+  # Passing this always, even when empty, also keeps `impure.nix` from falling
+  # back to the `NIXPKGS_CONFIG` environment variable.
+  configModules = map (
+    def: lib.modules.setDefaultModuleLocation def.file def.value
+  ) opt.config.definitionsWithLocations;
 
   defaultPkgs =
     if opt.hostPlatform.isDefined then
@@ -53,20 +61,14 @@ let
       in
       import ../../.. (
         {
-          inherit _configDefinitions;
+          config = configModules;
           inherit (cfg) overlays;
-          # Explicitly set config to prevent impure.nix from filling it
-          # from the NIXPKGS_CONFIG environment variable.
-          config = { };
         }
         // systemArgs
       )
     else
       import ../../.. {
-        inherit _configDefinitions;
-        # Explicitly set config to prevent impure.nix from filling it
-        # from the NIXPKGS_CONFIG environment variable.
-        config = { };
+        config = configModules;
         inherit (cfg)
           overlays
           localSystem
diff --git a/pkgs/test/config-nix-unit.nix b/pkgs/test/config-nix-unit.nix
index 43d804684556..b956877a69ff 100644
--- a/pkgs/test/config-nix-unit.nix
+++ b/pkgs/test/config-nix-unit.nix
@@ -135,25 +135,40 @@ in
     expected = false;
   };
 
-  # Passing both config and _configDefinitions is not allowed
-  testConfigAndDefinitionsMutuallyExclusive = {
+  # `config` also accepts a list of modules, which is how the NixOS module
+  # forwards its definitions. Merging and properties work across them.
+  testStandaloneConfigModules = {
     expr =
-      (import nixpkgsPath {
-        config = {
-          allowUnfree = true;
+      let
+        pkgs' = import nixpkgsPath {
+          config = [
+            { allowUnfree = true; }
+            { allowBroken = true; }
+            { allowBroken = lib.mkForce false; }
+          ];
         };
-        _configDefinitions = [
-          {
-            file = "test";
-            value = {
-              allowBroken = true;
-            };
-          }
+      in
+      {
+        inherit (pkgs'.config) allowUnfree allowBroken;
+      };
+    expected = {
+      allowUnfree = true;
+      allowBroken = false;
+    };
+  };
+
+  # Module locations are preserved, so conflicts point at the defining file.
+  testConfigModuleLocations = {
+    expr =
+      (import nixpkgsPath {
+        config = map (lib.modules.setDefaultModuleLocation "some-file.nix") [
+          { fetchedSourceNameDefault = "versioned"; }
+          { fetchedSourceNameDefault = "full"; }
         ];
-      }).config.allowUnfree;
+      }).config.fetchedSourceNameDefault;
     expectedError = {
       type = "ThrownError";
-      msg = ".*_configDefinitions.*internal.*must not be combined.*";
+      msg = ".*some-file.nix.*";
     };
   };
 }
diff --git a/pkgs/top-level/default.nix b/pkgs/top-level/default.nix
index 82c75b8671e9..d8888da4bb7a 100644
--- a/pkgs/top-level/default.nix
+++ b/pkgs/top-level/default.nix
@@ -28,6 +28,11 @@
   crossSystem ? null,
 
   # Allow a configuration attribute set to be passed in as an argument.
+  #
+  # This may also be a function returning one, or a list of modules for
+  # `pkgs/top-level/config.nix`. The NixOS `nixpkgs` module uses the latter to
+  # forward the `nixpkgs.config` definitions unevaluated, so that the module
+  # system merges them here with their priorities and locations intact.
   config ? { },
 
   # Temporary hack to let Nixpkgs forbid internal use of `lib.fileset`
@@ -45,11 +50,6 @@
   # list it returns.
   stdenvStages ? import ../stdenv,
 
-  # Temporary parameter to unify nixpkgs/pkgs evaluation
-  # Internal, do not use this manually!
-  # Will be removed again within the next releases
-  _configDefinitions ? null,
-
   # Ignore unexpected args.
   ...
 }@args:
@@ -114,13 +114,11 @@ let
       (throwIfNot (lib.all lib.isFunction overlays) "All overlays passed to nixpkgs must be functions.")
       (throwIfNot (lib.isList crossOverlays) "The crossOverlays argument to nixpkgs must be a list.")
       (throwIfNot (lib.all lib.isFunction crossOverlays) "All crossOverlays passed to nixpkgs must be functions.")
-      (throwIf (
-        ((localSystem.isDarwin && localSystem.isx86) || (crossSystem.isDarwin && crossSystem.isx86))
-        && config.allowDeprecatedx86_64Darwin != "force"
-      ) x86_64DarwinDeprecationMessage)
       (
-        throwIfNot (_configDefinitions == null || config0 == { })
-          "The `_configDefinitions` argument is an internal interface and must not be combined with `config`."
+        throwIf (
+          ((localSystem.isDarwin && localSystem.isx86) || (crossSystem.isDarwin && crossSystem.isx86))
+          && config.allowDeprecatedx86_64Darwin != "force"
+        ) x86_64DarwinDeprecationMessage
       );
 
   localSystem = lib.systems.elaborate args.localSystem;
@@ -153,8 +151,8 @@ let
       ./config.nix
     ]
     ++ (
-      if _configDefinitions != null then
-        map (def: lib.modules.setDefaultModuleLocation def.file def.value) _configDefinitions
+      if lib.isList config0 then
+        config0
       else
         [
           {
@@ -203,20 +201,7 @@ let
   # via `evalModules` is not idempotent. In other words, if you add `config` to
   # `newArgs`, expect strange very hard to debug errors! (Yes, I'm speaking from
   # experience here.)
-  #
-  # `_configDefinitions` (only ever set by the NixOS `nixpkgs` module) and
-  # `config` are mutually exclusive, see `checked` above. A caller passing
-  # `config` supplies the complete configuration for the new package set —
-  # it is derived from the `config` variable above, which already contains
-  # everything `_configDefinitions` evaluated to — so the definitions must be
-  # dropped instead of being combined. Without this, package set variants
-  # overriding `config` (`pkgsRocm`, `pkgsCuda`, `pkgsChecked`, ...) would fail
-  # to evaluate inside a NixOS configuration.
-  nixpkgsFun =
-    newArgs:
-    import ./. (
-      (if newArgs ? config then removeAttrs args [ "_configDefinitions" ] else args) // newArgs
-    );
+  nixpkgsFun = newArgs: import ./. (args // newArgs);
 
   # Partially apply some arguments for building bootstrapping stage pkgs
   # sets. Only apply arguments which no stdenv would want to override.
