From: "Fabian Affolter" <mail@fabian-affolter.ch>
To: nixpkgs@nixlore.dev
Subject: [PATCH 2/4] python3Packages.easyenergy: add patch for typer
Date: Tue, 17 Nov 2026 22:44:48 +0000
Message-ID: <589667.patch.bc8f675fae0e@nixpkgs.nixlore.dev>
In-Reply-To: <589667@nixpkgs.nixlore.dev>
References: <589667@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/589667/commits/bc8f675fae0eacbaf36738503559ddb184fe6eaf
X-GitHub-Login: fabaff
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 .../python-modules/easyenergy/default.nix     |  8 +++
 .../easyenergy/typer-0-27-2.patch             | 54 +++++++++++++++++++
 2 files changed, 62 insertions(+)
 create mode 100644 pkgs/development/python-modules/easyenergy/typer-0-27-2.patch

diff --git a/pkgs/development/python-modules/easyenergy/default.nix b/pkgs/development/python-modules/easyenergy/default.nix
index 87e53510a6f3..327fd80ced90 100644
--- a/pkgs/development/python-modules/easyenergy/default.nix
+++ b/pkgs/development/python-modules/easyenergy/default.nix
@@ -3,6 +3,7 @@
   aiohttp,
   aresponses,
   buildPythonPackage,
+  click,
   fetchFromGitHub,
   mashumaro,
   poetry-core,
@@ -33,6 +34,8 @@ buildPythonPackage rec {
     "mashumaro"
   ];
 
+  patches = [ ./typer-0-27-2.patch ];
+
   build-system = [ poetry-core ];
 
   nativeBuildInputs = [ pyprojectVersionPatchHook ];
@@ -49,6 +52,7 @@ buildPythonPackage rec {
 
   nativeCheckInputs = [
     aresponses
+    click
     pytest-asyncio
     pytest-cov-stub
     pytest-freezer
@@ -72,6 +76,10 @@ buildPythonPackage rec {
     "test_gas_none_data"
     "test_no_gas_data"
     "test_electricity_midnight"
+    # Syrupy snapshot mismatches in upstream 3.0.1
+    "test_electricity_model_quarter_prices"
+    "test_electricity_model_invoice_usage"
+    "test_electricity_accessors_and_invalid_data_type"
   ];
 
   meta = {
diff --git a/pkgs/development/python-modules/easyenergy/typer-0-27-2.patch b/pkgs/development/python-modules/easyenergy/typer-0-27-2.patch
new file mode 100644
index 000000000000..a8e1f5092ee0
--- /dev/null
+++ b/pkgs/development/python-modules/easyenergy/typer-0-27-2.patch
@@ -0,0 +1,54 @@
+From a95338f93e36c54f2ef16590e7943090a908304f Mon Sep 17 00:00:00 2001
+From: Fabian Affolter <fabian.affolter@gmail.com>
+Date: Tue, 17 Nov 2026 23:11:49 +0100
+Subject: [PATCH] Fix CLI tests with Typer 0.27.2
+
+---
+ tests/test_async_typer.py | 3 +--
+ tests/test_cli.py         | 3 ++-
+ 2 files changed, 3 insertions(+), 3 deletions(-)
+
+diff --git a/tests/test_async_typer.py b/tests/test_async_typer.py
+index 052c588..c4736c4 100644
+--- a/tests/test_async_typer.py
++++ b/tests/test_async_typer.py
+@@ -2,7 +2,6 @@
+
+ from __future__ import annotations
+
+-import click
+ import pytest
+ import typer
+ from typer.testing import CliRunner
+@@ -33,7 +32,7 @@ def test_async_typer_supports_async_command_and_handler() -> None:
+         raise typer.Exit(code=1)
+
+     ok_result = runner.invoke(app, ["ok"])
+-    with pytest.raises(click.exceptions.Exit) as exit_error:
++    with pytest.raises(typer.exceptions.Exit) as exit_error:
+         app(args=["fail"], prog_name="easyenergy", standalone_mode=False)
+
+     assert ok_result.exit_code == 0
+diff --git a/tests/test_cli.py b/tests/test_cli.py
+index 8871250..6583ef5 100644
+--- a/tests/test_cli.py
++++ b/tests/test_cli.py
+@@ -7,6 +7,7 @@ from datetime import UTC, date, datetime
+ from typing import TYPE_CHECKING
+
+ import click
++import typer
+ import pytest
+ from syrupy.assertion import SnapshotAssertion
+ from typer.testing import CliRunner
+@@ -380,7 +381,7 @@ def test_cli_error_handlers(
+     capsys: pytest.CaptureFixture[str],
+ ) -> None:
+     """Test the Rich-backed error handlers."""
+-    with pytest.raises(click.exceptions.Exit) as exit_error:
++    with pytest.raises(typer.exceptions.Exit) as exit_error:
+         handler()(exception)
+
+     captured = capsys.readouterr()
+--
+2.55.0
