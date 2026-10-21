From: "Yureka" <yureka@cyberchaos.dev>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] python3.pkgs.elgato: fix build
Date: Wed, 21 Oct 2026 18:13:54 +0000
Message-ID: <576939.patch.4c8e3d5397a1@nixpkgs.nixlore.dev>
In-Reply-To: <576939@nixpkgs.nixlore.dev>
References: <576939@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/576939/commits/4c8e3d5397a1c9c197a83b51c131e67641551598
X-GitHub-Login: yuyuyureka
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 .../python-modules/elgato/default.nix         |  6 ++++
 .../python-modules/elgato/typer-0-27-2.patch  | 32 +++++++++++++++++++
 2 files changed, 38 insertions(+)
 create mode 100644 pkgs/development/python-modules/elgato/typer-0-27-2.patch

diff --git a/pkgs/development/python-modules/elgato/default.nix b/pkgs/development/python-modules/elgato/default.nix
index 0ef5b6e47a6e..1293e7545a71 100644
--- a/pkgs/development/python-modules/elgato/default.nix
+++ b/pkgs/development/python-modules/elgato/default.nix
@@ -4,6 +4,7 @@
   aioresponses,
   buildPythonPackage,
   cryptography,
+  click,
   fetchFromGitHub,
   mashumaro,
   orjson,
@@ -31,6 +32,10 @@ buildPythonPackage (finalAttrs: {
     hash = "sha256-Dnbz3ssvxX2nR17W0UP2zW6rebbinr5JeI2tfwjl6o4=";
   };
 
+  patches = [
+    ./typer-0-27-2.patch
+  ];
+
   nativeBuildInputs = [ pyprojectVersionPatchHook ];
 
   build-system = [ poetry-core ];
@@ -38,6 +43,7 @@ buildPythonPackage (finalAttrs: {
   dependencies = [
     aiohttp
     cryptography
+    click
     mashumaro
     orjson
     yarl
diff --git a/pkgs/development/python-modules/elgato/typer-0-27-2.patch b/pkgs/development/python-modules/elgato/typer-0-27-2.patch
new file mode 100644
index 000000000000..b29f8b7c4908
--- /dev/null
+++ b/pkgs/development/python-modules/elgato/typer-0-27-2.patch
@@ -0,0 +1,32 @@
+From da067079c2f7840a8dc11bf1ad8464cf7b2d90da Mon Sep 17 00:00:00 2001
+From: Jamie Magee <jamie.magee@gmail.com>
+Date: Tue, 20 Oct 2026 16:16:15 -0700
+Subject: [PATCH] Fix CLI tests with Typer 0.27.2
+
+---
+ tests/cli/test_cli.py | 4 ++--
+ 1 file changed, 2 insertions(+), 2 deletions(-)
+
+diff --git a/tests/cli/test_cli.py b/tests/cli/test_cli.py
+index c99d0174..53dda183 100644
+--- a/tests/cli/test_cli.py
++++ b/tests/cli/test_cli.py
+@@ -7,8 +7,8 @@
+ from typing import TYPE_CHECKING
+ from unittest.mock import AsyncMock, MagicMock, patch
+ 
+-import click
+ import pytest
++from typer.core import TyperGroup
+ from typer.main import get_command
+ from typer.testing import CliRunner
+ from zeroconf import ServiceStateChange
+@@ -109,7 +109,7 @@ def light_state_off() -> dict:
+ def test_cli_structure(snapshot: SnapshotAssertion) -> None:
+     """The CLI exposes the expected commands and options."""
+     group = get_command(cli)
+-    assert isinstance(group, click.Group)
++    assert isinstance(group, TyperGroup)
+     structure = {
+         name: sorted(param.name for param in subcommand.params)
+         for name, subcommand in sorted(group.commands.items())
