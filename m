From: =?utf-8?q?Marijan_Petri=C4=8Devi=C4=87?= <marijan.petricevic94@gmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 5/6] python3Packages.aiobotocore: 3.1.1 -> 3.9.0
Date: Wed, 29 Jul 2026 22:54:14 +0000
Message-ID: <547241.patch.b68bf5940e6b@nixpkgs.nixlore.dev>
In-Reply-To: <547241@nixpkgs.nixlore.dev>
References: <547241@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/547241/commits/b68bf5940e6bc9a02881944468a4e69c120bc693
X-GitHub-Login: marijanp
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 .../python-modules/aiobotocore/default.nix    | 22 +++++++++++++++----
 1 file changed, 18 insertions(+), 4 deletions(-)

diff --git a/pkgs/development/python-modules/aiobotocore/default.nix b/pkgs/development/python-modules/aiobotocore/default.nix
index dc1d07992c2e..3dc18e819d26 100644
--- a/pkgs/development/python-modules/aiobotocore/default.nix
+++ b/pkgs/development/python-modules/aiobotocore/default.nix
@@ -2,6 +2,8 @@
   lib,
   buildPythonPackage,
   fetchFromGitHub,
+  hatch-fancy-pypi-readme,
+  hatchling,
   aiohttp,
   aioitertools,
   botocore,
@@ -18,20 +20,25 @@
   awscli,
   boto3,
   httpx,
-  setuptools,
+  docker,
+  packaging,
   pytestCheckHook,
+  pytest-mock,
+  tiny-proxy,
+  trio,
+  trustme,
 }:
 
 buildPythonPackage rec {
   pname = "aiobotocore";
-  version = "3.1.1";
+  version = "3.9.0";
   pyproject = true;
 
   src = fetchFromGitHub {
     owner = "aio-libs";
     repo = "aiobotocore";
     tag = version;
-    hash = "sha256-/Yf2rt/5FH1WiD2VV2hEksM1XleEl4YRBqGQI4GVa8Q=";
+    hash = "sha256-hF/xJGjDu6435hnusIc4L45tDmA1E2G/Yk3PCyXAxjM=";
   };
 
   # Relax version constraints: aiobotocore works with newer botocore versions
@@ -39,7 +46,8 @@ buildPythonPackage rec {
   pythonRelaxDeps = [ "botocore" ];
 
   build-system = [
-    setuptools
+    hatch-fancy-pypi-readme
+    hatchling
   ];
 
   dependencies = [
@@ -62,8 +70,14 @@ buildPythonPackage rec {
   nativeCheckInputs = [
     anyio
     dill
+    docker
     moto
+    packaging
+    pytest-mock
     time-machine
+    tiny-proxy
+    trio
+    trustme
     werkzeug
     pytestCheckHook
   ]
