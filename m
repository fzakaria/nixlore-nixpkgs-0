From: "Ihar Hrachyshka" <ihar.hrachyshka@gmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 11/48] python3.withPackages: splice environments for cross compilation
Date: Mon, 12 Oct 2026 05:03:12 +0000
Message-ID: <573073.patch.e1ab257b8138@nixpkgs.nixlore.dev>
In-Reply-To: <573073@nixpkgs.nixlore.dev>
References: <573073@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/573073/commits/e1ab257b81383515a47a9d798246fe229de174d7
X-GitHub-Login: booxter
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Fixes #305858

Assisted-by: Codex, GPT-6.1-Sol medium
---
 .../interpreters/python/passthrufun.nix       |  5 +-
 .../python/python-packages-base.nix           |  1 +
 .../development/interpreters/python/tests.nix | 59 ++++++++++++++++++-
 .../interpreters/python/with-packages.nix     | 52 +++++++++++++++-
 4 files changed, 112 insertions(+), 5 deletions(-)

diff --git a/pkgs/development/interpreters/python/passthrufun.nix b/pkgs/development/interpreters/python/passthrufun.nix
index 005ba62ba742..c0884d088b0c 100644
--- a/pkgs/development/interpreters/python/passthrufun.nix
+++ b/pkgs/development/interpreters/python/passthrufun.nix
@@ -121,7 +121,10 @@ rec {
     python = self;
     inherit (pythonPackages) requiredPythonModules;
   };
-  withPackages = import ./with-packages.nix { inherit buildEnv pythonPackages; };
+  withPackages = import ./with-packages.nix {
+    inherit lib buildEnv pythonPackages;
+    python = self;
+  };
   pkgs = pythonPackages;
   interpreter = "${self}/bin/${executable}";
   inherit
diff --git a/pkgs/development/interpreters/python/python-packages-base.nix b/pkgs/development/interpreters/python/python-packages-base.nix
index ad335a1c0ac8..3b62bebc7add 100644
--- a/pkgs/development/interpreters/python/python-packages-base.nix
+++ b/pkgs/development/interpreters/python/python-packages-base.nix
@@ -226,6 +226,7 @@ in
   python = toPythonModule python // {
     pkgs = self;
     withPackages = import ./with-packages.nix {
+      inherit lib python;
       inherit (python) buildEnv;
       pythonPackages = self;
     };
diff --git a/pkgs/development/interpreters/python/tests.nix b/pkgs/development/interpreters/python/tests.nix
index 97bf9cf89b03..df44bc9ea63b 100644
--- a/pkgs/development/interpreters/python/tests.nix
+++ b/pkgs/development/interpreters/python/tests.nix
@@ -381,8 +381,65 @@ let
       '';
     };
 
+  crossTests =
+    let
+      debugPython = python.override {
+        enableDebug = true;
+        self = debugPython;
+      };
+
+      testEnvironment =
+        {
+          name,
+          interpreter ? python,
+          selectOutput ? lib.id,
+          expectDebug ? false,
+        }:
+        runCommand "${python.name}-${name}"
+          {
+            nativeBuildInputs = [ (selectOutput (interpreter.withPackages (ps: [ ps.cffi ]))) ];
+          }
+          ''
+            # Both the interpreter and the compiled extension must run on the build platform.
+            python - <<'PY'
+            import cffi
+            import _cffi_backend
+            import sysconfig
+
+            assert bool(sysconfig.get_config_var("Py_DEBUG")) == ${if expectDebug then "True" else "False"}
+            PY
+
+            touch "$out"
+          '';
+    in
+    {
+      with-packages-native = testEnvironment {
+        name = "with-packages-native";
+      };
+
+      with-packages-native-package-set = testEnvironment {
+        name = "with-packages-native-package-set";
+        interpreter = python.pkgs.python;
+      };
+
+      with-packages-native-output = testEnvironment {
+        name = "with-packages-native-output";
+        selectOutput = env: env.out;
+      };
+
+      with-packages-native-debug = testEnvironment {
+        name = "with-packages-native-debug";
+        interpreter = debugPython;
+        expectDebug = true;
+      };
+    };
+
 in
-overrideTests
+# The debug interpreter test requires CPython's enableDebug and Py_DEBUG.
+lib.optionalAttrs (
+  stdenv.hostPlatform != stdenv.buildPlatform && python.implementation == "cpython"
+) crossTests
+// overrideTests
 // editableTests
 // environmentTests
 // integrationTests
diff --git a/pkgs/development/interpreters/python/with-packages.nix b/pkgs/development/interpreters/python/with-packages.nix
index cd745ef5a3d0..f08b802ab81c 100644
--- a/pkgs/development/interpreters/python/with-packages.nix
+++ b/pkgs/development/interpreters/python/with-packages.nix
@@ -1,7 +1,53 @@
-{ buildEnv, pythonPackages }:
+{
+  lib,
+  python,
+  buildEnv,
+  pythonPackages,
+}:
+
+let
+  inherit (python.stdenv) buildPlatform hostPlatform targetPlatform;
+
+  # Keep platform variants in sync, including after chained overrides.
+  spliceEnvs =
+    envs:
+    let
+      hostEnv = envs.hostTarget;
+
+      updateEnvs = updateEnv: spliceEnvs (lib.mapAttrs (_: variant: updateEnv variant) envs);
+
+      overrideMethods = {
+        override = lib.mirrorFunctionArgs hostEnv.override (
+          overrides: updateEnvs (variant: variant.override overrides)
+        );
+
+        overrideDerivation = overrides: updateEnvs (variant: variant.overrideDerivation overrides);
+      }
+      # overrideDerivation returns a raw derivation without overrideAttrs.
+      // lib.optionalAttrs (hostEnv ? overrideAttrs) {
+        overrideAttrs = overrides: updateEnvs (variant: variant.overrideAttrs overrides);
+      };
+    in
+    # Attach the methods and splices to every output, including .out.
+    lib.extendDerivation true (overrideMethods // { __spliced = envs; }) hostEnv;
+in
 
 f:
 let
-  packages = f pythonPackages;
+  env = buildEnv.override { extraLibs = f pythonPackages; };
 in
-buildEnv.override { extraLibs = packages; }
+# Keep native scope overrides by using this package set directly.
+if buildPlatform == hostPlatform && hostPlatform == targetPlatform then
+  env
+else
+  spliceEnvs (
+    lib.mapAttrs (_: variant: variant.withPackages f) {
+      buildBuild = python.pythonOnBuildForBuild;
+      buildHost = python.pythonOnBuildForHost;
+      buildTarget = python.pythonOnBuildForTarget;
+      hostHost = python.pythonOnHostForHost;
+    }
+    // {
+      hostTarget = env;
+    }
+  )
