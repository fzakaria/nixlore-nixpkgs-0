From: "Fabian Affolter" <mail@fabian-affolter.ch>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/4] python3Packages.pythonRelaxBuildSystemHook: init
Date: Wed, 18 Nov 2026 19:52:03 +0000
Message-ID: <590048.patch.0f73c6fd99f4@nixpkgs.nixlore.dev>
In-Reply-To: <590048@nixpkgs.nixlore.dev>
References: <590048@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/590048/commits/0f73c6fd99f471f7a0a692c8657c8f2c9549a611
X-GitHub-Login: fabaff
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

doc/python: add pythonRelaxBuildSystemHook
---
 doc/languages-frameworks/python.section.md    | 56 ++++++++++++++--
 doc/redirects.json                            |  3 +
 .../interpreters/python/hooks/default.nix     | 15 +++++
 .../hooks/python-relax-build-system-hook.py   | 64 +++++++++++++++++++
 .../hooks/python-relax-build-system-hook.sh   | 54 ++++++++++++++++
 .../python/mk-python-derivation.nix           |  9 +++
 6 files changed, 196 insertions(+), 5 deletions(-)
 create mode 100644 pkgs/development/interpreters/python/hooks/python-relax-build-system-hook.py
 create mode 100644 pkgs/development/interpreters/python/hooks/python-relax-build-system-hook.sh

diff --git a/doc/languages-frameworks/python.section.md b/doc/languages-frameworks/python.section.md
index 227d07b9de38..42c53999bbb2 100644
--- a/doc/languages-frameworks/python.section.md
+++ b/doc/languages-frameworks/python.section.md
@@ -652,6 +652,8 @@ are used in [`buildPythonPackage`](#buildpythonpackage-function).
 - `pytestCheckHook` to run tests with `pytest`. See [example usage](#using-pytestcheckhook).
 - `pythonCatchConflictsHook` to fail if the package depends on two different versions of the same dependency.
 - `pythonImportsCheckHook` to check whether importing the listed modules works.
+- `pythonRelaxBuildSystemHook` will relax Python build dependency restrictions for the package.
+  See [example usage](#using-pythonrelaxbuildsystemhook).
 - `pythonRelaxDepsHook` will relax Python dependencies restrictions for the package.
   See [example usage](#using-pythonrelaxdepshook).
 - `pythonRemoveBinBytecode` to remove bytecode from the `/bin` folder.
@@ -1542,6 +1544,54 @@ However, this is done in its own phase, and not dependent on whether [`doCheck =
 This can also be useful in verifying that the package doesn't assume commonly
 present packages (e.g. `setuptools`).
 
+#### Using pythonRelaxBuildSystemHook {#using-pythonrelaxbuildsystemhook}
+
+Upstream projects often specify version ranges for build system dependencies
+in their `pyproject.toml` under `[build-system].requires`. When the version
+of a build tool provided by Nixpkgs is outside the declared range, the build
+fails. `pythonRelaxBuildSystemHook` resolves this by modifying `pyproject.toml`
+before the build to strip or remove those version constraints.
+
+For example, given the following `pyproject.toml`:
+
+```toml
+[build-system]
+requires = ["setuptools>=81,<84", "wheel>=0.48"]
+build-backend = "setuptools.build_meta"
+```
+
+we can do:
+
+```nix
+{
+  pythonRelaxBuildSystem = [ "setuptools" ];
+}
+```
+
+which would result in:
+
+```toml
+[build-system]
+requires = ["setuptools", "wheel>=0.48"]
+build-backend = "setuptools.build_meta"
+```
+
+To relax all build requirements at once, pass `true`:
+
+```nix
+{ pythonRelaxBuildSystem = true; }
+```
+
+To remove a build requirement entirely, use `pythonRemoveBuildSystem`:
+
+```nix
+{ pythonRemoveBuildSystem = [ "wheel" ]; }
+```
+
+Both `buildPythonPackage` and `buildPythonApplication` will automatically add
+`pythonRelaxBuildSystemsHook` when either `pythonRelaxBuildSystem` or
+`pythonRemoveBuildSystem` is specified. This hook only affects `pyproject.toml`.
+
 #### Using pythonRelaxDepsHook {#using-pythonrelaxdepshook}
 
 It is common for upstream to specify a range of versions for its package
@@ -1607,11 +1657,6 @@ Keep in mind that while the examples above are done with `requirements.txt`,
 `pythonRelaxDepsHook` works by modifying the resulting wheel file, so it should
 work with any of the [existing hooks](#setup-hooks).
 
-The `pythonRelaxDepsHook` has no effect on build time dependencies, such as
-those specified in `build-system`. If a package requires incompatible build
-time dependencies, they should be removed in `postPatch` through
-`substituteInPlace` or similar.
-
 For ease of use, both `buildPythonPackage` and `buildPythonApplication` will
 automatically add `pythonRelaxDepsHook` if either `pythonRelaxDeps` or
 `pythonRemoveDeps` is specified.
@@ -2247,6 +2292,7 @@ The following rules are desired to be respected:
   without running into duplicate module name conflicts.
   Python applications may instead use `python3Packages.overrideScope`
   to [override Python packages](#overriding-python-packages) and their versions for the whole Python package set.
+* The version restrictions of `build-system` can be relaxed by [`pythonRelaxBuildSystemHook`](#using-pythonrelaxbuildsystemhook).
 * The version restrictions of `dependencies` can be relaxed by [`pythonRelaxDepsHook`](#using-pythonrelaxdepshook).
 * Make sure the tests are enabled using for example [`pytestCheckHook`](#using-pytestcheckhook) and, in the case of
   libraries, are passing for all interpreters. If certain tests fail they can be
diff --git a/doc/redirects.json b/doc/redirects.json
index 84a24e4d9aae..0f21de81bde7 100644
--- a/doc/redirects.json
+++ b/doc/redirects.json
@@ -1068,6 +1068,9 @@
   "typst-package-scope-and-usage": [
     "index.html#typst-package-scope-and-usage"
   ],
+  "using-pythonrelaxbuildsystemhook": [
+    "index.html#using-pythonrelaxbuildsystemhook"
+  ],
   "using-tclrequirescheck": [
     "index.html#using-tclrequirescheck"
   ],
diff --git a/pkgs/development/interpreters/python/hooks/default.nix b/pkgs/development/interpreters/python/hooks/default.nix
index afe3f132ac64..95cc505aa4da 100644
--- a/pkgs/development/interpreters/python/hooks/default.nix
+++ b/pkgs/development/interpreters/python/hooks/default.nix
@@ -414,6 +414,21 @@ in
     } ./python-recompile-bytecode-hook.sh
   ) { };
 
+  pythonRelaxBuildSystemHook = callPackage (
+    { makePythonHook }:
+    makePythonHook {
+      name = "python-relax-build-system-hook";
+      substitutions = {
+        pythonInterpreter =
+          (pythonOnBuildForHost.withPackages (ps: [
+            ps.packaging
+            ps.tomlkit
+          ])).interpreter;
+        script = ./python-relax-build-system-hook.py;
+      };
+    } ./python-relax-build-system-hook.sh
+  ) { };
+
   pythonRelaxDepsHook = callPackage (
     { makePythonHook, wheel }:
     makePythonHook {
diff --git a/pkgs/development/interpreters/python/hooks/python-relax-build-system-hook.py b/pkgs/development/interpreters/python/hooks/python-relax-build-system-hook.py
new file mode 100644
index 000000000000..6c6b6681ecb7
--- /dev/null
+++ b/pkgs/development/interpreters/python/hooks/python-relax-build-system-hook.py
@@ -0,0 +1,64 @@
+"""Helper to relax or remove build-system requirements in pyproject.toml."""
+
+import sys
+from packaging.requirements import Requirement
+from packaging.utils import canonicalize_name
+from tomlkit import dump, load
+
+
+relax_all = False
+relax_packages: set[str] = set()
+remove_packages: set[str] = set()
+
+input = 1
+while input < len(sys.argv):
+    arg = sys.argv[input]
+    if arg == "--relax-all":
+        relax_all = True
+    elif arg == "--relax" and input + 1 < len(sys.argv):
+        relax_packages.add(canonicalize_name(sys.argv[input + 1]))
+        input += 1
+    elif arg == "--remove" and input + 1 < len(sys.argv):
+        remove_packages.add(canonicalize_name(sys.argv[input + 1]))
+        input += 1
+    input += 1
+
+try:
+    with open("pyproject.toml") as file_toml:
+        pyproject = load(file_toml)
+except FileNotFoundError:
+    print("pythonRelaxBuildSystemHook: pyproject.toml not found, skipping")
+    sys.exit(0)
+
+if "requires" not in pyproject.get("build-system", {}):
+    print(
+        "pythonRelaxBuildSystemHook: no [build-system].requires in pyproject.toml, skipping"
+    )
+    sys.exit(0)
+
+new_requires = []
+
+for requires_str in pyproject["build-system"]["requires"]:
+    requires = Requirement(requires_str)
+    normalized = canonicalize_name(requires.name)
+
+    if normalized in remove_packages:
+        print(
+            f"pythonRelaxBuildSystemHook: removing build requirement: {requires_str!r}"
+        )
+    elif relax_all or normalized in relax_packages:
+        extras = f"[{','.join(sorted(requires.extras))}]" if requires.extras else ""
+        marker = f" ; {requires.marker}" if requires.marker else ""
+        new_req = f"{requires.name}{extras}{marker}"
+        if requires.specifier:
+            print(
+                f"pythonRelaxBuildSystemHook: relaxing build requirement: {requires_str!r} -> {new_req!r}"
+            )
+        new_requires.append(new_req)
+    else:
+        new_requires.append(requires_str)
+
+pyproject["build-system"]["requires"] = new_requires
+
+with open("pyproject.toml", "w") as file_toml:
+    dump(pyproject, file_toml)
diff --git a/pkgs/development/interpreters/python/hooks/python-relax-build-system-hook.sh b/pkgs/development/interpreters/python/hooks/python-relax-build-system-hook.sh
new file mode 100644
index 000000000000..fddb56ba4617
--- /dev/null
+++ b/pkgs/development/interpreters/python/hooks/python-relax-build-system-hook.sh
@@ -0,0 +1,54 @@
+# shellcheck shell=bash
+
+# Setup hook that relaxes or removes version constraints from Python build
+# system requirements declared in pyproject.toml [build-system].requires.
+#
+# Example usage in a derivation:
+#
+#   { ..., python3Packages, ... }:
+#
+#   python3Packages.buildPythonPackage {
+#     ...
+#     # Relax specific build requirements (strips version constraints):
+#     # e.g., uv_build>=0.9.20,<0.10.0 -> uv_build
+#     pythonRelaxBuildSystem = [ "uv_build" ];
+#     # Relax all build requirement version constraints:
+#     pythonRelaxBuildSystem = true;
+#     # Remove specific build requirements entirely:
+#     pythonRemoveBuildSystem = [ "wheel" ];
+#     ...
+#   }
+#
+# This hook modifies pyproject.toml.
+
+echo "Sourcing python-relax-build-system-hook.sh"
+
+pythonRelaxBuildSystemHook() {
+    local -a args=()
+
+    if [[ -z "${pythonRelaxBuildSystem[*]-}" ]] || [[ "${pythonRelaxBuildSystem}" == 0 ]]; then
+        :
+    elif [[ "${pythonRelaxBuildSystem}" == 1 ]]; then
+        args+=(--relax-all)
+    else
+        # shellcheck disable=SC2048
+        for dep in ${pythonRelaxBuildSystem[*]}; do
+            args+=(--relax "$dep")
+        done
+    fi
+
+    if [[ -n "${pythonRemoveBuildSystem[*]-}" ]] && [[ "${pythonRemoveBuildSystem}" != 0 ]]; then
+        # shellcheck disable=SC2048
+        for dep in ${pythonRemoveBuildSystem[*]-}; do
+            args+=(--remove "$dep")
+        done
+    fi
+
+    if [[ ${#args[@]} -eq 0 ]]; then
+        return
+    fi
+
+    @pythonInterpreter@ "@script@" "${args[@]}"
+}
+
+preBuild+=" pythonRelaxBuildSystemHook"
diff --git a/pkgs/development/interpreters/python/mk-python-derivation.nix b/pkgs/development/interpreters/python/mk-python-derivation.nix
index 595e75f9dbec..b4d395ec1123 100644
--- a/pkgs/development/interpreters/python/mk-python-derivation.nix
+++ b/pkgs/development/interpreters/python/mk-python-derivation.nix
@@ -21,6 +21,7 @@
   pythonMetadataCheckHook,
   pythonNamespacesHook,
   pythonOutputDistHook,
+  pythonRelaxBuildSystemHook,
   pythonRelaxDepsHook,
   pythonRemoveBinBytecodeHook,
   pythonRemoveTestsDirHook,
@@ -315,6 +316,14 @@ lib.extendMkDerivation {
         #
         pythonCatchConflictsHook
       ]
+      ++
+        optionals
+          (
+            finalAttrs.pythonRelaxBuildSystem or [ ] != [ ] || finalAttrs.pythonRemoveBuildSystem or [ ] != [ ]
+          )
+          [
+            pythonRelaxBuildSystemHook
+          ]
       ++
         optionals (finalAttrs.pythonRelaxDeps or [ ] != [ ] || finalAttrs.pythonRemoveDeps or [ ] != [ ])
           [
