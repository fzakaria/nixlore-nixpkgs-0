From: "Guilhem Saurel" <guilhem.saurel@laas.fr>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/7] pypaMetadataHook: init
Date: Sun, 10 May 2026 00:21:59 +0000
Message-ID: <518530.patch.939fd5542905@nixpkgs.nixlore.dev>
In-Reply-To: <518530@nixpkgs.nixlore.dev>
References: <518530@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/518530/commits/939fd5542905d2473be7fd78162c4101b705eb4a
X-GitHub-Login: nim65s
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 .../interpreters/python/hooks/default.nix     | 12 +++++++
 .../python/hooks/generate-metadata.py         | 34 +++++++++++++++++++
 .../python/hooks/pypa-metadata-hook.sh        | 14 ++++++++
 .../python/mk-python-derivation.nix           | 16 +++++++--
 4 files changed, 73 insertions(+), 3 deletions(-)
 create mode 100644 pkgs/development/interpreters/python/hooks/generate-metadata.py
 create mode 100644 pkgs/development/interpreters/python/hooks/pypa-metadata-hook.sh

diff --git a/pkgs/development/interpreters/python/hooks/default.nix b/pkgs/development/interpreters/python/hooks/default.nix
index 1006172c9945..14da26bc6801 100644
--- a/pkgs/development/interpreters/python/hooks/default.nix
+++ b/pkgs/development/interpreters/python/hooks/default.nix
@@ -143,6 +143,18 @@ in
         inherit (pythonOnBuildForHost.pkgs) installer;
       };
 
+  pypaMetadataHook = callPackage (
+    { makePythonHook, pyproject-metadata }:
+    makePythonHook {
+      name = "pypa-metadata-hook";
+      propagatedBuildInputs = [ pyproject-metadata ];
+      substitutions = {
+        inherit pythonInterpreter pythonSitePackages;
+        generateMetadata = ./generate-metadata.py;
+      };
+    } ./pypa-metadata-hook.sh
+  ) { };
+
   pytestCheckHook = callPackage (
     {
       makePythonHook,
diff --git a/pkgs/development/interpreters/python/hooks/generate-metadata.py b/pkgs/development/interpreters/python/hooks/generate-metadata.py
new file mode 100644
index 000000000000..e72e8e233260
--- /dev/null
+++ b/pkgs/development/interpreters/python/hooks/generate-metadata.py
@@ -0,0 +1,34 @@
+#!/usr/bin/env python3
+"""
+Generate PEP 643 metadata from PEP 621 pyproject.toml
+
+ref. https://packaging.python.org/en/latest/specifications/recording-installed-packages/
+"""
+
+from argparse import ArgumentParser
+from pathlib import Path
+from tomllib import load
+
+from pyproject_metadata import StandardMetadata
+
+
+parser = ArgumentParser()
+parser.add_argument("pyproject", type=Path, help="Path to source pyproject.toml")
+parser.add_argument("site_packages", type=Path, help="Path to $out/$pythonSitePackages")
+
+
+def generate_metadata(pyproject: Path, site_packages: Path):
+    with pyproject.open("rb") as f:
+        metadata = StandardMetadata.from_pyproject(load(f))
+
+    dist = f"{metadata.name.replace('-', '_')}-{metadata.version}"
+    dist_info = site_packages / f"{dist}.dist-info"
+    dist_info.mkdir(parents=True)
+
+    with (dist_info / "METADATA").open("w") as f:
+        print(metadata.as_rfc822(), file=f)
+
+
+if __name__ == "__main__":
+    args = parser.parse_args()
+    generate_metadata(args.pyproject, args.site_packages)
diff --git a/pkgs/development/interpreters/python/hooks/pypa-metadata-hook.sh b/pkgs/development/interpreters/python/hooks/pypa-metadata-hook.sh
new file mode 100644
index 000000000000..caaffb3aa266
--- /dev/null
+++ b/pkgs/development/interpreters/python/hooks/pypa-metadata-hook.sh
@@ -0,0 +1,14 @@
+# Setup hook to generate PyPA metadata
+# shellcheck shell=bash
+
+echo "Sourcing pypa-metadata-hook"
+
+pypaMetadataPhase() {
+  echo "Generate dist-info metadata"
+  @pythonInterpreter@ @generateMetadata@ $src/pyproject.toml $out/@pythonSitePackages@
+}
+
+if [ -z "${dontUsePypaMetadata-}" ]; then
+    echo "Using pypaMetadataPhase"
+    appendToVar preInstallPhases pypaMetadataPhase
+fi
diff --git a/pkgs/development/interpreters/python/mk-python-derivation.nix b/pkgs/development/interpreters/python/mk-python-derivation.nix
index 5f4ac7b84645..d644e2849289 100644
--- a/pkgs/development/interpreters/python/mk-python-derivation.nix
+++ b/pkgs/development/interpreters/python/mk-python-derivation.nix
@@ -16,6 +16,7 @@
   setuptools,
   pypaBuildHook,
   pypaInstallHook,
+  pypaMetadataHook,
   pythonCatchConflictsHook,
   pythonImportsCheckHook,
   pythonNamespacesHook,
@@ -193,6 +194,10 @@ lib.extendMkDerivation {
       # "other" : Provide your own buildPhase and installPhase.
       format ? null,
 
+      # Generate and install PEP 643 metadata from ``pyproject.toml``
+      # without using pypa build or install phases.
+      pypaMetadataOnly ? false,
+
       meta ? { },
 
       doCheck ? true,
@@ -224,7 +229,7 @@ lib.extendMkDerivation {
         else
           throw "${name} does not configure a `format`. To build with setuptools as before, set `pyproject = true` and `build-system = [ setuptools ]`.";
 
-      withDistOutput = withDistOutput' format';
+      withDistOutput = withDistOutput' format' && !pypaMetadataOnly;
 
       validatePythonMatches =
         let
@@ -323,10 +328,13 @@ lib.extendMkDerivation {
       ++ optionals (hasSuffix "zip" (finalAttrs.src.name or "")) [
         unzip
       ]
+      ++ optionals pypaMetadataOnly [
+        pypaMetadataHook
+      ]
       ++ optionals (format' == "setuptools") [
         setuptoolsBuildHook
       ]
-      ++ optionals (format' == "pyproject") [
+      ++ optionals (format' == "pyproject" && !pypaMetadataOnly) [
         (
           if isBootstrapPackage then
             pypaBuildHook.override {
@@ -336,6 +344,8 @@ lib.extendMkDerivation {
           else
             pypaBuildHook
         )
+      ]
+      ++ optionals (format' == "pyproject") [
         runtimeDepsCheckHook
       ]
       ++ optionals (format' == "wheel") [
@@ -347,7 +357,7 @@ lib.extendMkDerivation {
         eggBuildHook
         eggInstallHook
       ]
-      ++ optionals (format' != "other") [
+      ++ optionals (format' != "other" && !pypaMetadataOnly) [
         (
           if isBootstrapInstallPackage then
             pypaInstallHook.override {
