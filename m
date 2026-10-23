From: =?utf-8?q?Sandro_J=C3=A4ckel?= <sandro.jaeckel@gmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 30/31] python3Packages.peblar: fix build with typer 0.26
Date: Fri, 23 Oct 2026 20:24:44 +0000
Message-ID: <578029.patch.d27bf8b0601f@nixpkgs.nixlore.dev>
In-Reply-To: <578029@nixpkgs.nixlore.dev>
References: <578029@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/578029/commits/d27bf8b0601fa323ac079bb705f2fc1d32ec1fe1
X-GitHub-Login: dotlambda
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 .../python-modules/peblar/default.nix         |  4 +++
 .../python-modules/peblar/typer-0.26.patch    | 30 +++++++++++++++++++
 2 files changed, 34 insertions(+)
 create mode 100644 pkgs/development/python-modules/peblar/typer-0.26.patch

diff --git a/pkgs/development/python-modules/peblar/default.nix b/pkgs/development/python-modules/peblar/default.nix
index 8c288c19b869..7bc4e92ca9c9 100644
--- a/pkgs/development/python-modules/peblar/default.nix
+++ b/pkgs/development/python-modules/peblar/default.nix
@@ -31,6 +31,10 @@ buildPythonPackage rec {
     hash = "sha256-co3440R9OVEdcLPNsBu1jz6WzZTz746IEFcyTlzNkc0=";
   };
 
+  patches = [
+    ./typer-0.26.patch
+  ];
+
   postPatch = ''
     # Upstream doesn't set a version for GitHub releases
     substituteInPlace pyproject.toml \
diff --git a/pkgs/development/python-modules/peblar/typer-0.26.patch b/pkgs/development/python-modules/peblar/typer-0.26.patch
new file mode 100644
index 000000000000..f3ac8fcad799
--- /dev/null
+++ b/pkgs/development/python-modules/peblar/typer-0.26.patch
@@ -0,0 +1,30 @@
+commit b5660786c0f054db557e8941a5ad857b54d0dbf8
+Author: Sandro Jäckel <sandro.jaeckel@gmail.com>
+Date:   Sat, 24 Oct 2026 01:49:59 +0200
+
+    Fix CLI structure test with typer 0.26
+
+diff --git a/tests/cli/test_cli.py b/tests/cli/test_cli.py
+index b9d8b42..cd8a4c5 100644
+--- a/tests/cli/test_cli.py
++++ b/tests/cli/test_cli.py
+@@ -6,9 +6,9 @@
+ from typing import TYPE_CHECKING
+ from unittest.mock import AsyncMock, MagicMock, patch
+ 
+-import click
+ import orjson
+ import pytest
++from typer.core import TyperGroup
+ from typer.main import get_command
+ from typer.testing import CliRunner
+ 
+@@ -114,7 +114,7 @@ def _invoke(
+ def test_cli_structure(snapshot: SnapshotAssertion) -> None:
+     """The CLI exposes the expected commands and options."""
+     group = get_command(cli)
+-    assert isinstance(group, click.Group)
++    assert isinstance(group, TyperGroup)
+     structure = {
+         name: sorted(param.name for param in subcommand.params)
+         for name, subcommand in sorted(group.commands.items())
