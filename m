From: "Fabian Affolter" <mail@fabian-affolter.ch>
To: nixpkgs@nixlore.dev
Subject: [PATCH 084/100] python3Packages.aiobotocore: 3.1.1 -> 3.9.1
Date: Wed, 07 Oct 2026 18:13:19 +0000
Message-ID: <571450.patch.43ffb032bf6f@nixpkgs.nixlore.dev>
In-Reply-To: <571450@nixpkgs.nixlore.dev>
References: <571450@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/571450/commits/43ffb032bf6f3249cdf96e2f9c7c2e0b2d7a9399
X-GitHub-Login: attilaolah
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Changelog: https://github.com/aio-libs/aiobotocore/blob/3.9.1/CHANGES.rst
---
 .../python-modules/aiobotocore/default.nix    | 42 +++++++++++--------
 1 file changed, 25 insertions(+), 17 deletions(-)

diff --git a/pkgs/development/python-modules/aiobotocore/default.nix b/pkgs/development/python-modules/aiobotocore/default.nix
index dc1d07992c2e..4e5a08530b4e 100644
--- a/pkgs/development/python-modules/aiobotocore/default.nix
+++ b/pkgs/development/python-modules/aiobotocore/default.nix
@@ -1,37 +1,41 @@
 {
   lib,
-  buildPythonPackage,
-  fetchFromGitHub,
   aiohttp,
   aioitertools,
-  botocore,
-  python-dateutil,
-  jmespath,
-  multidict,
-  urllib3,
-  wrapt,
   anyio,
-  dill,
-  moto,
-  time-machine,
-  werkzeug,
   awscli,
   boto3,
+  botocore,
+  buildPythonPackage,
+  dill,
+  fetchFromGitHub,
+  hatch-fancy-pypi-readme,
+  hatchling,
   httpx,
-  setuptools,
+  jmespath,
+  moto,
+  multidict,
+  pytest-mock,
   pytestCheckHook,
+  python-dateutil,
+  time-machine,
+  tiny-proxy,
+  trustme,
+  urllib3,
+  werkzeug,
+  wrapt,
 }:
 
 buildPythonPackage rec {
   pname = "aiobotocore";
-  version = "3.1.1";
+  version = "3.9.1";
   pyproject = true;
 
   src = fetchFromGitHub {
     owner = "aio-libs";
     repo = "aiobotocore";
     tag = version;
-    hash = "sha256-/Yf2rt/5FH1WiD2VV2hEksM1XleEl4YRBqGQI4GVa8Q=";
+    hash = "sha256-VlQS47FmjFHq3Q2VGa4nGPPnG7qhFgEVxovhCuh7rxI=";
   };
 
   # Relax version constraints: aiobotocore works with newer botocore versions
@@ -39,7 +43,8 @@ buildPythonPackage rec {
   pythonRelaxDeps = [ "botocore" ];
 
   build-system = [
-    setuptools
+    hatch-fancy-pypi-readme
+    hatchling
   ];
 
   dependencies = [
@@ -63,9 +68,12 @@ buildPythonPackage rec {
     anyio
     dill
     moto
+    pytest-mock
+    pytestCheckHook
     time-machine
+    tiny-proxy
+    trustme
     werkzeug
-    pytestCheckHook
   ]
   ++ moto.optional-dependencies.server;
 
