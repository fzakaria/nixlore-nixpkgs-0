From: "qbisi" <qbisicwate@gmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 2/4] python.buildEnv: fix venv creation
Date: Thu, 11 Sep 2025 21:51:08 +0000
Message-ID: <442206.patch.7b72148f90f4@nixpkgs.nixlore.dev>
In-Reply-To: <442206@nixpkgs.nixlore.dev>
References: <442206@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/442206/commits/7b72148f90f4ebf29c819c2470b58de330ca355f
X-GitHub-Login: qbisi
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 .../python/cpython/2.7/default.nix            | 33 ++++---
 .../interpreters/python/cpython/default.nix   |  5 --
 .../interpreters/python/pypy/default.nix      |  5 --
 .../interpreters/python/pypy/prebuilt.nix     |  3 -
 .../interpreters/python/pypy/prebuilt_2_7.nix |  3 -
 .../interpreters/python/sitecustomize.py      | 39 ---------
 .../interpreters/python/wrapper.nix           | 86 ++++++++-----------
 7 files changed, 53 insertions(+), 121 deletions(-)
 delete mode 100644 pkgs/development/interpreters/python/sitecustomize.py

diff --git a/pkgs/development/interpreters/python/cpython/2.7/default.nix b/pkgs/development/interpreters/python/cpython/2.7/default.nix
index 94ff0c97dfa8..322a0ecb35f6 100644
--- a/pkgs/development/interpreters/python/cpython/2.7/default.nix
+++ b/pkgs/development/interpreters/python/cpython/2.7/default.nix
@@ -370,24 +370,21 @@ stdenv.mkDerivation (
 
     inherit passthru;
 
-    postFixup = ''
-      # Include a sitecustomize.py file. Note it causes an error when it's in postInstall with 2.7.
-      cp ${../../sitecustomize.py} $out/${sitePackages}/sitecustomize.py
-    ''
-    + lib.optionalString strip2to3 ''
-      rm -R $out/bin/2to3 $out/lib/python*/lib2to3
-    ''
-    + lib.optionalString stripConfig ''
-      rm -R $out/bin/python*-config $out/lib/python*/config*
-    ''
-    + lib.optionalString stripIdlelib ''
-      # Strip IDLE
-      rm -R $out/bin/idle* $out/lib/python*/idlelib
-    ''
-    + lib.optionalString stripTests ''
-      # Strip tests
-      rm -R $out/lib/python*/test $out/lib/python*/**/test{,s}
-    '';
+    postFixup =
+      lib.optionalString strip2to3 ''
+        rm -R $out/bin/2to3 $out/lib/python*/lib2to3
+      ''
+      + lib.optionalString stripConfig ''
+        rm -R $out/bin/python*-config $out/lib/python*/config*
+      ''
+      + lib.optionalString stripIdlelib ''
+        # Strip IDLE
+        rm -R $out/bin/idle* $out/lib/python*/idlelib
+      ''
+      + lib.optionalString stripTests ''
+        # Strip tests
+        rm -R $out/lib/python*/test $out/lib/python*/**/test{,s}
+      '';
 
     enableParallelBuilding = true;
 
diff --git a/pkgs/development/interpreters/python/cpython/default.nix b/pkgs/development/interpreters/python/cpython/default.nix
index 3e1d6cc63ff1..c0c6706befd7 100644
--- a/pkgs/development/interpreters/python/cpython/default.nix
+++ b/pkgs/development/interpreters/python/cpython/default.nix
@@ -75,7 +75,6 @@
   stripTkinter ? withMinimalDeps,
   rebuildBytecode ? !withMinimalDeps,
   stripBytecode ? true,
-  includeSiteCustomize ? !withMinimalDeps,
   static ? stdenv.hostPlatform.isStatic,
   enableFramework ? false,
   noldconfigPatch ? ./. + "/${sourceVersion.major}.${sourceVersion.minor}/no-ldconfig.patch",
@@ -691,10 +690,6 @@ stdenv.mkDerivation (finalAttrs: {
       # Strip tests
       rm -R $out/lib/python*/test $out/lib/python*/**/test{,s}
     ''
-    + optionalString includeSiteCustomize ''
-      # Include a sitecustomize.py file
-      cp ${../sitecustomize.py} $out/${sitePackages}/sitecustomize.py
-    ''
     + optionalString stripBytecode ''
       # Determinism: deterministic bytecode
       # First we delete all old bytecode.
diff --git a/pkgs/development/interpreters/python/pypy/default.nix b/pkgs/development/interpreters/python/pypy/default.nix
index 723f34740cd4..b59f82c30090 100644
--- a/pkgs/development/interpreters/python/pypy/default.nix
+++ b/pkgs/development/interpreters/python/pypy/default.nix
@@ -197,11 +197,6 @@ stdenv.mkDerivation rec {
     lndir $out/lib-python/${if isPy3k then "3" else pythonVersion} $out/lib/${libPrefix}
     lndir $out/lib_pypy $out/lib/${libPrefix}
 
-    # Include a sitecustomize.py file
-    cp ${../sitecustomize.py} $out/${
-      if isPy38OrNewer then sitePackages else "lib/${libPrefix}/${sitePackages}"
-    }/sitecustomize.py
-
     runHook postInstall
   '';
 
diff --git a/pkgs/development/interpreters/python/pypy/prebuilt.nix b/pkgs/development/interpreters/python/pypy/prebuilt.nix
index 02c7b39ad754..45f1b9997b4b 100644
--- a/pkgs/development/interpreters/python/pypy/prebuilt.nix
+++ b/pkgs/development/interpreters/python/pypy/prebuilt.nix
@@ -105,9 +105,6 @@ stdenv.mkDerivation {
     echo "Removing bytecode"
     find . -name "__pycache__" -type d -depth -delete
 
-    # Include a sitecustomize.py file
-    cp ${../sitecustomize.py} $out/${sitePackages}/sitecustomize.py
-
     runHook postInstall
   '';
 
diff --git a/pkgs/development/interpreters/python/pypy/prebuilt_2_7.nix b/pkgs/development/interpreters/python/pypy/prebuilt_2_7.nix
index 4419485b3db6..c59ce49ea419 100644
--- a/pkgs/development/interpreters/python/pypy/prebuilt_2_7.nix
+++ b/pkgs/development/interpreters/python/pypy/prebuilt_2_7.nix
@@ -105,9 +105,6 @@ stdenv.mkDerivation {
     echo "Removing bytecode"
     find . -name "__pycache__" -type d -depth -delete
 
-    # Include a sitecustomize.py file
-    cp ${../sitecustomize.py} $out/${sitePackages}/sitecustomize.py
-
     runHook postInstall
   '';
 
diff --git a/pkgs/development/interpreters/python/sitecustomize.py b/pkgs/development/interpreters/python/sitecustomize.py
deleted file mode 100644
index c6924a8e93f0..000000000000
--- a/pkgs/development/interpreters/python/sitecustomize.py
+++ /dev/null
@@ -1,39 +0,0 @@
-"""
-This is a Nix-specific module for discovering modules built with Nix.
-
-The module recursively adds paths that are on `NIX_PYTHONPATH` to `sys.path`. In
-order to process possible `.pth` files `site.addsitedir` is used.
-
-The paths listed in `PYTHONPATH` are added to `sys.path` afterwards, but they
-will be added before the entries we add here and thus take precedence.
-
-Note the `NIX_PYTHONPATH` environment variable is unset in order to prevent leakage.
-
-Similarly, this module listens to the environment variable `NIX_PYTHONEXECUTABLE`
-and sets `sys.executable` to its value.
-"""
-import site
-import sys
-import os
-import functools
-
-paths = os.environ.pop('NIX_PYTHONPATH', None)
-if paths:
-    functools.reduce(lambda k, p: site.addsitedir(p, k), paths.split(':'), site._init_pathinfo())
-
-# Check whether we are in a venv or virtualenv.
-# For Python 3 we check whether our `base_prefix` is different from our current `prefix`.
-# For Python 2 we check whether the non-standard `real_prefix` is set.
-# https://stackoverflow.com/questions/1871549/determine-if-python-is-running-inside-virtualenv
-in_venv = (sys.version_info.major == 3 and sys.prefix != sys.base_prefix) or (sys.version_info.major == 2 and hasattr(sys, "real_prefix"))
-
-if not in_venv:
-    executable = os.environ.pop('NIX_PYTHONEXECUTABLE', None)
-    prefix = os.environ.pop('NIX_PYTHONPREFIX', None)
-
-    if 'PYTHONEXECUTABLE' not in os.environ and executable is not None:
-        sys.executable = executable
-    if prefix is not None:
-        # Sysconfig does not like it when sys.prefix is set to None
-        sys.prefix = sys.exec_prefix = prefix
-        site.PREFIXES.insert(0, prefix)
diff --git a/pkgs/development/interpreters/python/wrapper.nix b/pkgs/development/interpreters/python/wrapper.nix
index 6b6f97b74f3d..c4c7e45899f5 100644
--- a/pkgs/development/interpreters/python/wrapper.nix
+++ b/pkgs/development/interpreters/python/wrapper.nix
@@ -1,6 +1,7 @@
 {
   lib,
   stdenv,
+  runCommand,
   buildEnv,
   makeBinaryWrapper,
 
@@ -20,62 +21,51 @@
 
 # Create a python executable that knows about additional packages.
 let
-  env =
-    let
-      paths = requiredPythonModules (extraLibs ++ [ python ]);
-      pythonPath = "${placeholder "out"}/${python.sitePackages}";
-      pythonExecutable = "${placeholder "out"}/bin/${python.executable}";
-    in
-    buildEnv {
-      name = "${python.name}-env";
+  env = buildEnv {
+    name = "${python.name}-env";
 
-      inherit paths;
-      inherit ignoreCollisions;
-      extraOutputsToInstall = [ "out" ] ++ extraOutputsToInstall;
+    paths = requiredPythonModules (extraLibs ++ [ python ]) ++ [
+      (runCommand "bin" { } ''
+        mkdir -p $out/bin
+      '')
+    ];
+    inherit ignoreCollisions;
+    extraOutputsToInstall = [ "out" ] ++ extraOutputsToInstall;
 
-      nativeBuildInputs = [ makeBinaryWrapper ];
+    nativeBuildInputs = [ makeBinaryWrapper ];
 
-      postBuild = ''
-        if [ -L "$out/bin" ]; then
-            unlink "$out/bin"
+    postBuild = ''
+      rm -f "$out/bin/${python.executable}"
+      makeWrapper "${python.interpreter}" "$out/bin/${python.executable}" --inherit-argv0 --resolve-argv0 ${
+        lib.optionalString (!permitUserSite) ''--set PYTHONNOUSERSITE "true"''
+      } ${lib.concatStringsSep " " makeWrapperArgs}
+      cd ${python}/bin
+      for prg in *; do
+        if [ "$(readlink "$prg")" = "${python.executable}" ]; then
+          rm -f "$out/bin/$prg"
+          ln -s "${python.executable}" "$out/bin/$prg"
         fi
-        mkdir -p "$out/bin"
+      done
+    ''
+    + postBuild;
 
-        for path in ${lib.concatStringsSep " " paths}; do
-          if [ -d "$path/bin" ]; then
-            cd "$path/bin"
-            for prg in *; do
-              if [ -f "$prg" ]; then
-                rm -f "$out/bin/$prg"
-                if [ -x "$prg" ]; then
-                  makeWrapper "$path/bin/$prg" "$out/bin/$prg" --set NIX_PYTHONPREFIX "$out" --set NIX_PYTHONEXECUTABLE ${pythonExecutable} --set NIX_PYTHONPATH ${pythonPath} ${
-                    lib.optionalString (!permitUserSite) ''--set PYTHONNOUSERSITE "true"''
-                  } ${lib.concatStringsSep " " makeWrapperArgs}
-                fi
-              fi
-            done
-          fi
-        done
-      ''
-      + postBuild;
+    inherit (python) meta;
 
-      inherit (python) meta;
+    passthru = python.passthru // {
+      interpreter = "${env}/bin/${python.executable}";
+      inherit python;
+      env = stdenv.mkDerivation {
+        name = "interactive-${python.name}-environment";
+        nativeBuildInputs = [ env ];
 
-      passthru = python.passthru // {
-        interpreter = "${env}/bin/${python.executable}";
-        inherit python;
-        env = stdenv.mkDerivation {
-          name = "interactive-${python.name}-environment";
-          nativeBuildInputs = [ env ];
-
-          buildCommand = ''
-            echo >&2 ""
-            echo >&2 "*** Python 'env' attributes are intended for interactive nix-shell sessions, not for building! ***"
-            echo >&2 ""
-            exit 1
-          '';
-        };
+        buildCommand = ''
+          echo >&2 ""
+          echo >&2 "*** Python 'env' attributes are intended for interactive nix-shell sessions, not for building! ***"
+          echo >&2 ""
+          exit 1
+        '';
       };
     };
+  };
 in
 env
