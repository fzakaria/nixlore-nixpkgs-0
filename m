From: "Kamil Monicz" <kamil@monicz.dev>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] python314: build with jit support
Date: Sat, 27 Sep 2025 19:32:47 +0000
Message-ID: <446749.patch.d038f42a76c2@nixpkgs.nixlore.dev>
In-Reply-To: <446749@nixpkgs.nixlore.dev>
References: <446749@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/446749/commits/d038f42a76c25a70aa12d368005d8c48ac123d3a
X-GitHub-Login: Zaczero
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 .../interpreters/python/cpython/default.nix   | 58 ++++++++++++++++++-
 1 file changed, 55 insertions(+), 3 deletions(-)

diff --git a/pkgs/development/interpreters/python/cpython/default.nix b/pkgs/development/interpreters/python/cpython/default.nix
index 51f9a544146c..0601c756a621 100644
--- a/pkgs/development/interpreters/python/cpython/default.nix
+++ b/pkgs/development/interpreters/python/cpython/default.nix
@@ -75,6 +75,10 @@
   enableGIL ? true,
   enableDebug ? false,
 
+  # Experimental JIT toggle. Defaults: before 3.14 -> "no"; from 3.14(gil) -> "yes-off"
+  # https://docs.python.org/3/using/configure.html#cmdoption-enable-experimental-jit
+  enableExperimentalJit ? null,
+
   # pgo (not reproducible) + -fno-semantic-interposition
   # https://docs.python.org/3/using/configure.html#cmdoption-enable-optimizations
   enableOptimizations ? false,
@@ -129,6 +133,7 @@ let
     concatMapStringsSep
     concatStringsSep
     enableFeature
+    fix
     getDev
     getLib
     optionals
@@ -145,11 +150,41 @@ let
       # crypt module was removed in 3.13
       passthru.pythonOlder "3.13";
 
-  buildPackages = pkgsBuildHost;
   inherit (passthru) pythonOnBuildForHost;
 
   tzdataSupport = !withMinimalDeps && tzdata != null && passthru.pythonAtLeast "3.9";
 
+  enableExperimentalJitEffective =
+    if enableExperimentalJit != null then
+      enableExperimentalJit
+    else if passthru.pythonAtLeast "3.14" && !withMinimalDeps && enableGIL then
+      "yes-off"
+    else
+      "no";
+
+  pythonNoJitOverlay =
+    final: prev:
+    let
+      pythonNoJit = fix (
+        python:
+        prev.${pythonAttr}.override {
+          self = python;
+          enableExperimentalJit = "no";
+        }
+      );
+    in
+    {
+      ${pythonAttr} = pythonNoJit;
+      "${pythonAttr}Packages" = pythonNoJit.pkgs;
+    };
+
+  buildPackages = (
+    if enableExperimentalJitEffective == "no" then
+      pkgsBuildHost
+    else
+      pkgsBuildHost.extend pythonNoJitOverlay
+  );
+
   passthru =
     let
       # When we override the interpreter we also need to override the spliced versions of the interpreter
@@ -159,7 +194,7 @@ let
       # __splices as an arg and using the cache if populated.
       splices = {
         pythonOnBuildForBuild = override pkgsBuildBuild.${pythonAttr};
-        pythonOnBuildForHost = override pkgsBuildHost.${pythonAttr};
+        pythonOnBuildForHost = override buildPackages.${pythonAttr};
         pythonOnBuildForTarget = override pkgsBuildTarget.${pythonAttr};
         pythonOnHostForHost = override pkgsHostHost.${pythonAttr};
         pythonOnTargetForTarget = lib.optionalAttrs (lib.hasAttr pythonAttr pkgsTargetTarget) (
@@ -217,6 +252,20 @@ let
       [
         pkg-config
       ]
+  ++ optionals (enableExperimentalJitEffective != "no") (
+    let
+      llvmPackages =
+        if passthru.pythonAtLeast "3.14" then
+          buildPackages.llvmPackages_19
+        else
+          buildPackages.llvmPackages_18;
+    in
+    [
+      llvmPackages.clang
+      llvmPackages.llvm
+      pythonOnBuildForHost
+    ]
+  )
   ++ optionals (stdenv.hostPlatform != stdenv.buildPlatform) [
     buildPackages.stdenv.cc
     pythonOnBuildForHost
@@ -483,6 +532,9 @@ stdenv.mkDerivation (finalAttrs: {
   ++ optionals (pythonAtLeast "3.13") [
     (enableFeature enableGIL "gil")
   ]
+  ++ optionals (enableExperimentalJitEffective != "no") [
+    "--enable-experimental-jit=${enableExperimentalJitEffective}"
+  ]
   ++ optionals enableOptimizations [
     "--enable-optimizations"
   ]
@@ -808,7 +860,7 @@ stdenv.mkDerivation (finalAttrs: {
         mv $out/share/doc/* $out/share/doc/python${pythonVersion}-${version}
       '';
 
-      nativeBuildInputs = with pkgsBuildBuild.python3.pkgs; [
+      nativeBuildInputs = with buildPackages.python3.pkgs; [
         sphinxHook
         python-docs-theme
       ];
