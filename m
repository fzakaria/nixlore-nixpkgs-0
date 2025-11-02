From: =?utf-8?q?Vladim=C3=ADr_=C4=8Cun=C3=A1t?= <v@cunat.cz>
To: nixpkgs@nixlore.dev
Subject: [PATCH 100/100] python3Packages.aiohttp: drop patch included in 3.13.2
Date: Sun, 02 Nov 2025 20:07:07 +0000
Message-ID: <457894.patch.e20213f2d0d7@nixpkgs.nixlore.dev>
In-Reply-To: <457894@nixpkgs.nixlore.dev>
References: <457894@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/457894/commits/e20213f2d0d71dabae72381411aaa5cffeca6aca
X-GitHub-Login: vcunat
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

This was forgotten during the update in bbf20cd77847ee.
---
 .../python-modules/aiohttp/default.nix        |  4 ----
 .../python-modules/aiohttp/remove-isal.patch  | 21 -------------------
 2 files changed, 25 deletions(-)
 delete mode 100644 pkgs/development/python-modules/aiohttp/remove-isal.patch

diff --git a/pkgs/development/python-modules/aiohttp/default.nix b/pkgs/development/python-modules/aiohttp/default.nix
index d481ea44be06..35d176e3f70b 100644
--- a/pkgs/development/python-modules/aiohttp/default.nix
+++ b/pkgs/development/python-modules/aiohttp/default.nix
@@ -61,10 +61,6 @@ buildPythonPackage rec {
     hash = "sha256-LqYGrrWgSZazk0hjQvTFwqtU/PtMEaPi+m1Ya8Ds+pU=";
   };
 
-  patches = lib.optionals (!lib.meta.availableOn stdenv.hostPlatform isa-l) [
-    ./remove-isal.patch
-  ];
-
   postPatch = ''
     rm -r vendor
     patchShebangs tools
diff --git a/pkgs/development/python-modules/aiohttp/remove-isal.patch b/pkgs/development/python-modules/aiohttp/remove-isal.patch
deleted file mode 100644
index 4a91fca368ae..000000000000
--- a/pkgs/development/python-modules/aiohttp/remove-isal.patch
+++ /dev/null
@@ -1,21 +0,0 @@
-diff --git a/tests/conftest.py b/tests/conftest.py
-index 62fb04f2e..bb5b279dd 100644
---- a/tests/conftest.py
-+++ b/tests/conftest.py
-@@ -12,7 +12,6 @@ from typing import Any, AsyncIterator, Callable, Generator, Iterator
- from unittest import mock
- from uuid import uuid4
- 
--import isal.isal_zlib
- import pytest
- import zlib_ng.zlib_ng
- from blockbuster import blockbuster_ctx
-@@ -333,7 +332,7 @@ def unused_port_socket() -> Generator[socket.socket, None, None]:
-         s.close()
- 
- 
--@pytest.fixture(params=[zlib, zlib_ng.zlib_ng, isal.isal_zlib])
-+@pytest.fixture(params=[zlib, zlib_ng.zlib_ng])
- def parametrize_zlib_backend(
-     request: pytest.FixtureRequest,
- ) -> Generator[None, None, None]:
