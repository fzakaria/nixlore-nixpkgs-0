From: "Arnaud TANGUY" <arn.tanguy@gmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 14/27] wip: fix propagatedBuildInputs for magnum.withPlugins
Date: Wed, 04 Nov 2026 13:26:59 +0000
Message-ID: <583190.patch.67e974e8e5cc@nixpkgs.nixlore.dev>
In-Reply-To: <583190@nixpkgs.nixlore.dev>
References: <583190@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/583190/commits/67e974e8e5cc3ef5962e1b4d7f576ce0ad2ed83e
X-GitHub-Login: arntanguy
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/by-name/ma/magnum-examples/package.nix   | 66 ++++++++++---------
 .../by-name/ma/magnum-integration/package.nix | 10 +--
 pkgs/by-name/ma/magnum-plugins/package.nix    |  1 +
 pkgs/by-name/ma/magnum/package.nix            | 59 +++++++++++++++--
 4 files changed, 95 insertions(+), 41 deletions(-)

diff --git a/pkgs/by-name/ma/magnum-examples/package.nix b/pkgs/by-name/ma/magnum-examples/package.nix
index a1e53446d22f..0c536e83ae5c 100644
--- a/pkgs/by-name/ma/magnum-examples/package.nix
+++ b/pkgs/by-name/ma/magnum-examples/package.nix
@@ -55,27 +55,33 @@
 }:
 
 let
+  magnumPlugins = magnum-plugins.override (
+    lib.optionalAttrs withAnimatedGifExample { withStbImageImporter = true; }
+    # FIXME: Text::FreeTypeFont::fillGlyphCache(): cannot fit 96 glyphs with a total area of 330719 pixels into a cache of size Vector(1024, 512, 1) and Vector(1024, 174, 1) filled so far
+    // lib.optionalAttrs withArealightsExample { withDdsImporter = true; }
+    // lib.optionalAttrs withAudioExample { withStbVorbisAudioImporter = true; }
+    # XXX: must be run with
+    # $ ./result/bin/magnum-cubemap ./result/share/magnum/examples/cubemap/
+    // lib.optionalAttrs withCubemapExample { withJpegImporter = true; }
+    # XXX: withDartIntegration in magnum-integration already needs this plugin, this should be transitive?
+    // lib.optionalAttrs withDartExample { withAssimpImporter = true; }
+    // lib.optionalAttrs withTexturedquadExample { withStbImageImporter = true; }
+  );
+
+  magnumIntegration = magnum-integration.override (
+    lib.optionalAttrs withBulletExample { withBulletIntegration = true; }
+    // lib.optionalAttrs withDartExample { withDartIntegration = true; }
+    // lib.optionalAttrs (
+      withImguiExample || withFluidsimulation2dExample || withFluidsimulation3dExample
+    ) { withImguiIntegration = true; }
+  );
+
+  magnumExtras = magnum-extras.override (lib.optionalAttrs withArealightsExample { withUi = true; });
+
   magnumWithPlugins = magnum.withPlugins [
-    (magnum-plugins.override (
-      lib.optionalAttrs withAnimatedGifExample { withStbImageImporter = true; }
-      # FIXME: Text::FreeTypeFont::fillGlyphCache(): cannot fit 96 glyphs with a total area of 330719 pixels into a cache of size Vector(1024, 512, 1) and Vector(1024, 174, 1) filled so far
-      // lib.optionalAttrs withArealightsExample { withDdsImporter = true; }
-      // lib.optionalAttrs withAudioExample { withStbVorbisAudioImporter = true; }
-      # XXX: must be run with
-      # ./result/bin/magnum-cubemap ./result/share/magnum/examples/cubemap/
-      // lib.optionalAttrs withCubemapExample { withJpegImporter = true; }
-      # XXX: withDartIntegration already needs this plugin, this should be transitive?
-      // lib.optionalAttrs withDartExample { withAssimpImporter = true; }
-      // lib.optionalAttrs withTexturedquadExample { withStbImageImporter = true; }
-    ))
-    (magnum-integration.override (
-      lib.optionalAttrs withBulletExample { withBulletIntegration = true; }
-      // lib.optionalAttrs withDartExample { withDartIntegration = true; }
-      // lib.optionalAttrs (
-        withImguiExample || withFluidsimulation2dExample || withFluidsimulation3dExample
-      ) { withImguiIntegration = true; }
-    ))
-    (magnum-extras.override (lib.optionalAttrs withArealightsExample { withUi = true; }))
+    magnumPlugins
+    magnumIntegration
+    magnumExtras
   ];
 in
 
@@ -106,16 +112,16 @@ stdenv.mkDerivation {
     cmake
     corrade # Makes corrade-rc accessible during build
   ];
-  propagatedBuildInputs = [
-    magnumWithPlugins
-  ]
-  ++ lib.optional withBox2dExample box2d
-  ++ lib.optional withBulletExample bullet # FIXME: this should be a propagatedBuildInputs since withBulletIntegration depends on it
-  ++ lib.optional withDartExample dartsim # FIXME: this should be a propagatedBuildInputs since withBulletIntegration depends on it
-  # same issue with these dependencies
-  ++ lib.optional (
-    withImguiExample || withFluidsimulation2dExample || withFluidsimulation3dExample
-  ) imgui;
+  propagatedBuildInputs =
+    let
+      prop = (
+        [
+          magnumWithPlugins
+        ]
+        ++ lib.optional withBox2dExample box2d
+      );
+    in
+    builtins.trace "magnum-examples: propagatedBuildInputs: ${toString prop}" prop;
 
   cmakeFlags = [
     (lib.cmakeBool "MAGNUM_BUILD_TESTS" true)
diff --git a/pkgs/by-name/ma/magnum-integration/package.nix b/pkgs/by-name/ma/magnum-integration/package.nix
index fb20ef4f9b13..d927f31416a2 100644
--- a/pkgs/by-name/ma/magnum-integration/package.nix
+++ b/pkgs/by-name/ma/magnum-integration/package.nix
@@ -6,11 +6,11 @@
   magnum,
   magnum-plugins,
   corrade,
-  bullet ? null,
-  dartsim ? null,
-  eigen ? null,
-  glm ? null,
-  imgui ? null,
+  bullet,
+  dartsim,
+  eigen,
+  glm,
+  imgui,
   yoga ? null,
   # builds and tests
   withImguiIntegration ? true,
diff --git a/pkgs/by-name/ma/magnum-plugins/package.nix b/pkgs/by-name/ma/magnum-plugins/package.nix
index 690e17ee8b95..7b96acc3eade 100644
--- a/pkgs/by-name/ma/magnum-plugins/package.nix
+++ b/pkgs/by-name/ma/magnum-plugins/package.nix
@@ -111,6 +111,7 @@ stdenv.mkDerivation (_finalAttrs: {
     corrade
   ];
   propagatedBuildInputs = [
+    corrade
     magnum
   ]
   ++ lib.optionals withAssimpImporter [
diff --git a/pkgs/by-name/ma/magnum/package.nix b/pkgs/by-name/ma/magnum/package.nix
index d21e7e9566d5..ff824c08c07d 100644
--- a/pkgs/by-name/ma/magnum/package.nix
+++ b/pkgs/by-name/ma/magnum/package.nix
@@ -12,6 +12,10 @@
   vulkan-loader,
   SDL2,
 
+  # The default options are chosen such that all plugins and extensions in magnum-examples
+  # build against the default magnum derivation. These are not incredibly heavy dependencies,
+  # so it should be light enough
+  #
   # keep-sorted start case=no numeric=no block=yes
   buildDeprecated ? false,
   withAnyImageImporter ? true,
@@ -111,14 +115,57 @@ stdenv.mkDerivation (finalAttrs: {
         ;
     };
 
+    ## The naive version of withPlugin with symlinkJoin does not propagate propagatedBuildInputs from 'extensions' derivations
+    ## (magnum-plugins, magnum-integration, magnum-extras)
+    #
+    # withPlugins =
+    #   extensions:
+    #   symlinkJoin {
+    #     name = "${finalAttrs.pname}-with-plugins-${finalAttrs.version}";
+    #     paths = [
+    #       finalAttrs.finalPackage
+    #     ]
+    #     ++ extensions;
+    #   };
+    #
+    # So instead try to wrap magnum with plugins into a real derivation
+    # and manually collect all propagatedBuildInputs
+    # It seems to work, but is it a good method?
     withPlugins =
       extensions:
-      symlinkJoin {
-        name = "${finalAttrs.pname}-with-plugins-${finalAttrs.version}";
-        paths = [
-          finalAttrs.finalPackage
-        ]
-        ++ extensions;
+      let
+        basePkg = finalAttrs.finalPackage;
+        # Collect all unique propagated inputs from base package and plugins
+        allPropagated = lib.unique (
+          [ basePkg ]
+          ++ extensions
+          ++ (basePkg.propagatedBuildInputs or [ ])
+          ++ lib.concatLists (map (p: p.propagatedBuildInputs or [ ]) extensions)
+        );
+
+        # Join the files together using symlinkJoin
+        joined = symlinkJoin {
+          name = "${finalAttrs.pname}-with-plugins-${finalAttrs.version}";
+          paths = [ basePkg ] ++ extensions;
+        };
+      in
+      # Wrap it in a lightweight stdenv.mkDerivation to guarantee propagatedBuildInputs are honored downstream
+      stdenv.mkDerivation rec {
+        name = "${joined.name}-wrapped";
+        src = null;
+        dontUnpack = true;
+        dontBuild = true;
+        propagatedBuildInputs = builtins.trace "${name} has propagatedBuildInputs: ${toString allPropagated}" allPropagated;
+        installPhase = ''
+          mkdir -p $out
+          # Link everything from the joined store path into this derivation output
+          cp -rs ${joined}/* $out/
+          # Remove the symlinked/read-only nix-support brought over by cp -rs
+          chmod -R +w $out/nix-support || true
+          rm -rf $out/nix-support
+          # Create a fresh, fully writable directory for Nix's fixup hook
+          mkdir -p $out/nix-support
+        '';
       };
   };
 
