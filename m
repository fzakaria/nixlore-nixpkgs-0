From: "Thiago Kenji Okada" <thiagokokada@gmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/2] nixos-rebuild-ng: mypy -> ty
Date: Fri, 04 Dec 2026 12:55:13 +0000
Message-ID: <597490.patch.b02fca698df1@nixpkgs.nixlore.dev>
In-Reply-To: <597490@nixpkgs.nixlore.dev>
References: <597490@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/597490/commits/b02fca698df1a0b47ec901b6046b4d9184bb1d01
X-GitHub-Login: thiagokokada
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

ty is much faster than mypy, and it recently got its first stable
version. It is already used for the NixOSVMTests's test driver too, so
there is really no reason to not switch to it here.
---
 pkgs/by-name/ni/nixos-rebuild-ng/package.nix              | 7 +++----
 .../ni/nixos-rebuild-ng/src/nixos_rebuild/__init__.py     | 2 +-
 .../ni/nixos-rebuild-ng/src/nixos_rebuild/elevate.py      | 8 ++++----
 pkgs/by-name/ni/nixos-rebuild-ng/src/tests/helpers.py     | 2 +-
 pkgs/by-name/ni/nixos-rebuild-ng/src/tests/test_main.py   | 1 +
 5 files changed, 10 insertions(+), 10 deletions(-)

diff --git a/pkgs/by-name/ni/nixos-rebuild-ng/package.nix b/pkgs/by-name/ni/nixos-rebuild-ng/package.nix
index 6abad34892bb..a4e10a2644b5 100644
--- a/pkgs/by-name/ni/nixos-rebuild-ng/package.nix
+++ b/pkgs/by-name/ni/nixos-rebuild-ng/package.nix
@@ -69,12 +69,12 @@ python3Packages.buildPythonApplication rec {
     let
       python-with-pkgs = python3.withPackages (
         ps: with ps; [
-          mypy
           pytest
           # this is to help development (e.g.: better diffs) inside devShell
           # only, do not use its helpers like `mocker`
           pytest-mock
           ruff
+          ty
         ]
       );
     in
@@ -98,12 +98,11 @@ python3Packages.buildPythonApplication rec {
         # NOTE: this is a passthru test rather than a build-time test because we
         # want to keep the build closures small
         linters = runCommand "${pname}-linters" { nativeBuildInputs = [ python-with-pkgs ]; } ''
-          export MYPY_CACHE_DIR="$(mktemp -d)"
           export RUFF_CACHE_DIR="$(mktemp -d)"
 
           pushd ${src}
-          echo -e "\x1b[32m## run mypy\x1b[0m"
-          mypy .
+          echo -e "\x1b[32m## run ty\x1b[0m"
+          ty check --error-on-warning .
           echo -e "\x1b[32m## run ruff\x1b[0m"
           ruff check .
           echo -e "\x1b[32m## run ruff format\x1b[0m"
diff --git a/pkgs/by-name/ni/nixos-rebuild-ng/src/nixos_rebuild/__init__.py b/pkgs/by-name/ni/nixos-rebuild-ng/src/nixos_rebuild/__init__.py
index 51234e653760..ce838d2dd5ba 100644
--- a/pkgs/by-name/ni/nixos-rebuild-ng/src/nixos_rebuild/__init__.py
+++ b/pkgs/by-name/ni/nixos-rebuild-ng/src/nixos_rebuild/__init__.py
@@ -456,7 +456,7 @@ def main() -> None:
 
 def _handle_called_process_error(ex: CalledProcessError) -> int:
     if logger.isEnabledFor(logging.DEBUG):
-        sys.excepthook(*sys.exc_info())
+        sys.excepthook(type(ex), ex, ex.__traceback__)
     else:
         import shlex
 
diff --git a/pkgs/by-name/ni/nixos-rebuild-ng/src/nixos_rebuild/elevate.py b/pkgs/by-name/ni/nixos-rebuild-ng/src/nixos_rebuild/elevate.py
index c69eb097445d..4e335d3f353e 100644
--- a/pkgs/by-name/ni/nixos-rebuild-ng/src/nixos_rebuild/elevate.py
+++ b/pkgs/by-name/ni/nixos-rebuild-ng/src/nixos_rebuild/elevate.py
@@ -100,7 +100,7 @@ class Elevator(ABC):
     """How to gain root for activation commands."""
 
     #: CLI name, e.g. ``sudo`` or ``run0``.
-    name: str
+    name: ClassVar[str]
 
     @property
     def elevates(self) -> bool:
@@ -174,7 +174,7 @@ class ElevateError(Exception):
 
 @dataclass(frozen=True)
 class NoElevator(Elevator):
-    name: str = "none"
+    name: ClassVar[str] = "none"
 
     @property
     @override
@@ -204,7 +204,7 @@ class SudoElevator(Elevator):
     compatibility with the previous implementation in ``run_wrapper``.
     """
 
-    name: str = "sudo"
+    name: ClassVar[str] = "sudo"
     password: str | None = None
     extra_opts: list[str] = field(
         default_factory=lambda: shlex.split(os.getenv("NIX_SUDOOPTS", ""))
@@ -270,7 +270,7 @@ class Run0Elevator(Elevator):
     from ``polkit-stdin-agent`` for ``--ask-elevate-password``.
     """
 
-    name: str = "run0"
+    name: ClassVar[str] = "run0"
     password: str | None = None
     #: ``${toplevel}/sw/bin/polkit-stdin-agent`` on the target, set via
     #: :meth:`for_target_config`. ``None`` falls back to the target's ``PATH``.
diff --git a/pkgs/by-name/ni/nixos-rebuild-ng/src/tests/helpers.py b/pkgs/by-name/ni/nixos-rebuild-ng/src/tests/helpers.py
index f27e491a632d..94a76d0a990f 100644
--- a/pkgs/by-name/ni/nixos-rebuild-ng/src/tests/helpers.py
+++ b/pkgs/by-name/ni/nixos-rebuild-ng/src/tests/helpers.py
@@ -8,7 +8,7 @@ def get_qualified_name(
     module: ModuleType | None = None,
 ) -> str:
     module_name = getattr(module, "__name__", method.__module__)
-    method_name = getattr(method, "__qualname__", method.__name__)
+    method_name = getattr(method, "__qualname__", getattr(method, "__name__"))  # noqa: B009
     name = f"{module_name}.{method_name}"
     assert name.startswith("nixos_rebuild"), (
         f"Non-internal module '{name}' called with 'get_qualified_name'"
diff --git a/pkgs/by-name/ni/nixos-rebuild-ng/src/tests/test_main.py b/pkgs/by-name/ni/nixos-rebuild-ng/src/tests/test_main.py
index 212d1b0eaaa5..09426af2de49 100644
--- a/pkgs/by-name/ni/nixos-rebuild-ng/src/tests/test_main.py
+++ b/pkgs/by-name/ni/nixos-rebuild-ng/src/tests/test_main.py
@@ -10,6 +10,7 @@ from unittest.mock import ANY, Mock, call, patch
 import pytest
 
 import nixos_rebuild as nr
+import nixos_rebuild.tmpdir
 
 from .helpers import get_qualified_name
 
