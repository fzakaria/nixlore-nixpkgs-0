From: "Fabian Affolter" <mail@fabian-affolter.ch>
To: nixpkgs@nixlore.dev
Subject: [PATCH 015/100] python3Packages.smart-open: 7.5.0 -> 8.0.1
Date: Tue, 18 Aug 2026 19:11:30 +0000
Message-ID: <554025.patch.7db2b30c467b@nixpkgs.nixlore.dev>
In-Reply-To: <554025@nixpkgs.nixlore.dev>
References: <554025@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/554025/commits/7db2b30c467bceeb8b472c632cc98f7a38308fbd
X-GitHub-Login: dotlambda
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Diff: https://github.com/RaRe-Technologies/smart_open/compare/v7.5.0...v8.0.1

Changelog: https://github.com/piskvorky/smart_open/releases/tag/v8.0.1
---
 .../python-modules/smart-open/default.nix     | 29 ++++++++++---------
 1 file changed, 16 insertions(+), 13 deletions(-)

diff --git a/pkgs/development/python-modules/smart-open/default.nix b/pkgs/development/python-modules/smart-open/default.nix
index 29cf71efd35f..3899aea4dbc8 100644
--- a/pkgs/development/python-modules/smart-open/default.nix
+++ b/pkgs/development/python-modules/smart-open/default.nix
@@ -1,39 +1,40 @@
 {
   lib,
-  backports-zstd,
-  buildPythonPackage,
-  fetchFromGitHub,
   awscli2,
   azure-common,
   azure-core,
   azure-storage-blob,
+  backports-zstd,
   boto3,
+  buildPythonPackage,
+  fetchFromGitHub,
   google-cloud-storage,
-  requests,
+  lz4,
   moto,
   numpy,
   paramiko,
+  pyopenssl,
   pytest-cov-stub,
   pytest-timeout,
   pytest-xdist,
   pytestCheckHook,
-  pyopenssl,
+  requests,
   responses,
-  setuptools,
   setuptools-scm,
+  setuptools,
   wrapt,
 }:
 
-buildPythonPackage rec {
+buildPythonPackage (finalAttrs: {
   pname = "smart-open";
-  version = "7.5.0";
+  version = "8.0.1";
   pyproject = true;
 
   src = fetchFromGitHub {
     owner = "RaRe-Technologies";
     repo = "smart_open";
-    tag = "v${version}";
-    hash = "sha256-MKQvvz75PBUZwQ9e/vR+XGdaT+pD2agZtdHOV0Gw9Kk=";
+    tag = "v${finalAttrs.version}";
+    hash = "sha256-Qr2GzmRDCCvR6Q/msSC8F2i8EDYmCIuQP8f593aIisI=";
   };
 
   build-system = [
@@ -52,6 +53,7 @@ buildPythonPackage rec {
       azure-core
     ];
     http = [ requests ];
+    lz4 = [ lz4 ];
     webhdfs = [ requests ];
     ssh = [ paramiko ];
     zst = [ backports-zstd ];
@@ -71,7 +73,7 @@ buildPythonPackage rec {
     responses
   ]
   ++ moto.optional-dependencies.server
-  ++ lib.concatAttrValues optional-dependencies;
+  ++ lib.flatten (builtins.attrValues finalAttrs.passthru.optional-dependencies);
 
   enabledTestPaths = [ "tests" ];
 
@@ -84,9 +86,10 @@ buildPythonPackage rec {
   ];
 
   meta = {
-    changelog = "https://github.com/piskvorky/smart_open/releases/tag/${src.tag}";
     description = "Library for efficient streaming of very large file";
     homepage = "https://github.com/piskvorky/smart_open";
+    changelog = "https://github.com/piskvorky/smart_open/releases/tag/${finalAttrs.src.tag}";
     license = lib.licenses.mit;
+    maintainers = [ ];
   };
-}
+})
