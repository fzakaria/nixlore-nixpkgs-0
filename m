From: "Antoine Pietri" <antoine.pietri1@gmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] python313Packages.aiohttp-client-cache: fix broken tests in 0.13.0
Date: Wed, 10 Sep 2025 08:12:52 +0000
Message-ID: <441704.patch.56cd5abfcbf3@nixpkgs.nixlore.dev>
In-Reply-To: <441704@nixpkgs.nixlore.dev>
References: <441704@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/441704/commits/56cd5abfcbf371457a9a6c6fae6be81f028c4788
X-GitHub-Login: seirl
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

- The async tests need an explicit asyncio_mode=auto flag to run.
- We ignore all the tests in test/integration/* to cover all the current
  and future tests that require an instance of the service to be
  running.
---
 .../python-modules/aiohttp-client-cache/default.nix       | 8 +++++---
 1 file changed, 5 insertions(+), 3 deletions(-)

diff --git a/pkgs/development/python-modules/aiohttp-client-cache/default.nix b/pkgs/development/python-modules/aiohttp-client-cache/default.nix
index b4f4bfdfd8b8..2537fd7393a4 100644
--- a/pkgs/development/python-modules/aiohttp-client-cache/default.nix
+++ b/pkgs/development/python-modules/aiohttp-client-cache/default.nix
@@ -12,6 +12,7 @@
   itsdangerous,
   motor,
   poetry-core,
+  pytest-asyncio,
   pytest-aiohttp,
   pytestCheckHook,
   redis,
@@ -62,18 +63,19 @@ buildPythonPackage rec {
 
   nativeCheckInputs = [
     faker
+    pytest-asyncio
     pytest-aiohttp
     pytestCheckHook
   ]
   ++ lib.flatten (builtins.attrValues optional-dependencies);
 
+  pytestFlags = [ "--asyncio-mode=auto" ];
+
   pythonImportsCheck = [ "aiohttp_client_cache" ];
 
   disabledTestPaths = [
     # Tests require running instances of the services
-    "test/integration/test_dynamodb.py"
-    "test/integration/test_redis.py"
-    "test/integration/test_sqlite.py"
+    "test/integration/*"
   ];
 
   meta = with lib; {
