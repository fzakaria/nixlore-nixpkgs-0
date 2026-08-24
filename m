From: "Minijackson" <minijackson@riseup.net>
To: nixpkgs@nixlore.dev
Subject: [PATCH 5/6] netbox: add pkg test that base requirements are satisfied
Date: Mon, 24 Aug 2026 18:00:54 +0000
Message-ID: <556140.patch.5e24be15cb17@nixpkgs.nixlore.dev>
In-Reply-To: <556140@nixpkgs.nixlore.dev>
References: <556140@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/556140/commits/5e24be15cb17706f6ed698bcf8f2f296e92a38e1
X-GitHub-Login: minijackson
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

The test doesn't necessarily have to pass, but at least we have a way of
knowing when we don't respect upstream's dependencies requirements.
---
 pkgs/by-name/ne/netbox/package.nix            | 18 +++++
 .../ne/netbox/test-netbox-requirements.py     | 81 +++++++++++++++++++
 2 files changed, 99 insertions(+)
 create mode 100644 pkgs/by-name/ne/netbox/test-netbox-requirements.py

diff --git a/pkgs/by-name/ne/netbox/package.nix b/pkgs/by-name/ne/netbox/package.nix
index 14c01ff4dc22..ef87de172a6e 100644
--- a/pkgs/by-name/ne/netbox/package.nix
+++ b/pkgs/by-name/ne/netbox/package.nix
@@ -6,6 +6,8 @@
   plugins ? _ps: [ ],
   nixosTests,
   nix-update-script,
+  runCommand,
+  writers,
 }:
 let
   py = python3.override {
@@ -121,6 +123,22 @@ py.pkgs.buildPythonApplication (finalAttrs: {
     inherit (py.pkgs) gunicorn;
     tests = {
       inherit (nixosTests) netbox;
+      satisfiesBaseRequirements =
+        runCommand "test-netbox-satisfies-base-requirements"
+          {
+            nativeBuildInputs = [
+              (writers.writePython3Bin "test-netbox-requirements" {
+                libraries = finalAttrs.passthru.dependencies ++ [
+                  py.pkgs.packaging
+                  finalAttrs.passthru.gunicorn
+                ];
+              } (builtins.readFile ./test-netbox-requirements.py))
+            ];
+          }
+          ''
+            test-netbox-requirements ${finalAttrs.src}/base_requirements.txt
+            touch $out
+          '';
     };
     updateScript = nix-update-script { };
     plugins = lib.recurseIntoAttrs (
diff --git a/pkgs/by-name/ne/netbox/test-netbox-requirements.py b/pkgs/by-name/ne/netbox/test-netbox-requirements.py
new file mode 100644
index 000000000000..c4b7e92cb883
--- /dev/null
+++ b/pkgs/by-name/ne/netbox/test-netbox-requirements.py
@@ -0,0 +1,81 @@
+"""
+Inspired by runtimeDependenciesHook, test that all dependencies specified
+in base_requirements.txt are available in the Python environment.
+"""
+
+import importlib.metadata
+import re
+import sys
+from argparse import ArgumentParser
+from pathlib import Path
+
+from packaging.requirements import Requirement
+
+argparser = ArgumentParser()
+argparser.add_argument(
+    "base_requirements", help="Path to the base_requirements.txt file"
+)
+
+
+def error(msg: str) -> None:
+    print(f"  - {msg}", file=sys.stderr)
+
+
+def normalize_name(name: str) -> str:
+    """
+    Normalize package names according to PEP503
+    """
+    return re.sub(r"[-_.]+", "-", name).lower()
+
+
+def test_requirement(requirement: Requirement) -> bool:
+    """
+    Given a requirement specification, tests whether the dependency can
+    be resolved in the local environment, and whether it satisfies the
+    specified version constraints.
+    """
+    if requirement.marker and not requirement.marker.evaluate():
+        # ignore requirements with incompatible markers
+        return True
+
+    package_name = normalize_name(requirement.name)
+
+    try:
+        package = importlib.metadata.distribution(requirement.name)
+    except importlib.metadata.PackageNotFoundError:
+        error(f"{package_name} not installed")
+        return False
+
+    # Allow prereleases, to give to give us some wiggle-room
+    requirement.specifier.prereleases = True
+
+    if requirement.specifier and package.version not in requirement.specifier:
+        error(
+            f"{package_name}{requirement.specifier} not satisfied "
+            f"by version {package.version}"
+        )
+        return False
+
+    return True
+
+
+def get_requirements(base_requirements: Path) -> list[Requirement]:
+    return [
+        Requirement(requirement.strip())
+        for requirement in base_requirements.read_text().splitlines()
+        if requirement.strip() != ""
+        and not requirement.startswith("#")
+        # Documentation building
+        and not requirement.startswith(("mkdocs", "zensical"))
+    ]
+
+
+if __name__ == "__main__":
+    args = argparser.parse_args()
+
+    requirements = get_requirements(Path(args.base_requirements))
+
+    tests = [test_requirement(requirement) for requirement in requirements]
+
+    if not all(tests):
+        sys.exit(1)
