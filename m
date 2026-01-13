From: "Amadej Kastelic" <amadejkastelic7@gmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] python3Packages.aiosql: fix darwin build
Date: Tue, 13 Jan 2026 12:45:09 +0000
Message-ID: <479669.patch.015415c9ea2e@nixpkgs.nixlore.dev>
In-Reply-To: <479669@nixpkgs.nixlore.dev>
References: <479669@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/479669/commits/015415c9ea2e1b432497bb4945b31b6cd4e906a8
X-GitHub-Login: amadejkastelic
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/development/python-modules/aiosql/default.nix | 9 +++++++++
 1 file changed, 9 insertions(+)

diff --git a/pkgs/development/python-modules/aiosql/default.nix b/pkgs/development/python-modules/aiosql/default.nix
index dae16cb778b2..511466c5c3ad 100644
--- a/pkgs/development/python-modules/aiosql/default.nix
+++ b/pkgs/development/python-modules/aiosql/default.nix
@@ -1,5 +1,6 @@
 {
   lib,
+  stdenv,
   buildPythonPackage,
   fetchFromGitHub,
   pg8000,
@@ -50,6 +51,14 @@ buildPythonPackage rec {
 
   pythonImportsCheck = [ "aiosql" ];
 
+  disabledTestPaths = lib.optionals stdenv.hostPlatform.isDarwin [
+    # Tests that require port binding fail in darwin sandbox
+    # port_for.exceptions.PortForException: Can't select a port
+    "tests/test_pg8000.py"
+    "tests/test_apsycopg3.py"
+    "tests/test_psycopg3.py"
+  ];
+
   meta = {
     description = "Simple SQL in Python";
     homepage = "https://nackjicholson.github.io/aiosql/";
