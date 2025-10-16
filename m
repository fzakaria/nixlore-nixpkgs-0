From: "Martin Weinelt" <hexa@darmstadt.ccc.de>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] python3Packages.uvloop: 0.21.0 -> 0.22.0
Date: Thu, 16 Oct 2025 21:06:17 +0000
Message-ID: <452730.patch.9d1e30379d26@nixpkgs.nixlore.dev>
In-Reply-To: <452730@nixpkgs.nixlore.dev>
References: <452730@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/452730/commits/9d1e30379d26b0049c6eaba1e939242d57f31aa1
X-GitHub-Login: mweinelt
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

https://github.com/MagicStack/uvloop/releases/tag/v0.22.0
---
 .../python-modules/uvloop/default.nix         | 30 ++++++-------------
 1 file changed, 9 insertions(+), 21 deletions(-)

diff --git a/pkgs/development/python-modules/uvloop/default.nix b/pkgs/development/python-modules/uvloop/default.nix
index 9c4be78c1c72..63251d02f9cf 100644
--- a/pkgs/development/python-modules/uvloop/default.nix
+++ b/pkgs/development/python-modules/uvloop/default.nix
@@ -3,7 +3,7 @@
   stdenv,
   buildPythonPackage,
   pythonOlder,
-  fetchPypi,
+  fetchFromGitHub,
   fetchpatch,
 
   # build-system
@@ -21,30 +21,16 @@
 
 buildPythonPackage rec {
   pname = "uvloop";
-  version = "0.21.0";
+  version = "0.22.0";
   pyproject = true;
 
-  disabled = pythonOlder "3.8";
-
-  src = fetchPypi {
-    inherit pname version;
-    hash = "sha256-O/ErD9poRHgGp62Ee/pZFhMXcnXTW2ckse5XP6o3BOM=";
+  src = fetchFromGitHub {
+    owner = "MagicStack";
+    repo = "uvloop";
+    tag = "v${version}";
+    hash = "sha256-LAOa+Oshssy4ZHl4eE6dn2DeZQ9d5tRDV5Hv9BCJJ3c=";
   };
 
-  patches = [
-    # fix test failures on Python 3.13
-    # (remove on next update)
-    (fetchpatch {
-      url = "https://github.com/MagicStack/uvloop/commit/96b7ed31afaf02800d779a395591da6a2c8c50e1.patch";
-      hash = "sha256-Nbe3BuIuwlylll5fIYij+OiP90ZeFNI0GKHK9SwWRk8=";
-      excludes = [ ".github/workflows/tests.yml" ];
-    })
-    (fetchpatch {
-      url = "https://github.com/MagicStack/uvloop/commit/56807922f847ddac231a53d5b03eef70092b987c.patch";
-      hash = "sha256-X5Ob1t/CRy9csw2JrWvwS55G6qTqZhIuGLTy83O03GU=";
-    })
-  ];
-
   postPatch = ''
     rm -rf vendor
 
@@ -82,6 +68,8 @@ buildPythonPackage rec {
     "tests/test_dns.py"
     # Asserts on exact wording of error message
     "tests/test_tcp.py::Test_AIO_TCP::test_create_connection_open_con_addr"
+    # ConnectionAbortedError: SSL handshake is taking longer than 15.0 seconds
+    "tests/test_tcp.py::Test_AIO_TCPSSL::test_create_connection_ssl_1"
   ]
   ++ lib.optionals (pythonOlder "3.11") [
     "tests/test_tcp.py::Test_UV_TCPSSL::test_create_connection_ssl_failed_certificat"
