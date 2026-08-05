From: "Martin Weinelt" <hexa@darmstadt.ccc.de>
To: nixpkgs@nixlore.dev
Subject: [PATCH 001/100] home-assistant: fix ruff lint in helper scripts
Date: Wed, 05 Aug 2026 17:37:07 +0000
Message-ID: <549606.patch.fa55389a16c4@nixpkgs.nixlore.dev>
In-Reply-To: <549606@nixpkgs.nixlore.dev>
References: <549606@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/549606/commits/fa55389a16c4f488eddcf189e6bf5fb4f31c9e1c
X-GitHub-Login: mweinelt
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 .../update-component-packages.py              | 101 ++++++++++--------
 pkgs/servers/home-assistant/update.py         |  24 ++---
 2 files changed, 69 insertions(+), 56 deletions(-)

diff --git a/pkgs/servers/home-assistant/update-component-packages.py b/pkgs/servers/home-assistant/update-component-packages.py
index 784f4e16d55d..298d7f8ee9ca 100755
--- a/pkgs/servers/home-assistant/update-component-packages.py
+++ b/pkgs/servers/home-assistant/update-component-packages.py
@@ -25,7 +25,7 @@ import tarfile
 import tempfile
 from functools import reduce
 from io import BytesIO
-from typing import Any, Dict, List, Optional, Set
+from typing import Any
 from urllib.request import urlopen
 
 from packaging import version as Version
@@ -59,9 +59,7 @@ PKG_PREFERENCES = {
 # Some dependencies are loaded dynamically at runtime, and are not
 # mentioned in the manifest files.
 EXTRA_COMPONENT_DEPS = {
-    "conversation": [
-        "intent"
-    ],
+    "conversation": ["intent"],
     "default_config": [
         "backup",
     ],
@@ -81,13 +79,9 @@ OUR_VERSION_IS_NEWER_THAN = {
 }
 
 
-
-def run_sync(cmd: List[str]) -> None:
+def run_sync(cmd: list[str]) -> None:
     print(f"$ {' '.join(cmd)}")
-    process = subprocess.run(cmd)
-
-    if process.returncode != 0:
-        sys.exit(1)
+    subprocess.run(cmd, check=True)
 
 
 def get_version() -> str:
@@ -102,10 +96,13 @@ def parse_components(version: str = "master"):
     components = {}
     components_with_tests = []
     with tempfile.TemporaryDirectory() as tmp:
-        with urlopen(
-            f"https://github.com/home-assistant/home-assistant/archive/{version}.tar.gz"
-        ) as response:
-            tarfile.open(fileobj=BytesIO(response.read())).extractall(tmp, filter="data")
+        with (
+            urlopen(
+                f"https://github.com/home-assistant/home-assistant/archive/{version}.tar.gz"
+            ) as response,
+            tarfile.open(fileobj=BytesIO(response.read())) as tar,
+        ):
+            tar.extractall(tmp, filter="data")
         # Use part of a script from the Home Assistant codebase
         core_path = os.path.join(tmp, f"core-{version}")
 
@@ -115,6 +112,7 @@ def parse_components(version: str = "master"):
 
         sys.path.append(core_path)
         from script.hassfest.model import Config, Integration  # type: ignore
+
         config = Config(
             root=pathlib.Path(core_path),
             specific_integrations=None,
@@ -133,7 +131,9 @@ def parse_components(version: str = "master"):
 
 
 # Recursively get the requirements of a component and its dependencies
-def get_reqs(components: Dict[str, Dict[str, Any]], component: str, processed: Set[str]) -> Set[str]:
+def get_reqs(
+    components: dict[str, dict[str, Any]], component: str, processed: set[str]
+) -> set[str]:
     requirements = set(components[component].get("requirements", []))
     deps = components[component].get("dependencies", [])
     deps.extend(components[component].get("after_dependencies", []))
@@ -168,7 +168,7 @@ def has_extra(package: str, extra: str):
     return True
 
 
-def dump_packages() -> Dict[str, Dict[str, str]]:
+def dump_packages() -> dict[str, dict[str, str]]:
     # Store a JSON dump of Nixpkgs' python3Packages
     output = subprocess.check_output(
         [
@@ -178,21 +178,23 @@ def dump_packages() -> Dict[str, Dict[str, str]]:
             "-qa",
             "-A",
             PKG_SET,
-            "--arg", "config", "{ allowAliases = false; }",
+            "--arg",
+            "config",
+            "{ allowAliases = false; }",
             "--json",
         ]
     )
     return json.loads(output)
 
 
-def name_to_attr_path(req: str, packages: Dict[str, Dict[str, str]]) -> Optional[str]:
+def name_to_attr_path(req: str, packages: dict[str, dict[str, str]]) -> str | None:
     if req in PKG_PREFERENCES:
         return f"{PKG_SET}.{PKG_PREFERENCES[req]}"
     attr_paths = []
     names = [req]
     # E.g. python-mpd2 is actually called python3.6-mpd2
     # instead of python-3.6-python-mpd2 inside Nixpkgs
-    if req.startswith("python-") or req.startswith("python_"):
+    if req.startswith(("python-", "python_")):
         names.append(req[len("python-") :])
     for name in names:
         # treat "-" and "_" equally
@@ -200,7 +202,9 @@ def name_to_attr_path(req: str, packages: Dict[str, Dict[str, str]]) -> Optional
         # python(minor).(major)-(pname)-(version or unstable-date)
         # we need the version qualifier, or we'll have multiple matches
         # (e.g. pyserial and pyserial-asyncio when looking for pyserial)
-        pattern = re.compile(f"^python\\d+\\.\\d+-{name}-(?:\\d|unstable-.*)", re.I)
+        pattern = re.compile(
+            f"^python\\d+\\.\\d+-{name}-(?:\\d|unstable-.*)", re.IGNORECASE
+        )
         for attr_path, package in packages.items():
             if pattern.match(package["name"]):
                 attr_paths.append(attr_path)
@@ -212,7 +216,7 @@ def name_to_attr_path(req: str, packages: Dict[str, Dict[str, str]]) -> Optional
         return None
 
 
-def get_pkg_version(attr_path: str, packages: Dict[str, Dict[str, str]]) -> Optional[str]:
+def get_pkg_version(attr_path: str, packages: dict[str, dict[str, str]]) -> str | None:
     pkg = packages.get(attr_path, None)
     if not pkg:
         return None
@@ -222,7 +226,7 @@ def get_pkg_version(attr_path: str, packages: Dict[str, Dict[str, str]]) -> Opti
 def main() -> None:
     packages = dump_packages()
     version = get_version()
-    print("Generating component-packages.nix for version {}".format(version))
+    print(f"Generating component-packages.nix for version {version}")
     components, components_with_tests = parse_components(version=version)
     build_inputs = {}
     outdated = {}
@@ -241,34 +245,43 @@ def main() -> None:
             # Split package name and extra requires
             extras = []
             if name.endswith("]"):
-                extras = name[name.find("[")+1:name.find("]")].split(",")
-                name = name[:name.find("[")]
+                extras = name[name.find("[") + 1 : name.find("]")].split(",")
+                name = name[: name.find("[")]
             attr_path = name_to_attr_path(name, packages)
-            if attr_path:
+            if attr_path:  # noqa: SIM102
                 if our_version := get_pkg_version(attr_path, packages):
                     attr_name = attr_path.split(".")[-1]
                     attr_outdated = False
                     try:
                         Version.parse(our_version)
                     except InvalidVersion:
-                        print(f"Attribute {attr_name} has invalid version specifier {our_version}", file=sys.stderr)
+                        print(
+                            f"Attribute {attr_name} has invalid version specifier {our_version}",
+                            file=sys.stderr,
+                        )
 
                         # allow specifying that our unstable version is newer than some version
-                        if newer_than_version := OUR_VERSION_IS_NEWER_THAN.get(attr_name):
-                            attr_outdated = Version.parse(newer_than_version) < Version.parse(required_version)
+                        if newer_than_version := OUR_VERSION_IS_NEWER_THAN.get(
+                            attr_name
+                        ):
+                            attr_outdated = Version.parse(
+                                newer_than_version
+                            ) < Version.parse(required_version)
                         else:
                             attr_outdated = True
                     else:
-                        attr_outdated = Version.parse(our_version) < Version.parse(required_version)
+                        attr_outdated = Version.parse(our_version) < Version.parse(
+                            required_version
+                        )
                     finally:
                         if attr_outdated:
                             outdated[attr_name] = {
-                              'wanted': required_version,
-                              'current': our_version
+                                "wanted": required_version,
+                                "current": our_version,
                             }
             if attr_path is not None:
                 # Add attribute path without "python3Packages." prefix
-                pname = attr_path[len(PKG_SET + "."):]
+                pname = attr_path[len(PKG_SET + ".") :]
                 attr_paths.append(pname)
                 for extra in extras:
                     # Check if package advertises extra requirements
@@ -280,8 +293,7 @@ def main() -> None:
 
             else:
                 missing_reqs.append(name)
-        else:
-            build_inputs[component] = (attr_paths, extra_attrs, missing_reqs)
+        build_inputs[component] = (attr_paths, extra_attrs, missing_reqs)
 
     outpath = os.path.dirname(sys.argv[0]) + "/component-packages.nix"
     with open(outpath, "w") as f:
@@ -303,10 +315,12 @@ def main() -> None:
                 f.write(f" # missing inputs: {' '.join(sorted(missing))}")
             f.write("\n")
         f.write("  };\n")
-        f.write("  # components listed in tests/components for which all dependencies are packaged\n")
+        f.write(
+            "  # components listed in tests/components for which all dependencies are packaged\n"
+        )
         f.write("  supportedComponentsWithTests = [\n")
         for component, deps in build_inputs.items():
-            available, extras, missing = deps
+            _available, _extras, missing = deps
             if len(missing) == 0 and component in components_with_tests:
                 f.write(f'    "{component}"' + "\n")
         f.write("  ];\n")
@@ -314,11 +328,14 @@ def main() -> None:
 
     run_sync(["nixfmt", outpath])
 
-    supported_components = reduce(lambda n, c: n + (build_inputs[c][2] == []),
-                                  components.keys(), 0)
+    supported_components = reduce(
+        lambda n, c: n + (build_inputs[c][2] == []), components.keys(), 0
+    )
     total_components = len(components)
-    print(f"{supported_components} / {total_components} components supported, "
-          f"i.e. {supported_components / total_components:.2%}")
+    print(
+        f"{supported_components} / {total_components} components supported, "
+        f"i.e. {supported_components / total_components:.2%}"
+    )
 
     if outdated:
         table = Table(title="Outdated dependencies")
@@ -326,7 +343,7 @@ def main() -> None:
         table.add_column("Current")
         table.add_column("Wanted")
         for package, version in sorted(outdated.items()):
-            table.add_row(package, version['current'], version['wanted'])
+            table.add_row(package, version["current"], version["wanted"])
 
         console = Console()
         console.print(table)
@@ -334,6 +351,6 @@ def main() -> None:
 
 if __name__ == "__main__":
     run_sync(["pyright", __file__])
-    run_sync(["ruff", "check", "--ignore=E501", __file__])
+    run_sync(["ruff", "check", "--ignore=E501,EXE", __file__])
     run_sync(["isort", __file__])
     main()
diff --git a/pkgs/servers/home-assistant/update.py b/pkgs/servers/home-assistant/update.py
index c75bbc432aa3..89af32f6abf1 100755
--- a/pkgs/servers/home-assistant/update.py
+++ b/pkgs/servers/home-assistant/update.py
@@ -6,9 +6,8 @@ import asyncio
 import json
 import os
 import re
-import sys
 from subprocess import check_output, run
-from typing import Dict, Final, List, Optional, Union
+from typing import Final
 
 import aiohttp
 from aiohttp import ClientSession
@@ -21,15 +20,12 @@ ROOT: Final = check_output([
 ]).decode().strip()
 
 
-def run_sync(cmd: List[str]) -> None:
+def run_sync(cmd: list[str]) -> None:
     print(f"$ {' '.join(cmd)}")
-    process = run(cmd)
-
-    if process.returncode != 0:
-        sys.exit(1)
+    run(cmd, check=True)
 
 
-async def check_async(cmd: List[str]) -> str:
+async def check_async(cmd: list[str]) -> str:
     print(f"$ {' '.join(cmd)}")
     process = await asyncio.create_subprocess_exec(
         *cmd,
@@ -45,7 +41,7 @@ async def check_async(cmd: List[str]) -> str:
     return stdout.decode().strip()
 
 
-async def run_async(cmd: List[str]):
+async def run_async(cmd: list[str]):
     print(f"$ {' '.join(cmd)}")
 
     process = await asyncio.create_subprocess_exec(
@@ -116,11 +112,11 @@ class Nix:
     ]
 
     @classmethod
-    async def _run(cls, args: List[str]) -> Optional[str]:
+    async def _run(cls, args: list[str]) -> str | None:
         return await check_async(cls.base_cmd + args)
 
     @classmethod
-    async def eval(cls, expr: str) -> Union[List, Dict, int, float, str, bool]:
+    async def eval(cls, expr: str) -> list | dict | int | float | str | bool:
         response = await cls._run([
             "eval",
             "-f", f"{ROOT}/default.nix",
@@ -135,7 +131,7 @@ class Nix:
             raise RuntimeError("Nix eval response could not be parsed from JSON")
 
     @classmethod
-    async def hash_to_sri(cls, algorithm: str, value: str) -> Optional[str]:
+    async def hash_to_sri(cls, algorithm: str, value: str) -> str | None:
         return await cls._run([
             "hash",
             "to-sri",
@@ -227,7 +223,7 @@ class HomeAssistant:
         ])
 
 
-async def main(target_version: Optional[str] = None):
+async def main(target_version: str | None = None):
     headers = {}
     if token := os.environ.get("GITHUB_TOKEN", None):
         headers.update({"GITHUB_TOKEN": token})
@@ -263,7 +259,7 @@ if __name__ == "__main__":
     args = parser.parse_args()
 
     run_sync(["pyright", __file__])
-    run_sync(["ruff", "check", "--ignore=E501", __file__])
+    run_sync(["ruff", "check", "--ignore=E501,EXE", __file__])
     run_sync(["isort", __file__])
 
     asyncio.run(main(args.version))
