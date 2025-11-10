From: =?utf-8?q?Robert_Sch=C3=BCtz?= <nix@dotlambda.de>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] python3Packages.poetry-core: don't depend on virtualenv
Date: Mon, 10 Nov 2025 00:48:18 +0000
Message-ID: <460205.patch.142c79bfd9a8@nixpkgs.nixlore.dev>
In-Reply-To: <460205@nixpkgs.nixlore.dev>
References: <460205@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/460205/commits/142c79bfd9a855313551b9d8258622602bf437d9
X-GitHub-Login: dotlambda
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 .../python-modules/poetry-core/default.nix    |  8 +++--
 .../poetry-core/remove-venv-fixture.patch     | 34 +++++++++++++++++++
 2 files changed, 40 insertions(+), 2 deletions(-)
 create mode 100644 pkgs/development/python-modules/poetry-core/remove-venv-fixture.patch

diff --git a/pkgs/development/python-modules/poetry-core/default.nix b/pkgs/development/python-modules/poetry-core/default.nix
index 3cc932fa292f..5e337939dbc3 100644
--- a/pkgs/development/python-modules/poetry-core/default.nix
+++ b/pkgs/development/python-modules/poetry-core/default.nix
@@ -11,7 +11,6 @@
   setuptools,
   tomli-w,
   trove-classifiers,
-  virtualenv,
 }:
 
 buildPythonPackage rec {
@@ -26,6 +25,12 @@ buildPythonPackage rec {
     hash = "sha256-l5WTjKa+A66QfWLmrjCQq7ZrSaeuylGIRZr8jsiYq+A=";
   };
 
+  patches = [
+    # The venv fixture is only used in integration tests (through the python
+    # fixture) but we don't run those.
+    ./remove-venv-fixture.patch
+  ];
+
   nativeCheckInputs = [
     build
     gitMinimal
@@ -35,7 +40,6 @@ buildPythonPackage rec {
     setuptools
     tomli-w
     trove-classifiers
-    virtualenv
   ];
 
   disabledTests = [
diff --git a/pkgs/development/python-modules/poetry-core/remove-venv-fixture.patch b/pkgs/development/python-modules/poetry-core/remove-venv-fixture.patch
new file mode 100644
index 000000000000..3e9b225a7bd5
--- /dev/null
+++ b/pkgs/development/python-modules/poetry-core/remove-venv-fixture.patch
@@ -0,0 +1,34 @@
+diff --git a/tests/conftest.py b/tests/conftest.py
+index 5ab1331..7b23117 100644
+--- a/tests/conftest.py
++++ b/tests/conftest.py
+@@ -9,7 +9,6 @@ from typing import TYPE_CHECKING
+ from typing import Callable
+ 
+ import pytest
+-import virtualenv
+ 
+ from poetry.core.factory import Factory
+ from poetry.core.utils._compat import WINDOWS
+@@ -88,21 +87,6 @@ def temporary_directory() -> Iterator[Path]:
+         yield Path(tmp)
+ 
+ 
+-@pytest.fixture
+-def venv(temporary_directory: Path) -> Path:
+-    venv_dir = temporary_directory / ".venv"
+-    virtualenv.cli_run(
+-        [
+-            "--no-download",
+-            "--no-periodic-update",
+-            "--python",
+-            sys.executable,
+-            venv_dir.as_posix(),
+-        ]
+-    )
+-    return venv_dir
+-
+-
+ @pytest.fixture
+ def python(venv: Path) -> str:
+     return venv.joinpath("Scripts/Python.exe" if WINDOWS else "bin/python").as_posix()
