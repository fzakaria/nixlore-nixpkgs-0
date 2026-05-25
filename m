From: "Harinn" <prinn.dev@pm.me>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] python3Packages.psycopg2cffi: disable test_notify on python 3.13+
Date: Mon, 25 May 2026 18:00:59 +0000
Message-ID: <524117.patch.e35e0188ba3b@nixpkgs.nixlore.dev>
In-Reply-To: <524117@nixpkgs.nixlore.dev>
References: <524117@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/524117/commits/e35e0188ba3b013852511553f056c93ef75f6d5d
X-GitHub-Login: nixpkgs-ci
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

(cherry picked from commit b6a14fbf9f636f069222d849a11ca2968323f4c2)
---
 pkgs/development/python-modules/psycopg2cffi/default.nix | 6 ++++++
 1 file changed, 6 insertions(+)

diff --git a/pkgs/development/python-modules/psycopg2cffi/default.nix b/pkgs/development/python-modules/psycopg2cffi/default.nix
index 8f361c109dee..5f538647776e 100644
--- a/pkgs/development/python-modules/psycopg2cffi/default.nix
+++ b/pkgs/development/python-modules/psycopg2cffi/default.nix
@@ -7,6 +7,7 @@
   postgresql,
   postgresqlTestHook,
   pytestCheckHook,
+  pythonAtLeast,
   setuptools,
   six,
   stdenv,
@@ -56,6 +57,11 @@ buildPythonPackage rec {
     "testEmptyArray"
   ];
 
+  disabledTestPaths = lib.optionals (pythonAtLeast "3.13") [
+    # testutils.script_to_py3 imports lib2to3, removed in 3.13
+    "psycopg2cffi/tests/psycopg2_tests/test_notify.py"
+  ];
+
   env = {
     PGDATABASE = "psycopg2_test";
   };
