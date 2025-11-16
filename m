From: =?utf-8?q?Robert_Sch=C3=BCtz?= <nix@dotlambda.de>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] python3Packages.persist-queue: 1.0.0 -> 1.1.0
Date: Sun, 16 Nov 2025 20:59:43 +0000
Message-ID: <462371.patch.a988dfce3255@nixpkgs.nixlore.dev>
In-Reply-To: <462371@nixpkgs.nixlore.dev>
References: <462371@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/462371/commits/a988dfce3255375118dac11375b6af003961c79f
X-GitHub-Login: dotlambda
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Diff: https://github.com/peter-wangxu/persist-queue/compare/v1.0.0...v1.1.0

Changelog: https://github.com/peter-wangxu/persist-queue/releases/tag/v1.1.0
---
 .../python-modules/persist-queue/default.nix  | 68 +++++++++++--------
 1 file changed, 39 insertions(+), 29 deletions(-)

diff --git a/pkgs/development/python-modules/persist-queue/default.nix b/pkgs/development/python-modules/persist-queue/default.nix
index bbadd55d3afe..72c662c2680f 100644
--- a/pkgs/development/python-modules/persist-queue/default.nix
+++ b/pkgs/development/python-modules/persist-queue/default.nix
@@ -1,48 +1,58 @@
 {
   lib,
+  aiofiles,
+  aiosqlite,
   buildPythonPackage,
-  fetchPypi,
-  pythonOlder,
-  nose2,
-  msgpack,
   cbor2,
+  dbutils,
+  fetchFromGitHub,
+  msgpack,
+  pymysql,
+  pytest-asyncio,
+  pytestCheckHook,
+  setuptools,
 }:
 
 buildPythonPackage rec {
   pname = "persist-queue";
-  version = "1.0.0";
-  format = "setuptools";
-
-  src = fetchPypi {
-    inherit pname version;
-    hash = "sha256-P/t0aQLTAj/QnrRol2Cf3ubHexZB8Z4vyNmNdEvfyEU=";
+  version = "1.1.0";
+  pyproject = true;
+
+  src = fetchFromGitHub {
+    owner = "peter-wangxu";
+    repo = "persist-queue";
+    tag = "v${version}";
+    hash = "sha256-8LtXTpwAk71sjxvZudwk+4P4ohlWC0zagr5F8PTkTwk=";
   };
 
-  disabled = pythonOlder "3.6";
+  build-system = [ setuptools ];
+
+  optional-dependencies = {
+    async = [
+      aiofiles
+      aiosqlite
+    ];
+    extra = [
+      cbor2
+      dbutils
+      msgpack
+      pymysql
+    ];
+  };
 
   nativeCheckInputs = [
-    nose2
-    msgpack
-    cbor2
-  ];
-
-  checkPhase = ''
-    runHook preCheck
-
-    # Don't run MySQL tests, as they require a MySQL server running
-    rm persistqueue/tests/test_mysqlqueue.py
-
-    nose2
-
-    runHook postCheck
-  '';
+    pytest-asyncio
+    pytestCheckHook
+  ]
+  ++ lib.flatten (lib.attrValues optional-dependencies);
 
   pythonImportsCheck = [ "persistqueue" ];
 
-  meta = with lib; {
+  meta = {
+    changelog = "https://github.com/peter-wangxu/persist-queue/releases/tag/${src.tag}";
     description = "Thread-safe disk based persistent queue in Python";
     homepage = "https://github.com/peter-wangxu/persist-queue";
-    license = licenses.bsd3;
-    maintainers = with maintainers; [ huantian ];
+    license = lib.licenses.bsd3;
+    maintainers = with lib.maintainers; [ huantian ];
   };
 }
