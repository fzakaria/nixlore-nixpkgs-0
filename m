From: "Aliaksandr" <grubian2@gmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 7/7] top-level/stage: reduce bootstrap evaluation overhead
Date: Sun, 19 Jul 2026 00:16:38 +0000
Message-ID: <543362.patch.71001a49ef56@nixpkgs.nixlore.dev>
In-Reply-To: <543362@nixpkgs.nixlore.dev>
References: <543362@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/543362/commits/71001a49ef560c58f6fd59458b77311ad1a3f797
X-GitHub-Login: qweered
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Only expose aliases and variants in stages that accept user-facing overrides, and omit configuration layers when they would be empty. Use the bootstrap layer directly as the fixed-point base instead of extending an empty set.

Assisted-by: codex with gpt-5.6-sol-high
---
 pkgs/test/top-level/default.nix | 15 +++++++
 pkgs/top-level/stage.nix        | 72 ++++++++++++++++-----------------
 2 files changed, 50 insertions(+), 37 deletions(-)

diff --git a/pkgs/test/top-level/default.nix b/pkgs/test/top-level/default.nix
index 1fa66c0c5558..30025f098532 100644
--- a/pkgs/test/top-level/default.nix
+++ b/pkgs/test/top-level/default.nix
@@ -85,6 +85,21 @@ lib.recurseIntoAttrs {
     assert appended.makeWrapper ? __spliced;
     pkgs.emptyFile;
 
+  bootstrapStagesExcludeCompatibilityLayers =
+    let
+      evaluated = nixpkgsFun {
+        localSystem = {
+          system = "x86_64-linux";
+        };
+      };
+      bootPackages = evaluated.stdenv.__bootPackages;
+    in
+    assert evaluated ? llvmPackages_latest;
+    assert evaluated ? pkgsChecked;
+    assert !(bootPackages ? llvmPackages_latest);
+    assert !(bootPackages ? pkgsChecked);
+    pkgs.emptyFile;
+
   replaceStdenv =
     let
       replacedPkgs = nixpkgsFun {
diff --git a/pkgs/top-level/stage.nix b/pkgs/top-level/stage.nix
index 874abc247029..48f433b7adb5 100644
--- a/pkgs/top-level/stage.nix
+++ b/pkgs/top-level/stage.nix
@@ -109,7 +109,7 @@ let
     };
 
   stdenvBootstrapAndPlatforms =
-    self: _:
+    self:
     let
       withFallback =
         thisPkgs:
@@ -163,20 +163,18 @@ let
       "The following attributes were defined both in `pkgs/top-level/all-packages.nix` and elsewhere, most likely in `pkgs/by-name/`: ${lib.concatStringsSep ", " (lib.attrNames conflictingAttrs)}";
     packages;
 
-  aliases = self: super: lib.optionalAttrs config.allowAliases (import ./aliases.nix lib self super);
+  aliases = self: super: import ./aliases.nix lib self super;
 
   variants =
     self: super:
-    lib.optionalAttrs config.allowVariants (
-      import ./variants.nix {
-        inherit
-          lib
-          nixpkgsFun
-          stdenv
-          overlays
-          ;
-      } self super
-    );
+    import ./variants.nix {
+      inherit
+        lib
+        nixpkgsFun
+        stdenv
+        overlays
+        ;
+    } self super;
 
   # stdenvOverrides is used to avoid having multiple of versions
   # of certain dependencies that were used in bootstrapping the
@@ -190,8 +188,7 @@ let
   # (un-overridden) set of packages, allowing packageOverrides
   # attributes to refer to the original attributes (e.g. "foo =
   # ... pkgs.foo ...").
-  configOverrides =
-    _: super: lib.optionalAttrs allowCustomOverrides ((config.packageOverrides or (_: { })) super);
+  configOverrides = _: super: config.packageOverrides super;
 
   # Convenience attributes for instantiating package sets. Each of
   # these will instantiate a new version of allPackages. Currently the
@@ -317,43 +314,44 @@ let
   # See also ./default.nix, which removes these attributes entirely from the end result
   internallyDisallowedAttrPathsOverlay =
     _: prev:
-    # Generally only set by CI, don't want to cause a performance hit for users
-    if config.attrPathsDisallowedForInternalUse == [ ] then
-      { }
-    else
-      lib.updateManyAttrsByPath (map (
-        { attrPath, reason }:
-        {
-          path = attrPath;
-          update =
-            _:
-            abort "${lib.concatStringsSep "." attrPath} is disallowed from being used within Nixpkgs${
-              lib.optionalString (reason != null) ", because ${reason}"
-            }";
-        }
-      ) config.attrPathsDisallowedForInternalUse) prev;
+    lib.updateManyAttrsByPath (map (
+      { attrPath, reason }:
+      {
+        path = attrPath;
+        update =
+          _:
+          abort "${lib.concatStringsSep "." attrPath} is disallowed from being used within Nixpkgs${
+            lib.optionalString (reason != null) ", because ${reason}"
+          }";
+      }
+    ) config.attrPathsDisallowedForInternalUse) prev;
+
+  # Layers the user can opt out of, only applied to the stage that accepts
+  # user-facing overrides.
+  customOverrides =
+    lib.optional config.allowAliases aliases
+    ++ lib.optional config.allowVariants variants
+    ++ lib.optional (config ? packageOverrides) configOverrides;
 
   # The complete chain of package set layers, applied from top to bottom.
   # stdenvOverrides must be last as it brings packages forward from the
   # previous bootstrapping phases which have already been overlaid.
-  toFix = lib.foldl' (lib.flip lib.extends) (_: { }) (
+  toFix = lib.foldl' (lib.flip lib.extends) stdenvBootstrapAndPlatforms (
     [
-      stdenvBootstrapAndPlatforms
       stdenvAdapters
       trivialBuilders
       splice
       autoCalledPackages
       allPackages
       otherPackageSets
-      aliases
-      variants
-      configOverrides
+    ]
+    ++ lib.optionals allowCustomOverrides customOverrides
+    # Generally only set by CI; avoid an empty overlay for normal evaluations.
+    ++ lib.optionals (config.attrPathsDisallowedForInternalUse != [ ]) [
       internallyDisallowedAttrPathsOverlay
     ]
     ++ overlays
-    ++ [
-      stdenvOverrides
-    ]
+    ++ [ stdenvOverrides ]
   );
 
 in
