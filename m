From: "Hythera" <87016780+Hythera@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] python3Packages.valkey: fix tests with valkey 9.1.0
Date: Mon, 15 Jun 2026 15:00:44 +0000
Message-ID: <531982.patch.92c9e62f1b73@nixpkgs.nixlore.dev>
In-Reply-To: <531982@nixpkgs.nixlore.dev>
References: <531982@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/531982/commits/92c9e62f1b736c8964b0c00a044968d1938c2b77
X-GitHub-Login: Hythera
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 .../python-modules/valkey/default.nix          | 18 +++++++++++++++++-
 1 file changed, 17 insertions(+), 1 deletion(-)

diff --git a/pkgs/development/python-modules/valkey/default.nix b/pkgs/development/python-modules/valkey/default.nix
index 5674542e9016..e1c56cddc788 100644
--- a/pkgs/development/python-modules/valkey/default.nix
+++ b/pkgs/development/python-modules/valkey/default.nix
@@ -45,6 +45,11 @@ buildPythonPackage rec {
       url = "https://github.com/valkey-io/valkey-py/commit/c01505e547f614f278b882a016557b6ed652bb9f.patch";
       hash = "sha256-rvA65inIioqdc+QV4KaaUv1I/TMZUq0TWaFJcJiy8NU=";
     })
+    (fetchpatch {
+      # valkey 9.1.0 compat
+      url = "https://github.com/valkey-io/valkey-py/commit/046c7fb9e8260c2d69d05141b1519903c4e40efe.patch";
+      hash = "sha256-/yN1y0hbmBR6o6ab4h0qkn/qhU6jASOIeqWhxUi5w/I=";
+    })
   ];
 
   build-system = [ setuptools ];
@@ -103,7 +108,18 @@ buildPythonPackage rec {
     "test_valkey_from_pool"
   ];
 
-  disabledTestPaths = lib.optionals stdenv.hostPlatform.isDarwin [
+  disabledTestPaths = [
+    # The test hook runs Valkey without any modules loaded.
+    "tests/test_asyncio/test_bloom.py"
+    "tests/test_asyncio/test_json.py"
+    "tests/test_asyncio/test_search.py"
+    "tests/test_asyncio/test_timeseries.py"
+    "tests/test_bloom.py"
+    "tests/test_json.py"
+    "tests/test_search.py"
+    "tests/test_timeseries.py"
+  ]
+  ++ lib.optionals stdenv.hostPlatform.isDarwin [
     # AttributeError: Can't get local object 'TestMultiprocessing.test_valkey_client.<locals>.target'
     "tests/test_multiprocessing.py"
   ];
