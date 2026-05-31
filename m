From: "Doron Behar" <doron.behar@gmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] python3: move hooks definitions to python-packages.nix
Date: Sun, 31 May 2026 16:48:27 +0000
Message-ID: <526415.patch.8ee3d62801b9@nixpkgs.nixlore.dev>
In-Reply-To: <526415@nixpkgs.nixlore.dev>
References: <526415@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/526415/commits/8ee3d62801b98f1b6a380fb1033ee20bba4a81e2
X-GitHub-Login: doronbehar
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

When all hooks are in python-packages.nix, and not kept in
`makeScopeWithSplicing'`, they are spliced correctly, and no
cross-compilation hacks are required (as in `samba/4.x.nix` and
`yaml-merge/package.nix`).

Solves #434307.
---
 lib/customisation.nix                         |   2 +-
 pkgs/by-name/ya/yaml-merge/package.nix        |   5 +-
 .../interpreters/python/hooks/default.nix     | 501 -----------------
 .../interpreters/python/passthrufun.nix       |   5 +-
 .../interpreters/python/wrap-python.nix       |   2 +-
 pkgs/servers/samba/4.x.nix                    |   6 +-
 pkgs/top-level/python-packages.nix            | 511 ++++++++++++++++++
 7 files changed, 516 insertions(+), 516 deletions(-)
 delete mode 100644 pkgs/development/interpreters/python/hooks/default.nix

diff --git a/lib/customisation.nix b/lib/customisation.nix
index 9bb7e01d8f13..aae03f2daf29 100644
--- a/lib/customisation.nix
+++ b/lib/customisation.nix
@@ -707,7 +707,7 @@ rec {
     {
       otherSplices,
       # Attrs from `self` which won't be spliced.
-      # Avoid using keep, it's only used for a python hook workaround, added in PR #104201.
+      # Avoid using keep, it was only used for a python hook workaround, added in PR #104201.
       # ex: `keep = (self: { inherit (self) aAttr; })`
       keep ? (_self: { }),
       # Additional attrs to add to the sets `callPackage`.
diff --git a/pkgs/by-name/ya/yaml-merge/package.nix b/pkgs/by-name/ya/yaml-merge/package.nix
index 2023c3d16d65..ea5431962c8b 100644
--- a/pkgs/by-name/ya/yaml-merge/package.nix
+++ b/pkgs/by-name/ya/yaml-merge/package.nix
@@ -3,7 +3,6 @@
   stdenv,
   fetchFromGitHub,
   python3Packages,
-  pkgsHostTarget,
 }:
 
 stdenv.mkDerivation {
@@ -19,9 +18,7 @@ stdenv.mkDerivation {
 
   pythonPath = with python3Packages; [ pyyaml ];
   nativeBuildInputs = [
-    # Not `python3Packages.wrapPython` to workaround `python3Packages.wrapPython.__spliced.buildHost` having the wrong `pythonHost`
-    # See https://github.com/NixOS/nixpkgs/issues/434307
-    pkgsHostTarget.python3Packages.wrapPython
+    python3Packages.wrapPython
   ];
 
   installPhase = ''
diff --git a/pkgs/development/interpreters/python/hooks/default.nix b/pkgs/development/interpreters/python/hooks/default.nix
deleted file mode 100644
index 1006172c9945..000000000000
--- a/pkgs/development/interpreters/python/hooks/default.nix
+++ /dev/null
@@ -1,501 +0,0 @@
-self: dontUse:
-with self;
-
-let
-  inherit (python) pythonOnBuildForHost;
-  inherit (pkgs) runCommand;
-  pythonInterpreter = pythonOnBuildForHost.interpreter;
-  pythonSitePackages = python.sitePackages;
-  pythonCheckInterpreter = python.interpreter;
-  setuppy = ../run_setup.py;
-in
-{
-  makePythonHook =
-    let
-      defaultArgs = {
-        passthru.provides.setupHook = true;
-      };
-    in
-    args: pkgs.makeSetupHook (lib.recursiveUpdate defaultArgs args);
-
-  condaInstallHook = callPackage (
-    {
-      makePythonHook,
-      gnutar,
-      lbzip2,
-    }:
-    makePythonHook {
-      name = "conda-install-hook";
-      propagatedBuildInputs = [
-        gnutar
-        lbzip2
-      ];
-      substitutions = {
-        inherit pythonSitePackages;
-      };
-    } ./conda-install-hook.sh
-  ) { };
-
-  condaUnpackHook = callPackage (
-    { makePythonHook }:
-    makePythonHook {
-      name = "conda-unpack-hook";
-    } ./conda-unpack-hook.sh
-  ) { };
-
-  eggBuildHook = callPackage (
-    { makePythonHook }:
-    makePythonHook {
-      name = "egg-build-hook.sh";
-    } ./egg-build-hook.sh
-  ) { };
-
-  eggInstallHook = callPackage (
-    { makePythonHook, setuptools }:
-    makePythonHook {
-      name = "egg-install-hook.sh";
-      propagatedBuildInputs = [ setuptools ];
-      substitutions = {
-        inherit pythonInterpreter pythonSitePackages;
-      };
-    } ./egg-install-hook.sh
-  ) { };
-
-  eggUnpackHook = callPackage (
-    { makePythonHook }:
-    makePythonHook {
-      name = "egg-unpack-hook.sh";
-    } ./egg-unpack-hook.sh
-  ) { };
-
-  pipBuildHook = callPackage (
-    {
-      makePythonHook,
-      pip,
-      wheel,
-    }:
-    makePythonHook {
-      name = "pip-build-hook.sh";
-      propagatedBuildInputs = [
-        pip
-        wheel
-      ];
-      substitutions = {
-        inherit pythonInterpreter pythonSitePackages;
-      };
-    } ./pip-build-hook.sh
-  ) { };
-
-  pypaBuildHook =
-    callPackage
-      (
-        {
-          makePythonHook,
-          build,
-          wheel,
-        }:
-        makePythonHook {
-          name = "pypa-build-hook.sh";
-          propagatedBuildInputs = [ wheel ];
-          substitutions = {
-            inherit build;
-          };
-          # A test to ensure that this hook never propagates any of its dependencies
-          #   into the build environment.
-          # This prevents false positive alerts raised by catchConflictsHook.
-          # Such conflicts don't happen within the standard nixpkgs python package
-          #   set, but in downstream projects that build packages depending on other
-          #   versions of this hook's dependencies.
-          passthru.tests = callPackage ./pypa-build-hook-test.nix {
-            inherit pythonOnBuildForHost;
-          };
-        } ./pypa-build-hook.sh
-      )
-      {
-        inherit (pythonOnBuildForHost.pkgs) build;
-      };
-
-  pipInstallHook = callPackage (
-    { makePythonHook, pip }:
-    makePythonHook {
-      name = "pip-install-hook";
-      propagatedBuildInputs = [ pip ];
-      substitutions = {
-        inherit pythonInterpreter pythonSitePackages;
-      };
-    } ./pip-install-hook.sh
-  ) { };
-
-  pypaInstallHook =
-    callPackage
-      (
-        { makePythonHook, installer }:
-        makePythonHook {
-          name = "pypa-install-hook";
-          propagatedBuildInputs = [ installer ];
-          substitutions = {
-            inherit pythonInterpreter pythonSitePackages;
-            python = python.interpreter;
-          };
-        } ./pypa-install-hook.sh
-      )
-      {
-        inherit (pythonOnBuildForHost.pkgs) installer;
-      };
-
-  pytestCheckHook = callPackage (
-    {
-      makePythonHook,
-      pytest,
-      # For package tests
-      testers,
-      objprint,
-    }:
-    makePythonHook {
-      name = "pytest-check-hook";
-      propagatedBuildInputs = [ pytest ];
-      substitutions = {
-        inherit pythonCheckInterpreter;
-      };
-      passthru = {
-        tests = {
-          basic = objprint.overridePythonAttrs (previousPythonAttrs: {
-            pname = "test-pytestCheckHook-basic-${previousPythonAttrs.pname}";
-          });
-          disabledTests = objprint.overridePythonAttrs (previousPythonAttrs: {
-            pname = "test-pytestCheckHook-disabledTests-${previousPythonAttrs.pname}";
-            disabledTests = [
-              "test_print"
-            ]
-            ++ previousPythonAttrs.disabledTests or [ ];
-          });
-          disabledTests-expression = objprint.overridePythonAttrs (previousPythonAttrs: {
-            __structuredAttrs = true;
-            pname = "test-pytestCheckHook-disabledTests-expression-${previousPythonAttrs.pname}";
-            disabledTests = [
-              "TestBasic and test_print"
-              "test_str"
-            ]
-            ++ previousPythonAttrs.disabledTests or [ ];
-          });
-          disabledTestPaths = objprint.overridePythonAttrs (previousPythonAttrs: {
-            pname = "test-pytestCheckHook-disabledTestPaths-${previousPythonAttrs.pname}";
-            disabledTestPaths = [
-              "tests/test_basic.py"
-            ]
-            ++ previousPythonAttrs.disabledTestPaths or [ ];
-          });
-          disabledTestPaths-nonexistent = testers.testBuildFailure (
-            objprint.overridePythonAttrs (previousPythonAttrs: {
-              pname = "test-pytestCheckHook-disabledTestPaths-nonexistent-${previousPythonAttrs.pname}";
-              disabledTestPaths = [
-                "tests/test_foo.py"
-              ]
-              ++ previousPythonAttrs.disabledTestPaths or [ ];
-            })
-          );
-          disabledTestPaths-item = objprint.overridePythonAttrs (previousPythonAttrs: {
-            pname = "test-pytestCheckHook-disabledTestPaths-item-${previousPythonAttrs.pname}";
-            disabledTestPaths = [
-              "tests/test_basic.py::TestBasic"
-            ]
-            ++ previousPythonAttrs.disabledTestPaths or [ ];
-          });
-          disabledTestPaths-glob = objprint.overridePythonAttrs (previousPythonAttrs: {
-            pname = "test-pytestCheckHook-disabledTestPaths-glob-${previousPythonAttrs.pname}";
-            disabledTestPaths = [
-              "tests/test_obj*.py"
-            ]
-            ++ previousPythonAttrs.disabledTestPaths or [ ];
-          });
-          disabledTestPaths-glob-nonexistent = testers.testBuildFailure (
-            objprint.overridePythonAttrs (previousPythonAttrs: {
-              pname = "test-pytestCheckHook-disabledTestPaths-glob-nonexistent-${previousPythonAttrs.pname}";
-              disabledTestPaths = [
-                "tests/test_foo*.py"
-              ]
-              ++ previousPythonAttrs.disabledTestPaths or [ ];
-            })
-          );
-          enabledTests = objprint.overridePythonAttrs (previousPythonAttrs: {
-            pname = "test-pytestCheckHook-enabledTests-${previousPythonAttrs.pname}";
-            enabledTests = [
-              "TestBasic"
-            ]
-            ++ previousPythonAttrs.disabledTests or [ ];
-          });
-          enabledTests-expression = objprint.overridePythonAttrs (previousPythonAttrs: {
-            __structuredAttrs = true;
-            pname = "test-pytestCheckHook-enabledTests-expression-${previousPythonAttrs.pname}";
-            enabledTests = [
-              "TestBasic and test_print"
-              "test_str"
-            ]
-            ++ previousPythonAttrs.disabledTests or [ ];
-          });
-          enabledTests-disabledTests = objprint.overridePythonAttrs (previousPythonAttrs: {
-            pname = "test-pytestCheckHook-enabledTests-disabledTests-${previousPythonAttrs.pname}";
-            enabledTests = [
-              "TestBasic"
-            ]
-            ++ previousPythonAttrs.disabledTests or [ ];
-            disabledTests = [
-              "test_print"
-            ]
-            ++ previousPythonAttrs.disabledTests or [ ];
-          });
-          enabledTestPaths = objprint.overridePythonAttrs (previousPythonAttrs: {
-            pname = "test-pytestCheckHook-enabledTestPaths-${previousPythonAttrs.pname}";
-            enabledTestPaths = [
-              "tests/test_basic.py"
-            ]
-            ++ previousPythonAttrs.enabledTestPaths or [ ];
-          });
-          enabledTestPaths-nonexistent = testers.testBuildFailure (
-            objprint.overridePythonAttrs (previousPythonAttrs: {
-              pname = "test-pytestCheckHook-enabledTestPaths-nonexistent-${previousPythonAttrs.pname}";
-              enabledTestPaths = [
-                "tests/test_foo.py"
-              ]
-              ++ previousPythonAttrs.enabledTestPaths or [ ];
-            })
-          );
-          enabledTestPaths-dir = objprint.overridePythonAttrs (previousPythonAttrs: {
-            pname = "test-pytestCheckHook-enabledTestPaths-dir-${previousPythonAttrs.pname}";
-            enabledTestPaths = [
-              "tests"
-            ]
-            ++ previousPythonAttrs.enabledTestPaths or [ ];
-          });
-          enabledTestPaths-dir-disabledTestPaths = objprint.overridePythonAttrs (previousPythonAttrs: {
-            pname = "test-pytestCheckHook-enabledTestPaths-dir-disabledTestPaths-${previousPythonAttrs.pname}";
-            enabledTestPaths = [
-              "tests"
-            ]
-            ++ previousPythonAttrs.enabledTestPaths or [ ];
-            disabledTestPaths = [
-              "tests/test_basic.py"
-            ]
-            ++ previousPythonAttrs.disabledTestPaths or [ ];
-          });
-          enabledTestPaths-glob = objprint.overridePythonAttrs (previousPythonAttrs: {
-            pname = "test-pytestCheckHook-enabledTestPaths-glob-${previousPythonAttrs.pname}";
-            enabledTestPaths = [
-              "tests/test_obj*.py"
-            ]
-            ++ previousPythonAttrs.enabledTestPaths or [ ];
-          });
-          enabledTestPaths-glob-nonexistent = testers.testBuildFailure (
-            objprint.overridePythonAttrs (previousPythonAttrs: {
-              pname = "test-pytestCheckHook-enabledTestPaths-glob-nonexistent-${previousPythonAttrs.pname}";
-              enabledTestPaths = [
-                "tests/test_foo*.py"
-              ]
-              ++ previousPythonAttrs.enabledTestPaths or [ ];
-            })
-          );
-          enabledTestPaths-item = objprint.overridePythonAttrs (previousPythonAttrs: {
-            pname = "test-pytestCheckHook-enabledTestPaths-item-${previousPythonAttrs.pname}";
-            enabledTestPaths = [
-              "tests/test_basic.py::TestBasic"
-            ]
-            ++ previousPythonAttrs.enabledTestPaths or [ ];
-          });
-        };
-      };
-    } ./pytest-check-hook.sh
-  ) { };
-
-  pythonCatchConflictsHook = callPackage (
-    { makePythonHook, setuptools }:
-    makePythonHook {
-      name = "python-catch-conflicts-hook";
-      substitutions =
-        let
-          useLegacyHook = lib.versionOlder python.pythonVersion "3";
-        in
-        {
-          inherit pythonInterpreter pythonSitePackages;
-          catchConflicts =
-            if useLegacyHook then
-              ../catch_conflicts/catch_conflicts_py2.py
-            else
-              ../catch_conflicts/catch_conflicts.py;
-        }
-        // lib.optionalAttrs useLegacyHook {
-          inherit setuptools;
-        };
-      passthru.tests = import ./python-catch-conflicts-hook-tests.nix {
-        inherit pythonOnBuildForHost runCommand;
-        inherit lib;
-        inherit (pkgs) coreutils gnugrep writeShellScript;
-      };
-    } ./python-catch-conflicts-hook.sh
-  ) { };
-
-  pythonImportsCheckHook = callPackage (
-    { makePythonHook }:
-    makePythonHook {
-      name = "python-imports-check-hook.sh";
-      substitutions = {
-        inherit pythonCheckInterpreter pythonSitePackages;
-      };
-    } ./python-imports-check-hook.sh
-  ) { };
-
-  pythonNamespacesHook = callPackage (
-    { makePythonHook, buildPackages }:
-    makePythonHook {
-      name = "python-namespaces-hook.sh";
-      substitutions = {
-        inherit pythonSitePackages;
-        inherit (buildPackages) findutils;
-      };
-    } ./python-namespaces-hook.sh
-  ) { };
-
-  pythonOutputDistHook = callPackage (
-    { makePythonHook }:
-    makePythonHook {
-      name = "python-output-dist-hook";
-    } ./python-output-dist-hook.sh
-  ) { };
-
-  pythonRecompileBytecodeHook = callPackage (
-    { makePythonHook }:
-    makePythonHook {
-      name = "python-recompile-bytecode-hook";
-      substitutions = {
-        inherit pythonInterpreter pythonSitePackages;
-        compileArgs = lib.concatStringsSep " " (
-          [
-            "-q"
-            "-f"
-            "-i -"
-          ]
-          ++ lib.optionals isPy3k [ "-j $NIX_BUILD_CORES" ]
-        );
-        bytecodeName = if isPy3k then "__pycache__" else "*.pyc";
-      };
-    } ./python-recompile-bytecode-hook.sh
-  ) { };
-
-  pythonRelaxDepsHook = callPackage (
-    { makePythonHook, wheel }:
-    makePythonHook {
-      name = "python-relax-deps-hook";
-      substitutions = {
-        inherit pythonInterpreter pythonSitePackages wheel;
-      };
-    } ./python-relax-deps-hook.sh
-  ) { };
-
-  pythonRemoveBinBytecodeHook = callPackage (
-    { makePythonHook }:
-    makePythonHook {
-      name = "python-remove-bin-bytecode-hook";
-    } ./python-remove-bin-bytecode-hook.sh
-  ) { };
-
-  pythonRemoveTestsDirHook = callPackage (
-    { makePythonHook }:
-    makePythonHook {
-      name = "python-remove-tests-dir-hook";
-      substitutions = {
-        inherit pythonSitePackages;
-      };
-    } ./python-remove-tests-dir-hook.sh
-  ) { };
-
-  pythonRuntimeDepsCheckHook = callPackage (
-    { makePythonHook, packaging }:
-    makePythonHook {
-      name = "python-runtime-deps-check-hook.sh";
-      propagatedBuildInputs = [ packaging ];
-      substitutions = {
-        inherit pythonInterpreter pythonSitePackages;
-        hook = ./python-runtime-deps-check-hook.py;
-      };
-    } ./python-runtime-deps-check-hook.sh
-  ) { };
-
-  setuptoolsBuildHook = callPackage (
-    {
-      makePythonHook,
-      setuptools,
-      wheel,
-    }:
-    makePythonHook {
-      name = "setuptools-build-hook";
-      propagatedBuildInputs = [
-        setuptools
-        wheel
-      ];
-      substitutions = {
-        inherit pythonInterpreter setuppy;
-        # python2.pkgs.setuptools does not support parallelism
-        setuptools_has_parallel = setuptools != null && lib.versionAtLeast setuptools.version "69";
-      };
-    } ./setuptools-build-hook.sh
-  ) { };
-
-  stestrCheckHook = callPackage (
-    { makePythonHook }:
-    makePythonHook {
-      name = "stestr-check-hook";
-      propagatedBuildInputs = [ stestr ];
-      substitutions = {
-        inherit pythonCheckInterpreter;
-      };
-    } ./stestr-check-hook.sh
-  ) { };
-
-  unittestCheckHook = callPackage (
-    { makePythonHook }:
-    makePythonHook {
-      name = "unittest-check-hook";
-      substitutions = {
-        inherit pythonCheckInterpreter;
-      };
-    } ./unittest-check-hook.sh
-  ) { };
-
-  venvShellHook = disabledIf (!isPy3k) (
-    callPackage (
-      { makePythonHook, ensureNewerSourcesForZipFilesHook }:
-      makePythonHook {
-        name = "venv-shell-hook";
-        propagatedBuildInputs = [ ensureNewerSourcesForZipFilesHook ];
-        substitutions = {
-          inherit pythonInterpreter;
-        };
-      } ./venv-shell-hook.sh
-    ) { }
-  );
-
-  wheelUnpackHook = callPackage (
-    { makePythonHook, wheel }:
-    makePythonHook {
-      name = "wheel-unpack-hook.sh";
-      propagatedBuildInputs = [ wheel ];
-    } ./wheel-unpack-hook.sh
-  ) { };
-
-  wrapPython = callPackage ../wrap-python.nix {
-    inherit (pkgs.buildPackages) makeWrapper;
-  };
-
-  sphinxHook = callPackage (
-    { makePythonHook, installShellFiles }:
-    makePythonHook {
-      name = "python${python.pythonVersion}-sphinx-hook";
-      propagatedBuildInputs = [
-        pythonOnBuildForHost.pkgs.sphinx
-        installShellFiles
-      ];
-      substitutions = {
-        sphinxBuild = "${pythonOnBuildForHost.pkgs.sphinx}/bin/sphinx-build";
-      };
-    } ./sphinx-hook.sh
-  ) { };
-}
diff --git a/pkgs/development/interpreters/python/passthrufun.nix b/pkgs/development/interpreters/python/passthrufun.nix
index 005ba62ba742..0f541f7d6e56 100644
--- a/pkgs/development/interpreters/python/passthrufun.nix
+++ b/pkgs/development/interpreters/python/passthrufun.nix
@@ -75,14 +75,11 @@ let
               selfHostHost = pythonOnHostForHost.pkgs;
               selfTargetTarget = pythonOnTargetForTarget.pkgs or { }; # There is no Python TargetTarget.
             };
-            hooks = import ./hooks/default.nix;
-            keep = self: hooks self { };
             optionalExtensions = cond: as: lib.optionals cond as;
             pythonExtension = import ../../../top-level/python-packages.nix;
             python2Extension = import ../../misc/resholve/python2-packages.nix;
             extensions = lib.composeManyExtensions (
               [
-                hooks
                 pythonExtension
               ]
               ++ (optionalExtensions (!self.isPy3k) [
@@ -98,7 +95,7 @@ let
               lib.optionalAttrs config.allowAliases (import ../../../top-level/python-aliases.nix lib self super);
           in
           makeScopeWithSplicing' {
-            inherit otherSplices keep;
+            inherit otherSplices;
             f = lib.extends (lib.composeExtensions aliases extensions) pythonPackagesFun;
           }
         )
diff --git a/pkgs/development/interpreters/python/wrap-python.nix b/pkgs/development/interpreters/python/wrap-python.nix
index 0bc93d600ea7..7a7aeec73781 100644
--- a/pkgs/development/interpreters/python/wrap-python.nix
+++ b/pkgs/development/interpreters/python/wrap-python.nix
@@ -11,7 +11,7 @@ makePythonHook {
   substitutions.sitePackages = python.sitePackages;
   substitutions.executable = python.interpreter;
   substitutions.python = python.pythonOnBuildForHost;
-  substitutions.pythonHost = python;
+  substitutions.pythonHost = python.pythonOnHostForHost;
   substitutions.magicalSedExpression =
     let
       # Looks weird? Of course, it's between single quoted shell strings.
diff --git a/pkgs/servers/samba/4.x.nix b/pkgs/servers/samba/4.x.nix
index 22f9cbf3aba3..fc2c50289abc 100644
--- a/pkgs/servers/samba/4.x.nix
+++ b/pkgs/servers/samba/4.x.nix
@@ -35,7 +35,6 @@
   rpcsvc-proto,
   bash,
   python3Packages,
-  pkgsHostTarget,
   nixosTests,
   libiconv,
   testers,
@@ -119,10 +118,7 @@ stdenv.mkDerivation (finalAttrs: {
 
   nativeBuildInputs = [
     python3Packages.python
-    # Not `python3Packages.wrapPython` to workaround
-    # `python3Packages.wrapPython.__spliced.buildHost` having the wrong
-    # `pythonHost`. See https://github.com/NixOS/nixpkgs/issues/434307
-    pkgsHostTarget.python3Packages.wrapPython
+    python3Packages.wrapPython
     wafHook
     pkg-config
     bison
diff --git a/pkgs/top-level/python-packages.nix b/pkgs/top-level/python-packages.nix
index 2fe8b765a2a3..0378d100cc6a 100644
--- a/pkgs/top-level/python-packages.nix
+++ b/pkgs/top-level/python-packages.nix
@@ -8,6 +8,517 @@
 
 self: super: with self; {
 
+  makePythonHook =
+    let
+      defaultArgs = {
+        passthru.provides.setupHook = true;
+      };
+    in
+    args: pkgs.makeSetupHook (lib.recursiveUpdate defaultArgs args);
+
+  condaInstallHook = callPackage (
+    {
+      makePythonHook,
+      gnutar,
+      lbzip2,
+    }:
+    makePythonHook {
+      name = "conda-install-hook";
+      propagatedBuildInputs = [
+        gnutar
+        lbzip2
+      ];
+      substitutions = {
+        pythonSitePackages = python.sitePackages;
+      };
+
+    } ../development/interpreters/python/hooks/conda-install-hook.sh
+  ) { };
+
+  condaUnpackHook = callPackage (
+    { makePythonHook }:
+    makePythonHook {
+      name = "conda-unpack-hook";
+    } ../development/interpreters/python/hooks/conda-unpack-hook.sh
+  ) { };
+
+  eggBuildHook = callPackage (
+    { makePythonHook }:
+    makePythonHook {
+      name = "egg-build-hook.sh";
+    } ../development/interpreters/python/hooks/egg-build-hook.sh
+  ) { };
+
+  eggInstallHook = callPackage (
+    { makePythonHook, setuptools }:
+    makePythonHook {
+      name = "egg-install-hook.sh";
+      propagatedBuildInputs = [ setuptools ];
+      substitutions = {
+        pythonInterpreter = python.interpreter;
+      };
+    } ../development/interpreters/python/hooks/egg-install-hook.sh
+  ) { };
+
+  eggUnpackHook = callPackage (
+    { makePythonHook }:
+    makePythonHook {
+      name = "egg-unpack-hook.sh";
+    } ../development/interpreters/python/hooks/egg-unpack-hook.sh
+  ) { };
+
+  pipBuildHook = callPackage (
+    {
+      makePythonHook,
+      pip,
+      wheel,
+    }:
+    makePythonHook {
+      name = "pip-build-hook.sh";
+      propagatedBuildInputs = [
+        pip
+        wheel
+      ];
+      substitutions = {
+        pythonInterpreter = python.interpreter;
+        pythonSitePackages = python.sitePackages;
+
+      };
+    } ../development/interpreters/python/hooks/pip-build-hook.sh
+  ) { };
+
+  pypaBuildHook =
+    callPackage
+      (
+        {
+          makePythonHook,
+          build,
+          wheel,
+        }:
+        makePythonHook {
+          name = "pypa-build-hook.sh";
+          propagatedBuildInputs = [ wheel ];
+          substitutions = {
+            inherit build;
+          };
+          # A test to ensure that this hook never propagates any of its dependencies
+          #   into the build environment.
+          # This prevents false positive alerts raised by catchConflictsHook.
+          # Such conflicts don't happen within the standard nixpkgs python package
+          #   set, but in downstream projects that build packages depending on other
+          #   versions of this hook's dependencies.
+          passthru.tests = callPackage ./pypa-build-hook-test.nix {
+            inherit (python) pythonOnBuildForHost;
+          };
+        } ../development/interpreters/python/hooks/pypa-build-hook.sh
+      )
+      {
+        inherit (python.pythonOnBuildForHost.pkgs) build;
+      };
+
+  pipInstallHook = callPackage (
+    { makePythonHook, pip }:
+    makePythonHook {
+      name = "pip-install-hook";
+      propagatedBuildInputs = [ pip ];
+      substitutions = {
+        pythonInterpreter = python.interpreter;
+        pythonSitePackages = python.sitePackages;
+
+      };
+    } ../development/interpreters/python/hooks/pip-install-hook.sh
+  ) { };
+
+  pypaInstallHook =
+    callPackage
+      (
+        { makePythonHook, installer }:
+        makePythonHook {
+          name = "pypa-install-hook";
+          propagatedBuildInputs = [ installer ];
+          substitutions = {
+            pythonInterpreter = python.interpreter;
+            pythonSitePackages = python.sitePackages;
+
+            python = python.interpreter;
+          };
+        } ../development/interpreters/python/hooks/pypa-install-hook.sh
+      )
+      {
+        inherit (python.pythonOnBuildForHost.pkgs) installer;
+      };
+
+  pytestCheckHook = callPackage (
+    {
+      makePythonHook,
+      pytest,
+      # For package tests
+      testers,
+      objprint,
+    }:
+    makePythonHook {
+      name = "pytest-check-hook";
+      propagatedBuildInputs = [ pytest ];
+      substitutions = {
+        pythonCheckInterpreter = python.interpreter;
+      };
+      passthru = {
+        tests = {
+          basic = objprint.overridePythonAttrs (previousPythonAttrs: {
+            pname = "test-pytestCheckHook-basic-${previousPythonAttrs.pname}";
+          });
+          disabledTests = objprint.overridePythonAttrs (previousPythonAttrs: {
+            pname = "test-pytestCheckHook-disabledTests-${previousPythonAttrs.pname}";
+            disabledTests = [
+              "test_print"
+            ]
+            ++ previousPythonAttrs.disabledTests or [ ];
+          });
+          disabledTests-expression = objprint.overridePythonAttrs (previousPythonAttrs: {
+            __structuredAttrs = true;
+            pname = "test-pytestCheckHook-disabledTests-expression-${previousPythonAttrs.pname}";
+            disabledTests = [
+              "TestBasic and test_print"
+              "test_str"
+            ]
+            ++ previousPythonAttrs.disabledTests or [ ];
+          });
+          disabledTestPaths = objprint.overridePythonAttrs (previousPythonAttrs: {
+            pname = "test-pytestCheckHook-disabledTestPaths-${previousPythonAttrs.pname}";
+            disabledTestPaths = [
+              "tests/test_basic.py"
+            ]
+            ++ previousPythonAttrs.disabledTestPaths or [ ];
+          });
+          disabledTestPaths-nonexistent = testers.testBuildFailure (
+            objprint.overridePythonAttrs (previousPythonAttrs: {
+              pname = "test-pytestCheckHook-disabledTestPaths-nonexistent-${previousPythonAttrs.pname}";
+              disabledTestPaths = [
+                "tests/test_foo.py"
+              ]
+              ++ previousPythonAttrs.disabledTestPaths or [ ];
+            })
+          );
+          disabledTestPaths-item = objprint.overridePythonAttrs (previousPythonAttrs: {
+            pname = "test-pytestCheckHook-disabledTestPaths-item-${previousPythonAttrs.pname}";
+            disabledTestPaths = [
+              "tests/test_basic.py::TestBasic"
+            ]
+            ++ previousPythonAttrs.disabledTestPaths or [ ];
+          });
+          disabledTestPaths-glob = objprint.overridePythonAttrs (previousPythonAttrs: {
+            pname = "test-pytestCheckHook-disabledTestPaths-glob-${previousPythonAttrs.pname}";
+            disabledTestPaths = [
+              "tests/test_obj*.py"
+            ]
+            ++ previousPythonAttrs.disabledTestPaths or [ ];
+          });
+          disabledTestPaths-glob-nonexistent = testers.testBuildFailure (
+            objprint.overridePythonAttrs (previousPythonAttrs: {
+              pname = "test-pytestCheckHook-disabledTestPaths-glob-nonexistent-${previousPythonAttrs.pname}";
+              disabledTestPaths = [
+                "tests/test_foo*.py"
+              ]
+              ++ previousPythonAttrs.disabledTestPaths or [ ];
+            })
+          );
+          enabledTests = objprint.overridePythonAttrs (previousPythonAttrs: {
+            pname = "test-pytestCheckHook-enabledTests-${previousPythonAttrs.pname}";
+            enabledTests = [
+              "TestBasic"
+            ]
+            ++ previousPythonAttrs.disabledTests or [ ];
+          });
+          enabledTests-expression = objprint.overridePythonAttrs (previousPythonAttrs: {
+            __structuredAttrs = true;
+            pname = "test-pytestCheckHook-enabledTests-expression-${previousPythonAttrs.pname}";
+            enabledTests = [
+              "TestBasic and test_print"
+              "test_str"
+            ]
+            ++ previousPythonAttrs.disabledTests or [ ];
+          });
+          enabledTests-disabledTests = objprint.overridePythonAttrs (previousPythonAttrs: {
+            pname = "test-pytestCheckHook-enabledTests-disabledTests-${previousPythonAttrs.pname}";
+            enabledTests = [
+              "TestBasic"
+            ]
+            ++ previousPythonAttrs.disabledTests or [ ];
+            disabledTests = [
+              "test_print"
+            ]
+            ++ previousPythonAttrs.disabledTests or [ ];
+          });
+          enabledTestPaths = objprint.overridePythonAttrs (previousPythonAttrs: {
+            pname = "test-pytestCheckHook-enabledTestPaths-${previousPythonAttrs.pname}";
+            enabledTestPaths = [
+              "tests/test_basic.py"
+            ]
+            ++ previousPythonAttrs.enabledTestPaths or [ ];
+          });
+          enabledTestPaths-nonexistent = testers.testBuildFailure (
+            objprint.overridePythonAttrs (previousPythonAttrs: {
+              pname = "test-pytestCheckHook-enabledTestPaths-nonexistent-${previousPythonAttrs.pname}";
+              enabledTestPaths = [
+                "tests/test_foo.py"
+              ]
+              ++ previousPythonAttrs.enabledTestPaths or [ ];
+            })
+          );
+          enabledTestPaths-dir = objprint.overridePythonAttrs (previousPythonAttrs: {
+            pname = "test-pytestCheckHook-enabledTestPaths-dir-${previousPythonAttrs.pname}";
+            enabledTestPaths = [
+              "tests"
+            ]
+            ++ previousPythonAttrs.enabledTestPaths or [ ];
+          });
+          enabledTestPaths-dir-disabledTestPaths = objprint.overridePythonAttrs (previousPythonAttrs: {
+            pname = "test-pytestCheckHook-enabledTestPaths-dir-disabledTestPaths-${previousPythonAttrs.pname}";
+            enabledTestPaths = [
+              "tests"
+            ]
+            ++ previousPythonAttrs.enabledTestPaths or [ ];
+            disabledTestPaths = [
+              "tests/test_basic.py"
+            ]
+            ++ previousPythonAttrs.disabledTestPaths or [ ];
+          });
+          enabledTestPaths-glob = objprint.overridePythonAttrs (previousPythonAttrs: {
+            pname = "test-pytestCheckHook-enabledTestPaths-glob-${previousPythonAttrs.pname}";
+            enabledTestPaths = [
+              "tests/test_obj*.py"
+            ]
+            ++ previousPythonAttrs.enabledTestPaths or [ ];
+          });
+          enabledTestPaths-glob-nonexistent = testers.testBuildFailure (
+            objprint.overridePythonAttrs (previousPythonAttrs: {
+              pname = "test-pytestCheckHook-enabledTestPaths-glob-nonexistent-${previousPythonAttrs.pname}";
+              enabledTestPaths = [
+                "tests/test_foo*.py"
+              ]
+              ++ previousPythonAttrs.enabledTestPaths or [ ];
+            })
+          );
+          enabledTestPaths-item = objprint.overridePythonAttrs (previousPythonAttrs: {
+            pname = "test-pytestCheckHook-enabledTestPaths-item-${previousPythonAttrs.pname}";
+            enabledTestPaths = [
+              "tests/test_basic.py::TestBasic"
+            ]
+            ++ previousPythonAttrs.enabledTestPaths or [ ];
+          });
+        };
+      };
+    } ../development/interpreters/python/hooks/pytest-check-hook.sh
+  ) { };
+
+  pythonCatchConflictsHook = callPackage (
+    { makePythonHook, setuptools }:
+    makePythonHook {
+      name = "python-catch-conflicts-hook";
+      substitutions =
+        let
+          useLegacyHook = lib.versionOlder python.pythonVersion "3";
+        in
+        {
+          pythonInterpreter = python.interpreter;
+          pythonSitePackages = python.sitePackages;
+
+          catchConflicts =
+            if useLegacyHook then
+              ../development/interpreters/python/catch_conflicts/catch_conflicts_py2.py
+            else
+              ../development/interpreters/python/catch_conflicts/catch_conflicts.py;
+        }
+        // lib.optionalAttrs useLegacyHook {
+          inherit setuptools;
+        };
+      passthru.tests =
+        import ../development/interpreters/python/hooks/python-catch-conflicts-hook-tests.nix
+          {
+            inherit (python) pythonOnBuildForHost;
+            inherit runCommand;
+            inherit lib;
+            inherit (pkgs) coreutils gnugrep writeShellScript;
+          };
+    } ../development/interpreters/python/hooks/python-catch-conflicts-hook.sh
+  ) { };
+
+  pythonImportsCheckHook = callPackage (
+    { makePythonHook }:
+    makePythonHook {
+      name = "python-imports-check-hook.sh";
+      substitutions = {
+        pythonCheckInterpreter = python.interpreter;
+        pythonSitePackages = python.sitePackages;
+
+      };
+    } ../development/interpreters/python/hooks/python-imports-check-hook.sh
+  ) { };
+
+  pythonNamespacesHook = callPackage (
+    { makePythonHook, buildPackages }:
+    makePythonHook {
+      name = "python-namespaces-hook.sh";
+      substitutions = {
+        pythonSitePackages = python.sitePackages;
+
+        inherit (buildPackages) findutils;
+      };
+    } ../development/interpreters/python/hooks/python-namespaces-hook.sh
+  ) { };
+
+  pythonOutputDistHook = callPackage (
+    { makePythonHook }:
+    makePythonHook {
+      name = "python-output-dist-hook";
+    } ../development/interpreters/python/hooks/python-output-dist-hook.sh
+  ) { };
+
+  pythonRecompileBytecodeHook = callPackage (
+    { makePythonHook }:
+    makePythonHook {
+      name = "python-recompile-bytecode-hook";
+      substitutions = {
+        pythonInterpreter = python.interpreter;
+        pythonSitePackages = python.sitePackages;
+
+        compileArgs = lib.concatStringsSep " " (
+          [
+            "-q"
+            "-f"
+            "-i -"
+          ]
+          ++ lib.optionals isPy3k [ "-j $NIX_BUILD_CORES" ]
+        );
+        bytecodeName = if isPy3k then "__pycache__" else "*.pyc";
+      };
+    } ../development/interpreters/python/hooks/python-recompile-bytecode-hook.sh
+  ) { };
+
+  pythonRelaxDepsHook = callPackage (
+    { makePythonHook, wheel }:
+    makePythonHook {
+      name = "python-relax-deps-hook";
+      substitutions = {
+        inherit wheel;
+        pythonInterpreter = python.interpreter;
+        pythonSitePackages = python.sitePackages;
+
+      };
+    } ../development/interpreters/python/hooks/python-relax-deps-hook.sh
+  ) { };
+
+  pythonRemoveBinBytecodeHook = callPackage (
+    { makePythonHook }:
+    makePythonHook {
+      name = "python-remove-bin-bytecode-hook";
+    } ../development/interpreters/python/hooks/python-remove-bin-bytecode-hook.sh
+  ) { };
+
+  pythonRemoveTestsDirHook = callPackage (
+    { makePythonHook }:
+    makePythonHook {
+      name = "python-remove-tests-dir-hook";
+      substitutions = {
+        pythonSitePackages = python.sitePackages;
+
+      };
+    } ../development/interpreters/python/hooks/python-remove-tests-dir-hook.sh
+  ) { };
+
+  pythonRuntimeDepsCheckHook = callPackage (
+    { makePythonHook, packaging }:
+    makePythonHook {
+      name = "python-runtime-deps-check-hook.sh";
+      propagatedBuildInputs = [ packaging ];
+      substitutions = {
+        pythonInterpreter = python.interpreter;
+        pythonSitePackages = python.sitePackages;
+
+        hook = ../development/interpreters/python/hooks/python-runtime-deps-check-hook.py;
+      };
+    } ../development/interpreters/python/hooks/python-runtime-deps-check-hook.sh
+  ) { };
+
+  setuptoolsBuildHook = callPackage (
+    {
+      makePythonHook,
+      setuptools,
+      wheel,
+    }:
+    makePythonHook {
+      name = "setuptools-build-hook";
+      propagatedBuildInputs = [
+        setuptools
+        wheel
+      ];
+      substitutions = {
+        pythonInterpreter = python.interpreter;
+        setuppy = ../development/interpreters/python/run_setup.py;
+        # python2.pkgs.setuptools does not support parallelism
+        setuptools_has_parallel = setuptools != null && lib.versionAtLeast setuptools.version "69";
+      };
+    } ../development/interpreters/python/hooks/setuptools-build-hook.sh
+  ) { };
+
+  stestrCheckHook = callPackage (
+    { makePythonHook }:
+    makePythonHook {
+      name = "stestr-check-hook";
+      propagatedBuildInputs = [ stestr ];
+      substitutions = {
+        pythonCheckInterpreter = python.interpreter;
+      };
+    } ../development/interpreters/python/hooks/stestr-check-hook.sh
+  ) { };
+
+  unittestCheckHook = callPackage (
+    { makePythonHook }:
+    makePythonHook {
+      name = "unittest-check-hook";
+      substitutions = {
+        pythonCheckInterpreter = python.interpreter;
+      };
+    } ../development/interpreters/python/hooks/unittest-check-hook.sh
+  ) { };
+
+  venvShellHook = disabledIf (!isPy3k) (
+    callPackage (
+      { makePythonHook, ensureNewerSourcesForZipFilesHook }:
+      makePythonHook {
+        name = "venv-shell-hook";
+        propagatedBuildInputs = [ ensureNewerSourcesForZipFilesHook ];
+        substitutions = {
+          pythonInterpreter = python.interpreter;
+        };
+      } ../development/interpreters/python/hooks/venv-shell-hook.sh
+    ) { }
+  );
+
+  wheelUnpackHook = callPackage (
+    { makePythonHook, wheel }:
+    makePythonHook {
+      name = "wheel-unpack-hook.sh";
+      propagatedBuildInputs = [ wheel ];
+    } ../development/interpreters/python/hooks/wheel-unpack-hook.sh
+  ) { };
+
+  wrapPython = callPackage ../development/interpreters/python/wrap-python.nix { };
+
+  sphinxHook = callPackage (
+    { makePythonHook, installShellFiles }:
+    makePythonHook {
+      name = "python${python.pythonVersion}-sphinx-hook";
+      propagatedBuildInputs = [
+        python.pythonOnBuildForHost.pkgs.sphinx
+        installShellFiles
+      ];
+      substitutions = {
+        sphinxBuild = "${python.pythonOnBuildForHost.pkgs.sphinx}/bin/sphinx-build";
+      };
+    } ../development/interpreters/python/hooks/sphinx-hook.sh
+  ) { };
+
   bootstrap = lib.recurseIntoAttrs {
     flit-core = toPythonModule (callPackage ../development/python-modules/bootstrap/flit-core { });
     installer = toPythonModule (
