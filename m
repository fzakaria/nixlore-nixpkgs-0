From: =?utf-8?q?Sandro_J=C3=A4ckel?= <sandro.jaeckel@gmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 15/93] python3Packages.snitun: 0.45.1 -> 0.47.0
Date: Wed, 02 Sep 2026 20:39:34 +0000
Message-ID: <559280.patch.f36a99347119@nixpkgs.nixlore.dev>
In-Reply-To: <559280@nixpkgs.nixlore.dev>
References: <559280@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/559280/commits/f36a9934711965579e563dc73c4bc5c00de5a25c
X-GitHub-Login: dotlambda
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Changelog: https://github.com/NabuCasa/snitun/releases/tag/0.45.2
Changelog: https://github.com/NabuCasa/snitun/releases/tag/0.46.0
Changelog: https://github.com/NabuCasa/snitun/releases/tag/0.46.1
Changelog: https://github.com/NabuCasa/snitun/releases/tag/0.47.0
Diff: https://github.com/NabuCasa/snitun/compare/0.45.1...0.47.0
---
 .../python-modules/snitun/default.nix         | 11 ++++-----
 .../snitun/fix-python-3.14-compatibility.diff | 23 -------------------
 2 files changed, 4 insertions(+), 30 deletions(-)
 delete mode 100644 pkgs/development/python-modules/snitun/fix-python-3.14-compatibility.diff

diff --git a/pkgs/development/python-modules/snitun/default.nix b/pkgs/development/python-modules/snitun/default.nix
index 1540fcaec9de..09eab22a038b 100644
--- a/pkgs/development/python-modules/snitun/default.nix
+++ b/pkgs/development/python-modules/snitun/default.nix
@@ -9,25 +9,21 @@
   pytest-codspeed,
   pytestCheckHook,
   setuptools,
+  trustme,
 }:
 
 buildPythonPackage rec {
   pname = "snitun";
-  version = "0.45.1";
+  version = "0.47.0";
   pyproject = true;
 
   src = fetchFromGitHub {
     owner = "NabuCasa";
     repo = "snitun";
     tag = version;
-    hash = "sha256-luXv5J0PUvW+AGTecwkEq+qkG1N5Ja5NbBKJ3M6HC0I=";
+    hash = "sha256-l7iXTXY6Dq1LV4ju6/WlipTSeybne33tiFYiwgy+DuM=";
   };
 
-  patches = [
-    # https://github.com/NabuCasa/snitun/pull/459
-    ./fix-python-3.14-compatibility.diff
-  ];
-
   postPatch = ''
     substituteInPlace pyproject.toml \
       --replace-fail 'version = "0.0.0"' 'version = "${version}"'
@@ -44,6 +40,7 @@ buildPythonPackage rec {
     pytest-aiohttp
     pytest-codspeed
     pytestCheckHook
+    trustme
   ];
 
   disabledTests = lib.optionals stdenv.hostPlatform.isDarwin [
diff --git a/pkgs/development/python-modules/snitun/fix-python-3.14-compatibility.diff b/pkgs/development/python-modules/snitun/fix-python-3.14-compatibility.diff
deleted file mode 100644
index b9d849f76f43..000000000000
--- a/pkgs/development/python-modules/snitun/fix-python-3.14-compatibility.diff
+++ /dev/null
@@ -1,23 +0,0 @@
-diff --git a/tests/conftest.py b/tests/conftest.py
-index 78594e7..1b9c184 100644
---- a/tests/conftest.py
-+++ b/tests/conftest.py
-@@ -5,9 +5,11 @@
- from dataclasses import dataclass, field
- from datetime import UTC, datetime, timedelta
- import logging
-+import multiprocessing
- import os
- import select
- import socket
-+import sys
- from threading import Thread
- from unittest.mock import patch
- 
-@@ -338,3 +340,6 @@ async def test_client_peer(peer_listener: PeerListener) -> AsyncGenerator[Client
-     yield Client(reader, writer)
- 
-     writer.close()
-+
-+if sys.platform == "linux":
-+    multiprocessing.set_start_method("fork", force=True)
