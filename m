From: "Fabian Affolter" <mail@fabian-affolter.ch>
To: nixpkgs@nixlore.dev
Subject: [PATCH 3/4] python3Packages.twentemilieu: add patch for typer
Date: Tue, 17 Nov 2026 22:44:49 +0000
Message-ID: <589667.patch.4f72e8cd10da@nixpkgs.nixlore.dev>
In-Reply-To: <589667@nixpkgs.nixlore.dev>
References: <589667@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/589667/commits/4f72e8cd10dadca4a9ec51715f8ae2a66f161ed1
X-GitHub-Login: fabaff
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 .../python-modules/twentemilieu/default.nix   |  2 ++
 .../twentemilieu/typer-0-27-2.patch           | 33 +++++++++++++++++++
 2 files changed, 35 insertions(+)
 create mode 100644 pkgs/development/python-modules/twentemilieu/typer-0-27-2.patch

diff --git a/pkgs/development/python-modules/twentemilieu/default.nix b/pkgs/development/python-modules/twentemilieu/default.nix
index 788f5770badf..8ac67704bfed 100644
--- a/pkgs/development/python-modules/twentemilieu/default.nix
+++ b/pkgs/development/python-modules/twentemilieu/default.nix
@@ -26,6 +26,8 @@ buildPythonPackage (finalAttrs: {
     hash = "sha256-RSUKluCE66oA0QbPlJ3niIuewvBxPmj18ZCUBNCFr4o=";
   };
 
+  patches = [ ./typer-0-27-2.patch ];
+
   postPatch = ''
     # Upstream is creating GitHub releases without version
     substituteInPlace pyproject.toml \
diff --git a/pkgs/development/python-modules/twentemilieu/typer-0-27-2.patch b/pkgs/development/python-modules/twentemilieu/typer-0-27-2.patch
new file mode 100644
index 000000000000..180afc07567c
--- /dev/null
+++ b/pkgs/development/python-modules/twentemilieu/typer-0-27-2.patch
@@ -0,0 +1,33 @@
+From 6e7b02d54641aefcaa78633476bd50eeb7da9733 Mon Sep 17 00:00:00 2001
+From: Fabian Affolter <mail@fabian-affolter.ch>
+Date: Wed, 18 Nov 2026 00:47:55 +0100
+Subject: [PATCH] Fix CLI tests with Typer 0.27.2
+
+---
+ tests/cli/test_cli.py | 4 ++--
+ 1 file changed, 2 insertions(+), 2 deletions(-)
+
+diff --git a/tests/cli/test_cli.py b/tests/cli/test_cli.py
+index a6ec5b7..4b9a1e4 100644
+--- a/tests/cli/test_cli.py
++++ b/tests/cli/test_cli.py
+@@ -6,7 +6,7 @@ from __future__ import annotations
+ from typing import TYPE_CHECKING
+ from unittest.mock import AsyncMock, MagicMock, patch
+
+-import click
++from typer.core import TyperGroup
+ import pytest
+ from typer.main import get_command
+ from typer.testing import CliRunner
+@@ -73,7 +73,7 @@ def test_cli_structure(snapshot: SnapshotAssertion) -> None:
+     detection and is therefore environment-sensitive).
+     """
+     group = get_command(cli)
+-    assert isinstance(group, click.Group)
++    assert isinstance(group, TyperGroup)
+     structure = {
+         name: sorted(param.name for param in subcommand.params)
+         for name, subcommand in sorted(group.commands.items())
+--
+2.55.0
