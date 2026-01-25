From: "Anthony Roussel" <anthony@roussel.dev>
To: nixpkgs@nixlore.dev
Subject: [PATCH 3/6] python3Packages.aiobotocore: 2.24.2 -> 3.1.1
Date: Sun, 25 Jan 2026 22:14:39 +0000
Message-ID: <483780.patch.3cddf10715bc@nixpkgs.nixlore.dev>
In-Reply-To: <483780@nixpkgs.nixlore.dev>
References: <483780@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/483780/commits/3cddf10715bcf89b4a41e6875e30a4c0b18e8726
X-GitHub-Login: anthonyroussel
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Diff: https://github.com/aio-libs/aiobotocore/compare/2.24.2...3.1.1

Changelog: https://github.com/aio-libs/aiobotocore/blob/3.1.1/CHANGES.rst
---
 pkgs/development/python-modules/aioboto3/default.nix    | 5 +++--
 pkgs/development/python-modules/aiobotocore/default.nix | 8 ++------
 pkgs/development/python-modules/s3fs/default.nix        | 5 -----
 3 files changed, 5 insertions(+), 13 deletions(-)

diff --git a/pkgs/development/python-modules/aioboto3/default.nix b/pkgs/development/python-modules/aioboto3/default.nix
index 6632580490ed..a39ae4a170b6 100644
--- a/pkgs/development/python-modules/aioboto3/default.nix
+++ b/pkgs/development/python-modules/aioboto3/default.nix
@@ -2,6 +2,7 @@
   lib,
   aiobotocore,
   aiofiles,
+  boto3,
   buildPythonPackage,
   chalice,
   cryptography,
@@ -41,8 +42,8 @@ buildPythonPackage rec {
   dependencies = [
     aiobotocore
     aiofiles
-  ]
-  ++ aiobotocore.optional-dependencies.boto3;
+    boto3
+  ];
 
   optional-dependencies = {
     chalice = [ chalice ];
diff --git a/pkgs/development/python-modules/aiobotocore/default.nix b/pkgs/development/python-modules/aiobotocore/default.nix
index 9be2133c4040..14e53978946c 100644
--- a/pkgs/development/python-modules/aiobotocore/default.nix
+++ b/pkgs/development/python-modules/aiobotocore/default.nix
@@ -15,8 +15,6 @@
   pytest-asyncio,
   time-machine,
   werkzeug,
-  awscli,
-  boto3,
   httpx,
   setuptools,
   pytestCheckHook,
@@ -24,14 +22,14 @@
 
 buildPythonPackage rec {
   pname = "aiobotocore";
-  version = "2.24.2";
+  version = "3.1.1";
   pyproject = true;
 
   src = fetchFromGitHub {
     owner = "aio-libs";
     repo = "aiobotocore";
     tag = version;
-    hash = "sha256-Kt/+LboMMurZ00gVYSDCPLJXKPtuyXOTtOgSCUIR9Ho=";
+    hash = "sha256-/Yf2rt/5FH1WiD2VV2hEksM1XleEl4YRBqGQI4GVa8Q=";
   };
 
   # Relax version constraints: aiobotocore works with newer botocore versions
@@ -54,8 +52,6 @@ buildPythonPackage rec {
   ];
 
   optional-dependencies = {
-    awscli = [ awscli ];
-    boto3 = [ boto3 ];
     httpx = [ httpx ];
   };
 
diff --git a/pkgs/development/python-modules/s3fs/default.nix b/pkgs/development/python-modules/s3fs/default.nix
index 3cf9a73b8458..bd8defcf2ae8 100644
--- a/pkgs/development/python-modules/s3fs/default.nix
+++ b/pkgs/development/python-modules/s3fs/default.nix
@@ -43,11 +43,6 @@ buildPythonPackage rec {
     aiohttp
   ];
 
-  optional-dependencies = {
-    awscli = aiobotocore.optional-dependencies.awscli;
-    boto3 = aiobotocore.optional-dependencies.boto3;
-  };
-
   pythonImportsCheck = [ "s3fs" ];
 
   nativeCheckInputs = [
