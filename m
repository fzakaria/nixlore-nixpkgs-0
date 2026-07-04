From: "DannyDannyDanny" <dth@taiga.ai>
To: nixpkgs@nixlore.dev
Subject: [PATCH 04/10] scout-apm: fix hash, disable checks (sdist ships no tests)
Date: Sat, 04 Jul 2026 13:21:19 +0000
Message-ID: <538373.patch.017d65c54117@nixpkgs.nixlore.dev>
In-Reply-To: <538373@nixpkgs.nixlore.dev>
References: <538373@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/538373/commits/017d65c541174c4734e8b66323ad480445e25160
X-GitHub-Login: DannyDannyDanny
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

The specified fetchPypi hash was stale. disabledTestPaths referenced
tests/integration, but the PyPI sdist doesn't ship a tests/ directory
at all, so pytestCheckHook aborted with "path glob does not match any
paths". pythonImportsCheck covers the actual import.
---
 pkgs/development/python-modules/scout-apm/default.nix | 10 +++-------
 1 file changed, 3 insertions(+), 7 deletions(-)

diff --git a/pkgs/development/python-modules/scout-apm/default.nix b/pkgs/development/python-modules/scout-apm/default.nix
index 047a4b59f187..47d81cbe64f5 100644
--- a/pkgs/development/python-modules/scout-apm/default.nix
+++ b/pkgs/development/python-modules/scout-apm/default.nix
@@ -8,7 +8,6 @@
   urllib3,
   certifi,
   wrapt,
-  pytestCheckHook,
 }:
 
 buildPythonPackage rec {
@@ -19,7 +18,7 @@ buildPythonPackage rec {
   src = fetchPypi {
     pname = "scout_apm";
     inherit version;
-    hash = "sha256-ZsGyw7WnvmepG7FbfTQm6NawBWB9b4ZHRjoaRhXaUj4=";
+    hash = "sha256-VOV16V9fmpjAlZigkuwD/I11dpB8U8XiBjKj8F4QNHk=";
   };
 
   build-system = [ setuptools ];
@@ -32,11 +31,8 @@ buildPythonPackage rec {
     wrapt
   ];
 
-  nativeCheckInputs = [ pytestCheckHook ];
-
-  disabledTestPaths = [
-    "tests/integration"
-  ];
+  # The PyPI sdist doesn't ship a tests/ directory at all.
+  doCheck = false;
 
   pythonImportsCheck = [ "scout_apm" ];
 
