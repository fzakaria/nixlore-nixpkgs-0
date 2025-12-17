From: "Ross Smyth" <18294397+RossSmyth@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 2/5] typst: Simplify typst environment building
Date: Wed, 17 Dec 2025 20:35:14 +0000
Message-ID: <471798.patch.2c089ec466ad@nixpkgs.nixlore.dev>
In-Reply-To: <471798@nixpkgs.nixlore.dev>
References: <471798@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/471798/commits/2c089ec466adaea69753207609dd7cab80c06fe6
X-GitHub-Login: RossSmyth
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/by-name/ty/typst/package.nix | 11 +++-
 pkgs/by-name/ty/typst/wrapper.nix | 91 ++++++++++++++++++-------------
 2 files changed, 62 insertions(+), 40 deletions(-)

diff --git a/pkgs/by-name/ty/typst/package.nix b/pkgs/by-name/ty/typst/package.nix
index a021056a1980..7bd3f87194e2 100644
--- a/pkgs/by-name/ty/typst/package.nix
+++ b/pkgs/by-name/ty/typst/package.nix
@@ -71,8 +71,15 @@ rustPlatform.buildRustPackage (finalAttrs: {
   passthru = {
     updateScript = nix-update-script { };
     packages = callPackage ./typst-packages.nix { };
-    wrapper = callPackage ./wrapper.nix { };
-    withPackages = ps: finalAttrs.passthru.wrapper { packages = ps; };
+    wrapper = callPackage ./wrapper.nix {
+      typstPackages = finalAttrs.passthru.packages;
+      typst = finalAttrs.finalPackage;
+    };
+    withPackages =
+      f:
+      finalAttrs.passthru.wrapper {
+        packages = f;
+      };
   };
 
   meta = {
diff --git a/pkgs/by-name/ty/typst/wrapper.nix b/pkgs/by-name/ty/typst/wrapper.nix
index e7966787195c..444c5d8457b4 100644
--- a/pkgs/by-name/ty/typst/wrapper.nix
+++ b/pkgs/by-name/ty/typst/wrapper.nix
@@ -5,41 +5,56 @@
   makeBinaryWrapper,
   typst,
 }:
-
-lib.makeOverridable (
-  { ... }@typstPkgs:
-  {
-    packages ? (ps: [ ]),
-    fonts ? [ ],
-    extraWrapperArgs ? [ ],
-  }:
-  buildEnv {
-    inherit (typst) meta;
-    name = "${typst.name}-env";
-
-    paths = lib.foldl' (acc: p: acc ++ lib.singleton p ++ p.propagatedBuildInputs) [ ] (
-      packages typstPkgs
-    );
-
-    pathsToLink = [ "/lib/typst-packages" ];
-
-    nativeBuildInputs = [ makeBinaryWrapper ];
-
-    postBuild = ''
-      export TYPST_LIB_DIR="$out/lib/typst/packages"
-      mkdir -p $TYPST_LIB_DIR
-
-      mv $out/lib/typst-packages $TYPST_LIB_DIR/preview
-
-      cp -r ${typst}/share $out/share
-      mkdir -p $out/bin
-
-      TYPST_FONT_PATHS=${lib.escapeShellArg (lib.concatStringsSep ":" fonts)}
-
-      makeWrapper "${lib.getExe typst}" "$out/bin/typst" \
-        --set TYPST_PACKAGE_CACHE_PATH $TYPST_LIB_DIR \
-        ''${TYPST_FONT_PATHS:+--set TYPST_FONT_PATHS "$TYPST_FONT_PATHS"} \
-        ${lib.escapeShellArgs extraWrapperArgs}
-    '';
-  }
-) typstPackages
+lib.extendMkDerivation {
+  constructDrv = buildEnv;
+  excludeDrvArgNames = [
+    "packages"
+    "fonts"
+    "extraWrapperArgs"
+  ];
+
+  extendDrvArgs =
+    finalAttrs:
+    {
+      packages ? (ps: [ ]),
+      fonts ? [ ],
+      extraWrapperArgs ? [ ],
+    }:
+    let
+      # Apply the selector
+      selectedPkgs = packages typstPackages;
+    in
+    {
+      inherit (typst) version;
+      pname = typst.pname + "-env";
+
+      paths = [ typst ] ++ lib.concatMap (p: [ p ] ++ p.propagatedBuildInputs) selectedPkgs;
+
+      pathsToLink = [
+        "/lib/typst-packages"
+      ];
+
+      derivationArgs = {
+        nativeBuildInputs = [ makeBinaryWrapper ];
+        typstFonts = fonts;
+        typstWrapperArgs = extraWrapperArgs;
+      };
+
+      postBuild = ''
+        export TYPST_LIB_DIR="$out/lib/typst/packages"
+        mkdir -p $TYPST_LIB_DIR
+
+        mv $out/lib/typst-packages $TYPST_LIB_DIR/preview
+
+        cp -r ${typst}/share $out/share
+        mkdir -p $out/bin
+
+        makeWrapper "${lib.getExe typst}" "$out/bin/typst" \
+          --set TYPST_PACKAGE_CACHE_PATH "$TYPST_LIB_DIR" \
+          --set-default TYPST_FONT_PATHS "$(IFS=":"; echo "''${typstWrapperArgs[*]}")" \
+          --add-flags "''${typstWrapperArgs[*]}"
+      '';
+
+      meta = builtins.removeAttrs typst.meta [ "position" ];
+    };
+}
