From: =?utf-8?q?Sandro_J=C3=A4ckel?= <sandro.jaeckel@gmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 4/7] python3Packages.jsonpath-python: use pytest-benchmark-stub
Date: Sat, 07 Nov 2026 03:07:24 +0000
Message-ID: <584255.patch.4a711c7ec498@nixpkgs.nixlore.dev>
In-Reply-To: <584255@nixpkgs.nixlore.dev>
References: <584255@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/584255/commits/4a711c7ec498bc5bc898d74e067bb27e059c27f6
X-GitHub-Login: SuperSandro2000
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 .../development/python-modules/jsonpath-python/default.nix | 7 +++----
 1 file changed, 3 insertions(+), 4 deletions(-)

diff --git a/pkgs/development/python-modules/jsonpath-python/default.nix b/pkgs/development/python-modules/jsonpath-python/default.nix
index 9f101e305b87..f45a16f7ff00 100644
--- a/pkgs/development/python-modules/jsonpath-python/default.nix
+++ b/pkgs/development/python-modules/jsonpath-python/default.nix
@@ -4,7 +4,7 @@
   hatchling,
   lib,
   pytestCheckHook,
-  pytest-benchmark,
+  pytest-benchmark-stub,
 }:
 buildPythonPackage rec {
   pname = "jsonpath-python";
@@ -17,10 +17,9 @@ buildPythonPackage rec {
   };
   build-system = [ hatchling ];
   nativeCheckInputs = [
-    pytest-benchmark
+    pytest-benchmark-stub
     pytestCheckHook
-  ]
-  ++ pytest-benchmark.optional-dependencies.histogram;
+  ];
   pythonImportsCheck = [ "jsonpath" ];
 
   meta = {
