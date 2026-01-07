From: "Matt Sturgeon" <matt@sturgeon.me.uk>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/3] tests.eval: init
Date: Wed, 07 Jan 2026 14:54:55 +0000
Message-ID: <477760.patch.17cb143b8e44@nixpkgs.nixlore.dev>
In-Reply-To: <477760@nixpkgs.nixlore.dev>
References: <477760@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/477760/commits/17cb143b8e44547e2a73af6461cc7fee09275000
X-GitHub-Login: MattSturgeon
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Adds a test framework for evaluating Nixpkgs within a test derivation.
This allows testing things that should warn or throw, for example.
---
 pkgs/test/default.nix      |   2 +
 pkgs/test/eval/README.md   |  30 +++++
 pkgs/test/eval/default.nix |  58 ++++++++++
 pkgs/test/eval/test.py     | 229 +++++++++++++++++++++++++++++++++++++
 4 files changed, 319 insertions(+)
 create mode 100644 pkgs/test/eval/README.md
 create mode 100644 pkgs/test/eval/default.nix
 create mode 100644 pkgs/test/eval/test.py

diff --git a/pkgs/test/default.nix b/pkgs/test/default.nix
index 63e8e2b32aae..b159d1981a55 100644
--- a/pkgs/test/default.nix
+++ b/pkgs/test/default.nix
@@ -109,6 +109,8 @@ in
       gccTests = recurseIntoAttrs gccTests;
     };
 
+  eval = callPackage ./eval { };
+
   devShellTools = callPackage ../build-support/dev-shell-tools/tests { };
 
   stdenv-inputs = callPackage ./stdenv-inputs { };
diff --git a/pkgs/test/eval/README.md b/pkgs/test/eval/README.md
new file mode 100644
index 000000000000..29fe2db99e63
--- /dev/null
+++ b/pkgs/test/eval/README.md
@@ -0,0 +1,30 @@
+# Eval tests
+
+This directory contains tests for Nixpkgs eval itself.
+For example, you can test that a deprecated feature gives the expected result _and_ emits the expected warning.
+
+The test harness itself is in `default.nix` and `test.py`, which reads all other `.nix` files in the directory and evaluates their tests.
+
+A test file can accept `pkgs` and/or `lib` as inputs and should evaluate to an attrset of test attributes.
+Each test attribute can define:
+
+- `name` the assertion name printed in build logs (`string`: defaults to the attribute name)
+- `expr` the nix expression under test (any)
+- `stdout` the stdout expected from `nix-instantiate` (`string`: defaults to `"true\n"`)
+- `stderr` the stderr expected from `nix-instantiate` (`string`: optional)
+- `exit` the exit code expected from `nix-instantiate` (`int`: defaults to `0`)
+- `test` a function for custom assertions (`({ stdoutFile :: String, stderrFile :: String, exit :: Integer } → Any)`: optional, can throw)
+
+For example:
+```nix
+{ pkgs, lib }:
+{
+  example-test = {
+    name = "Example";
+    expr = lib.warn "foo" true;
+    stderr = ''
+      evaluation warning: foo
+    '';
+  };
+}
+```
diff --git a/pkgs/test/eval/default.nix b/pkgs/test/eval/default.nix
new file mode 100644
index 000000000000..0e59ad5b6d1d
--- /dev/null
+++ b/pkgs/test/eval/default.nix
@@ -0,0 +1,58 @@
+/**
+  This derivation allows implementing more complex tests, such as those covering deprecated features that emit warnings.
+  These tests can evaluate or instantiate nix expressions, capture output, make assertions, etc.
+*/
+{
+  lib,
+  nix,
+  path,
+  python3,
+  runCommand,
+  writableTmpDirAsHomeHook,
+}:
+
+runCommand "nixpkgs-pkgs-tests-eval"
+  {
+    __structuredAttrs = true;
+    strictDeps = true;
+    tests = lib.pipe ./. [
+      builtins.readDir
+      (lib.filterAttrs (
+        name: type: type == "regular" && name != "default.nix" && lib.hasSuffix ".nix" name
+      ))
+      (lib.mapAttrsToList (name: type: ./. + "/${name}"))
+    ];
+    env = {
+      nixpkgs = "${path}";
+      NIX_PATH = "nixpkgs=${path}";
+      NIX_BUILD_HOOK = "";
+      PAGER = "cat";
+    };
+    nativeBuildInputs = [
+      nix
+      writableTmpDirAsHomeHook
+    ];
+    meta = {
+      # This test depends on the Nixpkgs tree itself,
+      # so any change to Nixpkgs will cause a rebuild.
+      hydraPlatforms = [ ];
+    };
+  }
+  ''
+    # Setup nix environment
+    export TEST_ROOT="$PWD/test-tmp"
+    export NIX_CONF_DIR="$TEST_ROOT/etc"
+    export NIX_LOCALSTATE_DIR="$TEST_ROOT/var"
+    export NIX_LOG_DIR="$TEST_ROOT/var/log/nix"
+    export NIX_STATE_DIR="$TEST_ROOT/var/nix"
+    export NIX_STORE_DIR="$TEST_ROOT/store"
+    nix-store --init
+
+    # Run tests
+    mkdir $out
+
+    for file in "''${tests[@]}"
+    do
+      ${python3.interpreter} ${./test.py} "$file"
+    done
+  ''
diff --git a/pkgs/test/eval/test.py b/pkgs/test/eval/test.py
new file mode 100644
index 000000000000..e84a82495fbf
--- /dev/null
+++ b/pkgs/test/eval/test.py
@@ -0,0 +1,229 @@
+from __future__ import annotations
+
+import argparse
+import json
+import subprocess
+import sys
+from dataclasses import dataclass
+from difflib import unified_diff
+from pathlib import Path
+from textwrap import indent
+from tempfile import TemporaryDirectory
+
+
+def load_args():
+    parser = argparse.ArgumentParser()
+    parser.add_argument("file", type=Path, help="The test file to evaluate")
+    return parser.parse_args()
+
+
+def main():
+    args = load_args()
+    if not TestFixture.run_all(args.file):
+        sys.exit(1)
+
+
+@dataclass
+class TestFixture:
+    "A test fixture in a test file"
+
+    file: Path
+    attr: str
+    name: str
+    stdout: str | None
+    stderr: str | None
+    exit: int
+    has_test_fn: bool
+
+    def run(self) -> bool:
+        with TemporaryDirectory() as td:
+            td = Path(td)
+            stdout = td / "stdout"
+            stderr = td / "stderr"
+
+            with stdout.open("wb") as outf, stderr.open("wb") as errf:
+                result = subprocess.run(
+                    [
+                        "nix-instantiate",
+                        "--eval",
+                        self.file,
+                        "--arg",
+                        "pkgs",
+                        "import <nixpkgs> { }",
+                        "--arg",
+                        "lib",
+                        "import <nixpkgs/lib>",
+                        "--attr",
+                        f"{self.attr}.expr",
+                    ],
+                    stdout=outf,
+                    stderr=errf,
+                )
+
+            errors = []
+
+            if self.exit is not None and self.exit != result.returncode:
+                errors.append(
+                    indent(
+                        f"- Incorrect exit code. Expected {self.exit}, actual {result.returncode}",
+                        "  ",
+                    )
+                )
+
+            if self.stdout is not None:
+                text = stdout.read_text()
+                if self.stdout != text:
+                    expected = self.stdout.splitlines(keepends=True)
+                    actual = text.splitlines(keepends=True)
+                    diff = unified_diff(
+                        expected, actual, fromfile="expected", tofile="actual"
+                    )
+                    errors.append(
+                        indent(
+                            f"- Incorrect stdout:\n{indent(''.join(diff), '  ')}", "  "
+                        )
+                    )
+
+            if self.stderr is not None:
+                text = stderr.read_text()
+                if self.stderr != text:
+                    expected = self.stderr.splitlines(keepends=True)
+                    actual = text.splitlines(keepends=True)
+                    diff = unified_diff(
+                        expected, actual, fromfile="expected", tofile="actual"
+                    )
+                    errors.append(
+                        indent(
+                            f"- Incorrect stderr:\n{indent(''.join(diff), '  ')}", "  "
+                        )
+                    )
+
+            if self.has_test_fn:
+                test_result = subprocess.run(
+                    [
+                        "nix-instantiate",
+                        "--eval",
+                        self.file,
+                        "--arg",
+                        "pkgs",
+                        "import <nixpkgs> { }",
+                        "--arg",
+                        "lib",
+                        "import <nixpkgs/lib>",
+                        "--attr",
+                        f"{self.attr}.test",
+                        "--arg",
+                        "exit",
+                        f"{result.returncode}",
+                        "--argstr",
+                        "stdoutFile",
+                        stdout,
+                        "--argstr",
+                        "stderrFile",
+                        stderr,
+                    ],
+                    stdout=subprocess.PIPE,
+                    stderr=subprocess.STDOUT,
+                    text=True,
+                )
+                if test_result.returncode != 0:
+                    errors.append(
+                        indent(
+                            (
+                                f"- Test function failed: exit {test_result.returncode}:\n"
+                                f"{indent(test_result.stdout, '  ')}"
+                            ),
+                            "  ",
+                        )
+                    )
+
+            if errors != []:
+                print(f"- {self.name} FAILED", file=sys.stderr)
+                print("\n".join(errors), file=sys.stderr)
+                return False
+
+            print(f"- {self.name} OK", file=sys.stderr)
+            return True
+
+    @classmethod
+    def run_all(cls, file: Path) -> bool:
+        ok = True
+        print(f"Running {file.stem}", file=sys.stderr)
+        for attr, test in cls.load_all(file).items():
+            ok = test.run() and ok
+        return ok
+
+    @classmethod
+    def load_all(cls, file: Path) -> dict[str, TestFixture]:
+        expr = """
+        { file }:
+        let
+          fn = import file;
+          autoArgs = {
+            pkgs = import <nixpkgs> { };
+            lib = import <nixpkgs/lib>;
+          };
+          args = builtins.intersectAttrs (builtins.functionArgs fn) autoArgs;
+          attrs = if builtins.isFunction fn then fn args else fn;
+        in
+        builtins.mapAttrs (
+          attr:
+          {
+            name ? attr,
+            expr, # do not eval yet
+            stdout ? "true\\n",
+            stderr ? null,
+            exit ? 0,
+            test ? null,
+          }@args:
+          {
+            inherit name stdout stderr exit;
+            hasTestFn = args ? test;
+          }
+        ) attrs
+        """
+
+        with subprocess.Popen(
+            [
+                "nix-instantiate",
+                "--eval",
+                "--strict",
+                "--json",
+                "--argstr",
+                "file",
+                file,
+                "--expr",
+                expr,
+            ],
+            stdout=subprocess.PIPE,
+            stderr=sys.stderr,
+        ) as proc:
+            ok = True
+            try:
+                data = json.load(proc.stdout)
+            except json.JSONDecodeError:
+                ok = False
+
+            returncode = proc.wait()
+            if not (ok and returncode == 0):
+                raise subprocess.CalledProcessError(
+                    cmd=f"load {file}",
+                    returncode=returncode,
+                )
+
+        return {
+            attr: cls(
+                file=file,
+                attr=attr,
+                name=test["name"],
+                stdout=test["stdout"],
+                stderr=test["stderr"],
+                exit=test["exit"],
+                has_test_fn=test["hasTestFn"],
+            )
+            for attr, test in data.items()
+        }
+
+
+if __name__ == "__main__":
+    main()
