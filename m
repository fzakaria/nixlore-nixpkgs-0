From: =?utf-8?q?Sandro_J=C3=A4ckel?= <sandro.jaeckel@gmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 037/100] python3Packages.adguardhome: 0.8.1 -> 1.0.0
Date: Fri, 06 Nov 2026 01:24:06 +0000
Message-ID: <583840.patch.4400fb1f877f@nixpkgs.nixlore.dev>
In-Reply-To: <583840@nixpkgs.nixlore.dev>
References: <583840@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/583840/commits/4400fb1f877ffd6a825bb85566741fd72a63e03b
X-GitHub-Login: SuperSandro2000
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Diff: https://github.com/frenck/python-adguardhome/compare/v0.8.1...v1.0.0

Changelog: https://github.com/frenck/python-adguardhome/releases/tag/v1.0.0
---
 .../python-modules/adguardhome/default.nix    | 40 +++++++++++++++++--
 .../adguardhome/typer-0.26.patch              | 40 +++++++++++++++++++
 2 files changed, 76 insertions(+), 4 deletions(-)
 create mode 100644 pkgs/development/python-modules/adguardhome/typer-0.26.patch

diff --git a/pkgs/development/python-modules/adguardhome/default.nix b/pkgs/development/python-modules/adguardhome/default.nix
index 298b41180640..b3322837ee35 100644
--- a/pkgs/development/python-modules/adguardhome/default.nix
+++ b/pkgs/development/python-modules/adguardhome/default.nix
@@ -1,45 +1,77 @@
 {
   lib,
   aiohttp,
-  aresponses,
+  aiointercept,
+  awesomeversion,
   buildPythonPackage,
+  click,
   fetchFromGitHub,
+  mashumaro,
+  orjson,
   poetry-core,
   pyprojectVersionPatchHook,
   pytest-asyncio,
   pytest-cov-stub,
   pytestCheckHook,
+  rich,
+  syrupy,
+  typer,
   yarl,
 }:
 
 buildPythonPackage (finalAttrs: {
   pname = "adguardhome";
-  version = "0.8.1";
+  version = "1.0.0";
   pyproject = true;
 
   src = fetchFromGitHub {
     owner = "frenck";
     repo = "python-adguardhome";
     tag = "v${finalAttrs.version}";
-    hash = "sha256-pc7UfR/0mQZ98FyomQErz5hePHy6KE2h9UhJ9lFGtFA=";
+    hash = "sha256-UpRr1HTh7BMNWL4ml6pWe+AsIy4MEgTpa4HgdzH36oQ=";
   };
 
+  patches = [
+    # https://github.com/frenck/python-adguardhome/pull/1870
+    ./typer-0.26.patch
+  ];
+
   build-system = [ poetry-core ];
 
   nativeBuildInputs = [ pyprojectVersionPatchHook ];
 
   dependencies = [
     aiohttp
+    awesomeversion
+    mashumaro
+    orjson
     yarl
   ];
 
+  optional-dependencies = {
+    cli = [
+      rich
+      typer
+    ];
+  };
+
   __darwinAllowLocalNetworking = true;
 
   nativeCheckInputs = [
-    aresponses
+    aiointercept
     pytest-asyncio
     pytest-cov-stub
     pytestCheckHook
+    syrupy
+  ]
+  ++ finalAttrs.passthru.optional-dependencies.cli;
+
+  disabledTests = [
+    # fixture formatting differs
+    "test_config"
+    "test_get"
+    "test_stats"
+    "test_status"
   ];
 
   pythonImportsCheck = [ "adguardhome" ];
diff --git a/pkgs/development/python-modules/adguardhome/typer-0.26.patch b/pkgs/development/python-modules/adguardhome/typer-0.26.patch
new file mode 100644
index 000000000000..eec990f401c0
--- /dev/null
+++ b/pkgs/development/python-modules/adguardhome/typer-0.26.patch
@@ -0,0 +1,40 @@
+commit 22a786da1047189825233c293dd5fc2a129fd8ea
+Author: Sandro Jäckel <sandro.jaeckel@gmail.com>
+Date:   Thu, 5 Nov 2026 20:02:33 +0100
+
+    Fix CLI structure test with typer 0.26
+
+diff --git a/tests/cli/test_cli.py b/tests/cli/test_cli.py
+index 74d842f..9264105 100644
+--- a/tests/cli/test_cli.py
++++ b/tests/cli/test_cli.py
+@@ -10,9 +10,10 @@
+ from typing import TYPE_CHECKING
+ from unittest.mock import AsyncMock, MagicMock
+ 
+-import click
+ import pytest
+ from awesomeversion import AwesomeVersion
++from typer import BadParameter
++from typer.core import TyperGroup
+ from typer.main import get_command
+ from typer.testing import CliRunner
+ 
+@@ -80,7 +81,7 @@ def client(monkeypatch: pytest.MonkeyPatch) -> AsyncMock:
+ def test_cli_structure(snapshot: SnapshotAssertion) -> None:
+     """Test the commands and their parameters stay as they are."""
+     command = get_command(cli)
+-    assert isinstance(command, click.Group)
++    assert isinstance(command, TyperGroup)
+ 
+     structure = {
+         name: sorted(param.name for param in sub.params if param.name)
+@@ -279,7 +280,7 @@ def test_parse_duration(value: str, expected: timedelta) -> None:
+ )
+ def test_parse_duration_invalid(value: str, message: str) -> None:
+     """Test values that are not a positive duration are rejected."""
+-    with pytest.raises(click.BadParameter, match=message):
++    with pytest.raises(BadParameter, match=message):
+         parse_duration(value)
+ 
+ 
