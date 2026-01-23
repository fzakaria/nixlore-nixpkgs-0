From: "Guy Chronister" <guychronister@outlook.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] buildOctavePackage: modify to accept (finalAttrs: pattern
Date: Fri, 23 Jan 2026 16:39:52 +0000
Message-ID: <483112.patch.006c0946d83e@nixpkgs.nixlore.dev>
In-Reply-To: <483112@nixpkgs.nixlore.dev>
References: <483112@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/483112/commits/006c0946d83ef40c2a4df36c3051d016ce8317cc
X-GitHub-Login: guylamar2006
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 .../octave/build-octave-package.nix           | 156 +++++++++++-------
 1 file changed, 99 insertions(+), 57 deletions(-)

diff --git a/pkgs/development/interpreters/octave/build-octave-package.nix b/pkgs/development/interpreters/octave/build-octave-package.nix
index 66bab3c03b14..27673333d0cc 100644
--- a/pkgs/development/interpreters/octave/build-octave-package.nix
+++ b/pkgs/development/interpreters/octave/build-octave-package.nix
@@ -17,68 +17,110 @@
 
 # The inner function contains information required to build the individual
 # libraries.
-{
-  fullLibName ? "${attrs.pname}-${attrs.version}",
-
-  src,
-
-  dontPatch ? false,
-  patches ? [ ],
-  patchPhase ? "",
-
-  enableParallelBuilding ? true,
-  # Build-time dependencies for the package, which were compiled for the system compiling this.
-  nativeBuildInputs ? [ ],
-
-  # Build-time dependencies for the package, which may not have been compiled for the system compiling this.
-  buildInputs ? [ ],
-
-  # Propagate build dependencies so in case we have A -> B -> C,
-  # C can import package A propagated by B
-  # Run-time dependencies for the package.
-  propagatedBuildInputs ? [ ],
-
-  # Octave packages that are required at runtime for this one.
-  # These behave similarly to propagatedBuildInputs, where if
-  # package A is needed by B, and C needs B, then C also requires A.
-  # The main difference between these and propagatedBuildInputs is
-  # during the package's installation into octave, where all
-  # requiredOctavePackages are ALSO installed into octave.
-  requiredOctavePackages ? [ ],
-
-  preBuild ? "",
-
-  meta ? { },
-
-  passthru ? { },
-
-  ...
-}@attrs:
+attrsArg:
 
 let
-  requiredOctavePackages' = computeRequiredOctavePackages requiredOctavePackages;
-
-  # Must use attrs.nativeBuildInputs before they are removed by the removeAttrs
-  # below, or everything fails.
-  nativeBuildInputs' = [
-    octave
-    writeRequiredOctavePackagesHook
-  ]
-  ++ nativeBuildInputs;
-
-  # This step is required because when
-  # a = { test = [ "a" "b" ]; }; b = { test = [ "c" "d" ]; };
-  # (a // b).test = [ "c" "d" ];
-  # This used to mean that if a package defined extra nativeBuildInputs, it
-  # would override the ones for building an Octave package (the hook and Octave
-  # itself, causing everything to fail.
-  attrs' = removeAttrs attrs [
-    "nativeBuildInputs"
-    "passthru"
-  ];
+  normalizeAttrs =
+    finalAttrs:
+    let
+      attrs = if builtins.isFunction attrsArg then attrsArg finalAttrs else attrsArg;
+
+      fullLibName = attrs.fullLibName or "${attrs.pname}-${attrs.version}";
+      src = attrs.src;
+
+      dontPatch = attrs.dontPatch or false;
+      patches = attrs.patches or [ ];
+      patchPhase = attrs.patchPhase or "";
+
+      enableParallelBuilding = attrs.enableParallelBuilding or true;
+
+      # Build-time dependencies for the package, which were compiled for the system compiling this.
+      nativeBuildInputs = attrs.nativeBuildInputs or [ ];
+
+      # Build-time dependencies for the package, which may not have been compiled for the system compiling this.
+      buildInputs = attrs.buildInputs or [ ];
+
+      # Propagate build dependencies so in case we have A -> B -> C,
+      # C can import package A propagated by B
+      # Run-time dependencies for the package.
+      propagatedBuildInputs = attrs.propagatedBuildInputs or [ ];
+
+      # Octave packages that are required at runtime for this one.
+      # These behave similarly to propagatedBuildInputs, where if
+      # package A is needed by B, and C needs B, then C also requires A.
+      # The main difference between these and propagatedBuildInputs is
+      # during the package's installation into octave, where all
+      # requiredOctavePackages are ALSO installed into octave.
+      requiredOctavePackages = attrs.requiredOctavePackages or [ ];
+
+      preBuild = attrs.preBuild or "";
+
+      meta = attrs.meta or { };
+
+      passthru = attrs.passthru or { };
+    in
+    {
+      inherit
+        attrs
+        fullLibName
+        src
+        dontPatch
+        patches
+        patchPhase
+        enableParallelBuilding
+        nativeBuildInputs
+        buildInputs
+        propagatedBuildInputs
+        requiredOctavePackages
+        preBuild
+        meta
+        passthru
+        ;
+    };
 in
 stdenv.mkDerivation (
   finalAttrs:
+  let
+    normalized = normalizeAttrs finalAttrs;
+
+    inherit (normalized)
+      attrs
+      fullLibName
+      src
+      dontPatch
+      patches
+      patchPhase
+      enableParallelBuilding
+      nativeBuildInputs
+      buildInputs
+      propagatedBuildInputs
+      requiredOctavePackages
+      preBuild
+      meta
+      passthru
+      ;
+
+    requiredOctavePackages' = computeRequiredOctavePackages requiredOctavePackages;
+
+    # Must use attrs.nativeBuildInputs before they are removed by the removeAttrs
+    # below, or everything fails.
+    nativeBuildInputs' = [
+      octave
+      writeRequiredOctavePackagesHook
+    ]
+    ++ nativeBuildInputs;
+
+    # This step is required because when
+    # a = { test = [ "a" "b" ]; }; b = { test = [ "c" "d" ]; };
+    # (a // b).test = [ "c" "d" ];
+    # This used to mean that if a package defined extra nativeBuildInputs, it
+    # would override the ones for building an Octave package (the hook and Octave
+    # itself, causing everything to fail.
+    attrs' = removeAttrs attrs [
+      "nativeBuildInputs"
+      "passthru"
+    ];
+  in
   {
     packageName = "${fullLibName}";
     # The name of the octave package ends up being
