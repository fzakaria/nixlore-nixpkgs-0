From: "Martin Weinelt" <hexa@darmstadt.ccc.de>
To: nixpkgs@nixlore.dev
Subject: [PATCH 018/100] python3Packages.ha-iotawattpy: 0.1.2 -> 0.2.1
Date: Wed, 05 Aug 2026 17:37:24 +0000
Message-ID: <549606.patch.9411745672c5@nixpkgs.nixlore.dev>
In-Reply-To: <549606@nixpkgs.nixlore.dev>
References: <549606@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/549606/commits/9411745672c5bbf2bb9861fef63ff0b61b24cd89
X-GitHub-Login: mweinelt
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 .../python-modules/ha-iotawattpy/default.nix  | 28 +++++++++++++------
 1 file changed, 19 insertions(+), 9 deletions(-)

diff --git a/pkgs/development/python-modules/ha-iotawattpy/default.nix b/pkgs/development/python-modules/ha-iotawattpy/default.nix
index 4fe401a0db48..b8a911960a5f 100644
--- a/pkgs/development/python-modules/ha-iotawattpy/default.nix
+++ b/pkgs/development/python-modules/ha-iotawattpy/default.nix
@@ -1,27 +1,37 @@
 {
   lib,
   buildPythonPackage,
-  fetchPypi,
+  fetchFromGitHub,
   httpx,
-  setuptools,
+  hatchling,
   pytestCheckHook,
+  pytest-asyncio,
+  pytest-cov-stub,
+  respx,
 }:
 
 buildPythonPackage (finalAttrs: {
   pname = "ha-iotawattpy";
-  version = "0.1.2";
+  version = "0.2.1";
   pyproject = true;
 
-  src = fetchPypi {
-    inherit (finalAttrs) pname version;
-    hash = "sha256-eMsBEbmENjbJME9Gzo4O9LbGo1i0MP0IuwLUAYqxbI8=";
+  src = fetchFromGitHub {
+    owner = "home-assistant-libs";
+    repo = "iotawattpy";
+    tag = "v${finalAttrs.version}";
+    hash = "sha256-yPWQisSBeAGx5bTCXq6HeJmH06Frk7zlP+9kpoOHTOo=";
   };
 
-  build-system = [ setuptools ];
+  build-system = [ hatchling ];
 
-  propagatedBuildInputs = [ httpx ];
+  dependencies = [ httpx ];
 
-  nativeCheckInputs = [ pytestCheckHook ];
+  nativeCheckInputs = [
+    pytestCheckHook
+    pytest-asyncio
+    pytest-cov-stub
+    respx
+  ];
 
   pythonImportsCheck = [ "iotawattpy" ];
 
