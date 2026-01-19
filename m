From: =?utf-8?q?Na=C3=AFm_Camille_Favier?= <n@monade.li>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] typst: add `fonts` to the wrapper
Date: Mon, 19 Jan 2026 20:40:32 +0000
Message-ID: <481751.patch.6a918ec2380b@nixpkgs.nixlore.dev>
In-Reply-To: <481751@nixpkgs.nixlore.dev>
References: <481751@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/481751/commits/6a918ec2380b46486960e8c5159e6e826ca3e14e
X-GitHub-Login: ncfavier
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Introduces `typst.wrapper` with the following arguments:

- `packages`. For backwards compatibility, `typst.withPackages f` is
  equivalent to `typst.wrapper { packages = f; }`.
- `fonts` allows specifying extra fonts via `TYPST_FONT_PATHS`.
- `extraWrapperArgs` for extra arguments to `makeWrapper`.
---
 doc/languages-frameworks/typst.section.md | 10 +++++
 pkgs/by-name/ty/typst/package.nix         |  3 +-
 pkgs/by-name/ty/typst/with-packages.nix   | 34 -----------------
 pkgs/by-name/ty/typst/wrapper.nix         | 45 +++++++++++++++++++++++
 4 files changed, 57 insertions(+), 35 deletions(-)
 delete mode 100644 pkgs/by-name/ty/typst/with-packages.nix
 create mode 100644 pkgs/by-name/ty/typst/wrapper.nix

diff --git a/doc/languages-frameworks/typst.section.md b/doc/languages-frameworks/typst.section.md
index 711b6ce193bd..bd696b43977c 100644
--- a/doc/languages-frameworks/typst.section.md
+++ b/doc/languages-frameworks/typst.section.md
@@ -15,6 +15,16 @@ typst.withPackages (
 )
 ```
 
+For more customisation options, you can invoke the wrapper directly:
+
+```nix
+typst.wrapper {
+  packages = p: [ ];
+  fonts = [ ];
+  extraWrapperArgs = [ ];
+}
+```
+
 ### Handling Outdated Package Hashes {#typst-handling-outdated-package-hashes}
 
 Since **Typst Universe** does not provide a way to fetch a package with a specific hash, the package hashes in `nixpkgs` can sometimes be outdated. To resolve this issue, you can manually override the package source using the following approach:
diff --git a/pkgs/by-name/ty/typst/package.nix b/pkgs/by-name/ty/typst/package.nix
index d39d2ec94d3c..a021056a1980 100644
--- a/pkgs/by-name/ty/typst/package.nix
+++ b/pkgs/by-name/ty/typst/package.nix
@@ -71,7 +71,8 @@ rustPlatform.buildRustPackage (finalAttrs: {
   passthru = {
     updateScript = nix-update-script { };
     packages = callPackage ./typst-packages.nix { };
-    withPackages = callPackage ./with-packages.nix { };
+    wrapper = callPackage ./wrapper.nix { };
+    withPackages = ps: finalAttrs.passthru.wrapper { packages = ps; };
   };
 
   meta = {
diff --git a/pkgs/by-name/ty/typst/with-packages.nix b/pkgs/by-name/ty/typst/with-packages.nix
deleted file mode 100644
index f2eac5743969..000000000000
--- a/pkgs/by-name/ty/typst/with-packages.nix
+++ /dev/null
@@ -1,34 +0,0 @@
-{
-  lib,
-  buildEnv,
-  typstPackages,
-  makeBinaryWrapper,
-  typst,
-}:
-
-lib.makeOverridable (
-  { ... }@typstPkgs:
-  f:
-  buildEnv {
-    inherit (typst) meta;
-    name = "${typst.name}-env";
-
-    paths = lib.foldl' (acc: p: acc ++ lib.singleton p ++ p.propagatedBuildInputs) [ ] (f typstPkgs);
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
-      makeWrapper "${lib.getExe typst}" "$out/bin/typst" --set TYPST_PACKAGE_CACHE_PATH $TYPST_LIB_DIR
-    '';
-  }
-) typstPackages
diff --git a/pkgs/by-name/ty/typst/wrapper.nix b/pkgs/by-name/ty/typst/wrapper.nix
new file mode 100644
index 000000000000..e7966787195c
--- /dev/null
+++ b/pkgs/by-name/ty/typst/wrapper.nix
@@ -0,0 +1,45 @@
+{
+  lib,
+  buildEnv,
+  typstPackages,
+  makeBinaryWrapper,
+  typst,
+}:
+
+lib.makeOverridable (
+  { ... }@typstPkgs:
+  {
+    packages ? (ps: [ ]),
+    fonts ? [ ],
+    extraWrapperArgs ? [ ],
+  }:
+  buildEnv {
+    inherit (typst) meta;
+    name = "${typst.name}-env";
+
+    paths = lib.foldl' (acc: p: acc ++ lib.singleton p ++ p.propagatedBuildInputs) [ ] (
+      packages typstPkgs
+    );
+
+    pathsToLink = [ "/lib/typst-packages" ];
+
+    nativeBuildInputs = [ makeBinaryWrapper ];
+
+    postBuild = ''
+      export TYPST_LIB_DIR="$out/lib/typst/packages"
+      mkdir -p $TYPST_LIB_DIR
+
+      mv $out/lib/typst-packages $TYPST_LIB_DIR/preview
+
+      cp -r ${typst}/share $out/share
+      mkdir -p $out/bin
+
+      TYPST_FONT_PATHS=${lib.escapeShellArg (lib.concatStringsSep ":" fonts)}
+
+      makeWrapper "${lib.getExe typst}" "$out/bin/typst" \
+        --set TYPST_PACKAGE_CACHE_PATH $TYPST_LIB_DIR \
+        ''${TYPST_FONT_PATHS:+--set TYPST_FONT_PATHS "$TYPST_FONT_PATHS"} \
+        ${lib.escapeShellArgs extraWrapperArgs}
+    '';
+  }
+) typstPackages
