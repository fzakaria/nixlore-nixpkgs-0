From: "mulatta" <67085791+mulatta@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] python3Packages.pyarrow: disable test_timezone_absent on Darwin
Date: Thu, 29 Jan 2026 09:34:46 +0000
Message-ID: <485004.patch.0edceddad10f@nixpkgs.nixlore.dev>
In-Reply-To: <485004@nixpkgs.nixlore.dev>
References: <485004@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/485004/commits/0edceddad10f2877f73ccad99403aa65e0a0489a
X-GitHub-Login: mulatta
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

TZDIR handling differs on Darwin; test assumes /usr/share/zoneinfo fallback
which doesn't apply on macOS.
---
 pkgs/development/python-modules/pyarrow/default.nix | 2 ++
 1 file changed, 2 insertions(+)

diff --git a/pkgs/development/python-modules/pyarrow/default.nix b/pkgs/development/python-modules/pyarrow/default.nix
index e1f657ff0aac..674ccd3536a0 100644
--- a/pkgs/development/python-modules/pyarrow/default.nix
+++ b/pkgs/development/python-modules/pyarrow/default.nix
@@ -111,6 +111,8 @@ buildPythonPackage rec {
     "pyarrow/tests/test_cpp_internals.py::test_pyarrow_include"
     # Searches for TZDATA in /usr.
     "pyarrow/tests/test_orc.py::test_example_using_json"
+    # TZDIR handling differs on Darwin; test assumes /usr/share/zoneinfo
+    "pyarrow/tests/test_orc.py::test_timezone_absent"
     # AssertionError: assert 'Europe/Monaco' == 'Europe/Paris'
     "pyarrow/tests/test_types.py::test_dateutil_tzinfo_to_string"
     # These fail with xxx_fixture not found.
