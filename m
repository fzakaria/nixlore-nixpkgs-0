From: "Yueh-Shun Li" <shamrocklee@posteo.net>
To: nixpkgs@nixlore.dev
Subject: [PATCH 04/20] buildEnv: construct with extendMkDerivation and stdenvNoCC.mkDerivation
Date: Tue, 12 Aug 2025 00:20:39 +0000
Message-ID: <432957.patch.726999375d0d@nixpkgs.nixlore.dev>
In-Reply-To: <432957@nixpkgs.nixlore.dev>
References: <432957@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/432957/commits/726999375d0d1fe2d2536a0997759d66f9499697
X-GitHub-Login: ShamrockLee
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/build-support/buildenv/default.nix | 195 +++++++++++++-----------
 1 file changed, 103 insertions(+), 92 deletions(-)

diff --git a/pkgs/build-support/buildenv/default.nix b/pkgs/build-support/buildenv/default.nix
index 0f95f118d4bf..3f02d95fa538 100644
--- a/pkgs/build-support/buildenv/default.nix
+++ b/pkgs/build-support/buildenv/default.nix
@@ -1,9 +1,9 @@
-# buildEnv creates a tree of symlinks to the specified paths.  This is
-# a fork of the hardcoded buildEnv in the Nix distribution.
+# buildEnv creates a tree of symlinks to the specified paths.
+# This is a fork of the hardcoded buildEnv in the Nix distribution.
 
 {
   buildPackages,
-  runCommand,
+  stdenvNoCC,
   lib,
   replaceVars,
   writeClosure,
@@ -15,84 +15,94 @@ let
   };
 in
 
+# Backward compatibility for deprecated custom overrider <env-pkg>.override
+# TODO(@ShamrockLee): Warn, throw and remove after tree-wide transition.
 lib.makeOverridable (
-  {
-    name ? lib.throwIf (
-      pname == null || version == null
-    ) "buildEnv: expect arguments 'pname' and 'version' or 'name'" "${pname}-${version}",
-    pname ? null,
-    version ? null,
-
-    # The manifest file (if any).  A symlink $out/manifest will be
-    # created to it.
-    manifest ? "",
-
-    # The paths to symlink.
-    paths,
-
-    # Whether to ignore collisions or abort.
-    ignoreCollisions ? false,
-
-    # Whether to ignore outputs that are a single file instead of a directory.
-    ignoreSingleFileOutputs ? false,
-
-    # Whether to include closures of all input paths.
-    includeClosures ? false,
-
-    # If there is a collision, check whether the contents and permissions match
-    # and only if not, throw a collision error.
-    checkCollisionContents ? true,
-
-    # The paths (relative to each element of `paths') that we want to
-    # symlink (e.g., ["/bin"]).  Any file not inside any of the
-    # directories in the list is not symlinked.
-    pathsToLink ? [ "/" ],
-
-    # The package outputs to include. By default, only the default
-    # output is included.
-    extraOutputsToInstall ? [ ],
-
-    # Root the result in directory "$out${extraPrefix}", e.g. "/share".
-    extraPrefix ? "",
-
-    # Shell commands to run after building the symlink tree.
-    postBuild ? "",
-
-    # Additional inputs
-    nativeBuildInputs ? [ ], # Handy e.g. if using makeWrapper in `postBuild`.
-    buildInputs ? [ ],
-
-    passthru ? { },
-    meta ? { },
-  }:
-  let
-    chosenOutputs = map (drv: {
-      paths =
-        # First add the usual output(s): respect if user has chosen explicitly,
-        # and otherwise use `meta.outputsToInstall`. The attribute is guaranteed
-        # to exist in mkDerivation-created cases. The other cases (e.g. runCommand)
-        # aren't expected to have multiple outputs.
-        (
-          if
-            (!drv ? outputSpecified || !drv.outputSpecified) && drv.meta.outputsToInstall or null != null
-          then
-            map (outName: drv.${outName}) drv.meta.outputsToInstall
-          else
-            [ drv ]
-        )
-        # Add any extra outputs specified by the caller of `buildEnv`.
-        ++ lib.filter (p: p != null) (map (outName: drv.${outName} or null) extraOutputsToInstall);
-      priority = drv.meta.priority or lib.meta.defaultPriority;
-    }) paths;
-
-    pathsForClosure = lib.pipe chosenOutputs [
-      (map (p: p.paths))
-      lib.flatten
-      (lib.remove null)
+  lib.extendMkDerivation {
+    constructDrv = stdenvNoCC.mkDerivation;
+    excludeDrvArgNames = [
+      # `meta.outputsToInstall` and `extraOutputsToInstall` does not necessarily include the first
+      # element of outputs, while the outPath of the latter will be the string-interpolated result.
+      # Exclude to prevent unexpected context.
+      "paths"
     ];
-  in
-  runCommand name
-    (
+
+    extendDrvArgs =
+      finalAttrs:
+      {
+        # The manifest file (if any).  A symlink $out/manifest will be
+        # created to it.
+        manifest ? "",
+
+        # The paths to symlink.
+        paths,
+
+        # Whether to ignore collisions or abort.
+        ignoreCollisions ? false,
+
+        # Whether to ignore outputs that are a single file instead of a directory.
+        ignoreSingleFileOutputs ? false,
+
+        # Whether to include closures of all input paths.
+        includeClosures ? false,
+
+        # If there is a collision, check whether the contents and permissions match
+        # and only if not, throw a collision error.
+        checkCollisionContents ? true,
+
+        # The paths (relative to each element of `paths') that we want to
+        # symlink (e.g., ["/bin"]).  Any file not inside any of the
+        # directories in the list is not symlinked.
+        pathsToLink ? [ "/" ],
+
+        # The package outputs to include. By default, only the default
+        # output is included.
+        extraOutputsToInstall ? [ ],
+
+        # Root the result in directory "$out${extraPrefix}", e.g. "/share".
+        extraPrefix ? "",
+
+        # Shell commands to run after building the symlink tree.
+        postBuild ? "",
+
+        # Additional inputs
+        nativeBuildInputs ? [ ], # Handy e.g. if using makeWrapper in `postBuild`.
+        buildInputs ? [ ],
+
+        passthru ? { },
+        meta ? { },
+
+        # Placeholder arguments
+        name ? null,
+        pname ? null,
+        version ? null,
+      }:
+      let
+        chosenOutputs = map (drv: {
+          paths =
+            # First add the usual output(s): respect if user has chosen explicitly,
+            # and otherwise use `meta.outputsToInstall`. The attribute is guaranteed
+            # to exist in mkDerivation-created cases. The other cases (e.g. runCommand)
+            # aren't expected to have multiple outputs.
+            (
+              if
+                (!drv ? outputSpecified || !drv.outputSpecified) && drv.meta.outputsToInstall or null != null
+              then
+                map (outName: drv.${outName}) drv.meta.outputsToInstall
+              else
+                [ drv ]
+            )
+            # Add any extra outputs specified by the caller of `buildEnv`.
+            ++ lib.filter (p: p != null) (map (outName: drv.${outName} or null) extraOutputsToInstall);
+          priority = drv.meta.priority or lib.meta.defaultPriority;
+        }) paths;
+
+        pathsForClosure = lib.pipe chosenOutputs [
+          (map (p: p.paths))
+          lib.flatten
+          (lib.remove null)
+        ];
+      in
       rec {
         inherit
           manifest
@@ -112,18 +122,19 @@ lib.makeOverridable (
         extraPathsFrom = lib.optionalString includeClosures (writeClosure pathsForClosure);
         preferLocalBuild = true;
         allowSubstitutes = false;
+        passAsFile = [
+          "buildCommand"
+        ]
         # XXX: The size is somewhat arbitrary
-        passAsFile = if builtins.stringLength pkgs >= 128 * 1024 then [ "pkgs" ] else [ ];
-      }
-      // lib.optionalAttrs (pname != null) {
-        inherit pname;
-      }
-      // lib.optionalAttrs (version != null) {
-        inherit version;
-      }
-    )
-    ''
-      ${buildPackages.perl}/bin/perl -w ${builder}
-      eval "$postBuild"
-    ''
+        ++ lib.optional (lib.stringLength pkgs >= 128 * 1024) "pkgs";
+
+        buildCommand = ''
+          ${buildPackages.perl}/bin/perl -w ${builder}
+          eval "$postBuild"
+        '';
+      };
+
+    # Function argument set pattern doesn't have an ellipsis
+    inheritFunctionArgs = false;
+  }
 )
