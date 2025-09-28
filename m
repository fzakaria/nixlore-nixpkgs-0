From: "Fabian Affolter" <fabian@affolter-engineering.ch>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] python313Packages.prometheus-client: 0.22.1 -> 0.23.1
Date: Sun, 28 Sep 2025 19:25:57 +0000
Message-ID: <446974.patch.6750748e09d9@nixpkgs.nixlore.dev>
In-Reply-To: <446974@nixpkgs.nixlore.dev>
References: <446974@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/446974/commits/6750748e09d99006b5a53424e3fe29b17c855847
X-GitHub-Login: fabaff
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Changelog: https://github.com/prometheus/client_python/releases/tag/v0.23.1
---
 .../prometheus-client/default.nix             | 26 ++++++++++++-------
 1 file changed, 16 insertions(+), 10 deletions(-)

diff --git a/pkgs/development/python-modules/prometheus-client/default.nix b/pkgs/development/python-modules/prometheus-client/default.nix
index 88e9c6fff24e..dc4667e5b5b3 100644
--- a/pkgs/development/python-modules/prometheus-client/default.nix
+++ b/pkgs/development/python-modules/prometheus-client/default.nix
@@ -1,35 +1,41 @@
 {
   lib,
   stdenv,
+  aiohttp,
   buildPythonPackage,
   fetchFromGitHub,
+  pytest-benchmark,
+  pytestCheckHook,
   setuptools,
   twisted,
-  pytestCheckHook,
-  pythonOlder,
 }:
 
 buildPythonPackage rec {
   pname = "prometheus-client";
-  version = "0.22.1";
+  version = "0.23.1";
   pyproject = true;
 
-  disabled = pythonOlder "3.8";
-
   src = fetchFromGitHub {
     owner = "prometheus";
     repo = "client_python";
     tag = "v${version}";
-    hash = "sha256-DEuIoVpRDJTd9qXBeHa5jrBscmGgosCKAluqCuUBzuU=";
+    hash = "sha256-sCtLokMscfuZrQVN3ok36wlnwUb+Qukkepnzs611/kU=";
   };
 
-  build-system = [ setuptools ];
+  __darwinAllowLocalNetworking = true;
 
-  optional-dependencies.twisted = [ twisted ];
+  build-system = [ setuptools ];
 
-  __darwinAllowLocalNetworking = true;
+  optional-dependencies = {
+    aiohttp = [ aiohttp ];
+    twisted = [ twisted ];
+  };
 
-  nativeCheckInputs = [ pytestCheckHook ] ++ lib.flatten (lib.attrValues optional-dependencies);
+  nativeCheckInputs = [
+    pytest-benchmark
+    pytestCheckHook
+  ]
+  ++ lib.flatten (lib.attrValues optional-dependencies);
 
   pythonImportsCheck = [ "prometheus_client" ];
 
