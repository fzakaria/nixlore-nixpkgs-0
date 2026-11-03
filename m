From: "Iain Lane" <iain@orangesquash.org.uk>
To: nixpkgs@nixlore.dev
Subject: [PATCH 2/2] t3code: install only upstream-selected runtime dependencies
Date: Tue, 03 Nov 2026 10:29:24 +0000
Message-ID: <582628.patch.bf638c037f41@nixpkgs.nixlore.dev>
In-Reply-To: <582628@nixpkgs.nixlore.dev>
References: <582628@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/582628/commits/bf638c037f4116b8c5d2eb21b0e57a7cfb0d9852
X-GitHub-Login: iainlane
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

build:desktop bundles most JavaScript dependencies, but the install
phase copies the entire workspace node_modules tree. This installs
build tools and packages whose code is already in the bundles, then
runs fixup over all of them.

Use upstream's server and desktop runtime selectors, then copy their
transitive pnpm dependency closure. Preserve virtual-store entries so
relative links retain distinct package versions and peer dependency
contexts. Reuse the build's native artefacts without a second dependency
install.

On aarch64-darwin, this reduces the 0.1.6 output from 83,638 regular
files to 5,383 and from 1,220 pnpm packages to 36. The CLI version,
isolated HTTP server, native module loading and PTY smoke tests pass.

Assisted-by: Codex (GPT-6)
---
 pkgs/by-name/t3/t3code/stage-runtime.py      |  85 +++++++++++++
 pkgs/by-name/t3/t3code/test-stage-runtime.py | 118 +++++++++++++++++++
 pkgs/by-name/t3/t3code/unwrapped.nix         |  28 ++++-
 3 files changed, 228 insertions(+), 3 deletions(-)
 create mode 100644 pkgs/by-name/t3/t3code/stage-runtime.py
 create mode 100644 pkgs/by-name/t3/t3code/test-stage-runtime.py

diff --git a/pkgs/by-name/t3/t3code/stage-runtime.py b/pkgs/by-name/t3/t3code/stage-runtime.py
new file mode 100644
index 000000000000..02152cd71cf6
--- /dev/null
+++ b/pkgs/by-name/t3/t3code/stage-runtime.py
@@ -0,0 +1,85 @@
+import argparse
+import json
+import os
+import shutil
+from dataclasses import dataclass
+from pathlib import Path
+
+
+@dataclass
+class RuntimeDependencies:
+    source: Path
+    destination: Path
+    workspaces: dict[str, list[str]]
+
+    def stage(self) -> None:
+        store = self.source / "node_modules/.pnpm"
+        pending = []
+        links = {}
+
+        for workspace, dependencies in self.workspaces.items():
+            for dependency in dependencies:
+                link = Path(workspace) / "node_modules" / dependency
+                target = (self.source / link).resolve(strict=True)
+                if not target.is_relative_to(store):
+                    raise ValueError(
+                        f"Runtime dependency is outside the pnpm store: {target}"
+                    )
+                links[link] = target.relative_to(self.source)
+                pending.append(store / target.relative_to(store).parts[0])
+
+        required = set()
+        while pending:
+            entry = pending.pop()
+            if entry in required:
+                continue
+            required.add(entry)
+
+            for directory, directories, files in os.walk(entry / "node_modules"):
+                directories[:] = [name for name in directories if name != ".bin"]
+                for name in directories + files:
+                    link = Path(directory) / name
+                    if not link.is_symlink():
+                        continue
+
+                    target = link.resolve()
+                    if target.is_relative_to(store):
+                        pending.append(store / target.relative_to(store).parts[0])
+                    elif target.is_relative_to(self.source):
+                        raise ValueError(
+                            f"Runtime dependency points outside the pnpm store: {link}"
+                        )
+
+        for entry in sorted(required):
+            # Relative dependency links require the original virtual-store layout.
+            shutil.copytree(
+                entry,
+                self.destination / entry.relative_to(self.source),
+                symlinks=True,
+            )
+
+        for link, target in links.items():
+            destination = self.destination / link
+            destination.parent.mkdir(parents=True, exist_ok=True)
+            destination.symlink_to(
+                os.path.relpath(self.destination / target, destination.parent)
+            )
+
+
+def main() -> None:
+    parser = argparse.ArgumentParser()
+    parser.add_argument("source", type=Path)
+    parser.add_argument("destination", type=Path)
+    parser.add_argument("manifest", type=Path)
+    arguments = parser.parse_args()
+
+    dependencies = RuntimeDependencies(
+        source=arguments.source.resolve(),
+        destination=arguments.destination.resolve(),
+        workspaces=json.loads(arguments.manifest.read_text()),
+    )
+    dependencies.stage()
+
+
+if __name__ == "__main__":
+    main()
diff --git a/pkgs/by-name/t3/t3code/test-stage-runtime.py b/pkgs/by-name/t3/t3code/test-stage-runtime.py
new file mode 100644
index 000000000000..c231c50d6464
--- /dev/null
+++ b/pkgs/by-name/t3/t3code/test-stage-runtime.py
@@ -0,0 +1,118 @@
+import json
+import os
+import subprocess
+import sys
+import tempfile
+import unittest
+from pathlib import Path
+
+
+class StageRuntimeTest(unittest.TestCase):
+    def test_rejects_dependencies_outside_the_virtual_store(self):
+        with tempfile.TemporaryDirectory() as temporary:
+            root = Path(temporary)
+            source = root / "source"
+            workspace = source / "apps/server/node_modules"
+            workspace.mkdir(parents=True)
+            outside = source / "packages/local"
+            outside.mkdir(parents=True)
+            (workspace / "local").symlink_to(os.path.relpath(outside, workspace))
+            manifest = root / "runtime.json"
+            manifest.write_text(json.dumps({"apps/server": ["local"]}))
+
+            result = subprocess.run(
+                [
+                    sys.executable,
+                    str(Path(__file__).with_name("stage-runtime.py")),
+                    str(source),
+                    str(root / "output"),
+                    str(manifest),
+                ],
+                capture_output=True,
+                check=False,
+                text=True,
+            )
+
+            self.assertEqual(1, result.returncode)
+            self.assertIn("Runtime dependency is outside the pnpm store", result.stderr)
+            self.assertFalse((root / "output").exists())
+
+    def test_preserves_runtime_dependencies_and_peer_contexts(self):
+        with tempfile.TemporaryDirectory() as temporary:
+            root = Path(temporary)
+            source = root / "source"
+            output = root / "output"
+            store = source / "node_modules/.pnpm"
+
+            packages = {
+                "app@1": "app",
+                "app@2": "app",
+                "dep@1": "dep",
+                "dep@2": "dep",
+                "@scope+native@1": "@scope/native",
+                "unused@1": "unused",
+            }
+            for entry, package in packages.items():
+                directory = store / entry / "node_modules" / package
+                directory.mkdir(parents=True)
+                (directory / "index.js").write_text(entry)
+
+            links = {
+                "apps/server/node_modules/app": "node_modules/.pnpm/app@1/node_modules/app",
+                "apps/desktop/node_modules/app": "node_modules/.pnpm/app@2/node_modules/app",
+                "apps/desktop/node_modules/@scope/native": "node_modules/.pnpm/@scope+native@1/node_modules/@scope/native",
+                "node_modules/.pnpm/app@1/node_modules/dep": "node_modules/.pnpm/dep@1/node_modules/dep",
+                "node_modules/.pnpm/app@2/node_modules/dep": "node_modules/.pnpm/dep@2/node_modules/dep",
+                "node_modules/.pnpm/dep@1/node_modules/app": "node_modules/.pnpm/app@1/node_modules/app",
+            }
+            for link, target in links.items():
+                path = source / link
+                path.parent.mkdir(parents=True, exist_ok=True)
+                path.symlink_to(os.path.relpath(source / target, path.parent))
+
+            manifest = root / "runtime.json"
+            manifest.write_text(
+                json.dumps(
+                    {
+                        "apps/server": ["app"],
+                        "apps/desktop": ["app", "@scope/native"],
+                    }
+                )
+            )
+            subprocess.run(
+                [
+                    sys.executable,
+                    str(Path(__file__).with_name("stage-runtime.py")),
+                    str(source),
+                    str(output),
+                    str(manifest),
+                ],
+                check=True,
+            )
+
+            actual = {}
+            for path in output.rglob("*"):
+                relative = str(path.relative_to(output))
+                if path.is_symlink():
+                    actual[relative] = {"symlink": os.readlink(path)}
+                elif path.is_file():
+                    actual[relative] = {"contents": path.read_text()}
+
+            expected = {
+                f"node_modules/.pnpm/{entry}/node_modules/{package}/index.js": {
+                    "contents": entry
+                }
+                for entry, package in packages.items()
+                if entry != "unused@1"
+            }
+            expected.update(
+                {
+                    link: {"symlink": os.path.relpath(target, os.path.dirname(link))}
+                    for link, target in links.items()
+                }
+            )
+            self.assertEqual(expected, actual)
+
+
+if __name__ == "__main__":
+    unittest.main()
diff --git a/pkgs/by-name/t3/t3code/unwrapped.nix b/pkgs/by-name/t3/t3code/unwrapped.nix
index 36e85d4486cf..8fd00157bdf8 100644
--- a/pkgs/by-name/t3/t3code/unwrapped.nix
+++ b/pkgs/by-name/t3/t3code/unwrapped.nix
@@ -14,6 +14,7 @@
   nodejs_26,
   pkg-config,
   python3,
+  runCommand,
   spdx-license-list-data,
   stdenv,
   writeDarwinBundle,
@@ -155,11 +156,25 @@ stdenv.mkDerivation (
     installPhase = ''
       runHook preInstall
 
+      node --input-type=module > runtime-dependencies.json <<'JS'
+      import fs from 'node:fs';
+      import { selectCliRuntimeExternalDependencies } from './scripts/lib/cli-external-packages.ts';
+      import { selectDesktopRuntimeExternalDependencies } from './scripts/lib/desktop-external-packages.ts';
+
+      const server = JSON.parse(fs.readFileSync('apps/server/package.json', 'utf8'));
+      const desktop = JSON.parse(fs.readFileSync('apps/desktop/package.json', 'utf8'));
+      console.log(JSON.stringify({
+        'apps/server': Object.keys(selectCliRuntimeExternalDependencies(server.dependencies)),
+        'apps/desktop': Object.keys(selectDesktopRuntimeExternalDependencies(desktop.dependencies)),
+      }));
+      JS
+
+      python3 ${./stage-runtime.py} . "$out/libexec/t3code" runtime-dependencies.json
+
       mkdir --parents "$out"/libexec/t3code/apps/desktop "$out"/libexec/t3code/apps/server
-      cp --recursive --no-preserve=mode node_modules "$out"/libexec/t3code
-      cp --recursive --no-preserve=mode apps/server/{node_modules,dist} "$out"/libexec/t3code/apps/server
+      cp --recursive --no-preserve=mode apps/server/dist "$out"/libexec/t3code/apps/server
       cp --recursive --no-preserve=mode \
-        apps/desktop/{package.json,node_modules,dist-electron} \
+        apps/desktop/{package.json,dist-electron} \
         "$out"/libexec/t3code/apps/desktop
 
       mkdir --parents "$out"/libexec/t3code/apps/desktop/prod-resources
@@ -237,6 +252,13 @@ stdenv.mkDerivation (
     ];
 
     passthru = {
+      tests.runtime-dependencies = runCommand "t3code-runtime-dependencies-test" { } ''
+        cp ${./stage-runtime.py} stage-runtime.py
+        cp ${./test-stage-runtime.py} test-stage-runtime.py
+        ${lib.getExe python3} test-stage-runtime.py
+        touch "$out"
+      '';
+
       updateScript = nix-update-script {
         attrPath = "t3code.unwrapped";
         extraArgs = [ "--use-github-releases" ];
