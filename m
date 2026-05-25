From: "Alexis Hildebrandt" <afh@surryhill.net>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/2] weaviate-client: fix darwin build
Date: Mon, 25 May 2026 17:03:07 +0000
Message-ID: <524101.patch.7f868b78f967@nixpkgs.nixlore.dev>
In-Reply-To: <524101@nixpkgs.nixlore.dev>
References: <524101@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/524101/commits/7f868b78f96749d36f895f0c235a48dd99429d8d
X-GitHub-Login: afh
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 .../python-modules/weaviate-client/default.nix       | 12 ++++++------
 1 file changed, 6 insertions(+), 6 deletions(-)

diff --git a/pkgs/development/python-modules/weaviate-client/default.nix b/pkgs/development/python-modules/weaviate-client/default.nix
index 86d56facfead..a053f091a3a3 100644
--- a/pkgs/development/python-modules/weaviate-client/default.nix
+++ b/pkgs/development/python-modules/weaviate-client/default.nix
@@ -21,8 +21,10 @@
   pytestCheckHook,
   pythonOlder,
   requests,
+  stdenv,
   setuptools-scm,
   validators,
+  writableTmpDirAsHomeHook,
 }:
 
 buildPythonPackage rec {
@@ -72,10 +74,10 @@ buildPythonPackage rec {
     pytest-httpserver
     pytest-asyncio
     pytestCheckHook
+    writableTmpDirAsHomeHook
   ];
 
   preCheck = ''
-    export HOME=$(mktemp -d)
     sed -i '/raw.githubusercontent.com/,+1d' test/test_util.py
     substituteInPlace pytest.ini \
       --replace-fail "--benchmark-skip" ""
@@ -97,7 +99,9 @@ buildPythonPackage rec {
 
   enabledTestPaths = [
     "test"
-    "mock_tests"
+  ]
+  ++ lib.optionals (!stdenv.hostPlatform.isDarwin) [
+    "mock_tests" # mock gRPC/HTTP servers fail to bind ports in the Darwin sandbox
   ];
 
   __darwinAllowLocalNetworking = true;
@@ -110,9 +114,5 @@ buildPythonPackage rec {
     changelog = "https://github.com/weaviate/weaviate-python-client/releases/tag/${src.tag}";
     license = lib.licenses.mit;
     maintainers = with lib.maintainers; [ happysalada ];
-    badPlatforms = [
-      # weaviate.exceptions.WeaviateGRPCUnavailableError
-      lib.systems.inspect.patterns.isDarwin
-    ];
   };
 }
