From: "K900" <me@0upti.me>
To: nixpkgs@nixlore.dev
Subject: [PATCH 2/2] treewide: relax protobuf dependency in Google Cloud Python bindings
Date: Sun, 08 Mar 2026 18:16:17 +0000
Message-ID: <497977.patch.0e0a051a4276@nixpkgs.nixlore.dev>
In-Reply-To: <497977@nixpkgs.nixlore.dev>
References: <497977@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/497977/commits/0e0a051a4276483477d6c49b195def94ebb9cabe
X-GitHub-Login: K900
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Probably needs to be done to all of these, but at least this gets Celery building.
---
 pkgs/development/python-modules/google-api-core/default.nix     | 2 ++
 .../python-modules/google-cloud-firestore/default.nix           | 2 ++
 pkgs/development/python-modules/google-cloud-iam/default.nix    | 2 ++
 pkgs/development/python-modules/google-cloud-kms/default.nix    | 2 ++
 .../python-modules/google-cloud-monitoring/default.nix          | 2 ++
 pkgs/development/python-modules/google-cloud-pubsub/default.nix | 2 ++
 pkgs/development/python-modules/grpc-google-iam-v1/default.nix  | 2 ++
 7 files changed, 14 insertions(+)

diff --git a/pkgs/development/python-modules/google-api-core/default.nix b/pkgs/development/python-modules/google-api-core/default.nix
index 1c0db8d4a07e..bac60f66718c 100644
--- a/pkgs/development/python-modules/google-api-core/default.nix
+++ b/pkgs/development/python-modules/google-api-core/default.nix
@@ -38,6 +38,8 @@ buildPythonPackage rec {
     requests
   ];
 
+  pythonRelaxDeps = [ "protobuf" ];
+
   optional-dependencies = {
     async_rest = [ google-auth ] ++ google-auth.optional-dependencies.aiohttp;
     grpc = [
diff --git a/pkgs/development/python-modules/google-cloud-firestore/default.nix b/pkgs/development/python-modules/google-cloud-firestore/default.nix
index 19ba313198b6..dfa209cc259c 100644
--- a/pkgs/development/python-modules/google-cloud-firestore/default.nix
+++ b/pkgs/development/python-modules/google-cloud-firestore/default.nix
@@ -37,6 +37,8 @@ buildPythonPackage rec {
   ]
   ++ google-api-core.optional-dependencies.grpc;
 
+  pythonRelaxDeps = [ "protobuf" ];
+
   nativeCheckInputs = [
     aiounittest
     freezegun
diff --git a/pkgs/development/python-modules/google-cloud-iam/default.nix b/pkgs/development/python-modules/google-cloud-iam/default.nix
index 1d8995698fa9..1f6f48522359 100644
--- a/pkgs/development/python-modules/google-cloud-iam/default.nix
+++ b/pkgs/development/python-modules/google-cloud-iam/default.nix
@@ -41,6 +41,8 @@ buildPythonPackage rec {
   ]
   ++ google-api-core.optional-dependencies.grpc;
 
+  pythonRelaxDeps = [ "protobuf" ];
+
   nativeCheckInputs = [
     mock
     pytest-asyncio
diff --git a/pkgs/development/python-modules/google-cloud-kms/default.nix b/pkgs/development/python-modules/google-cloud-kms/default.nix
index 0a58754d60d4..46d1df626da1 100644
--- a/pkgs/development/python-modules/google-cloud-kms/default.nix
+++ b/pkgs/development/python-modules/google-cloud-kms/default.nix
@@ -37,6 +37,8 @@ buildPythonPackage rec {
   ]
   ++ google-api-core.optional-dependencies.grpc;
 
+  pythonRelaxDeps = [ "protobuf" ];
+
   nativeCheckInputs = [
     mock
     pytest-asyncio
diff --git a/pkgs/development/python-modules/google-cloud-monitoring/default.nix b/pkgs/development/python-modules/google-cloud-monitoring/default.nix
index 1f26f2b81d12..1e93248a8a01 100644
--- a/pkgs/development/python-modules/google-cloud-monitoring/default.nix
+++ b/pkgs/development/python-modules/google-cloud-monitoring/default.nix
@@ -33,6 +33,8 @@ buildPythonPackage (finalAttrs: {
   ]
   ++ google-api-core.optional-dependencies.grpc;
 
+  pythonRelaxDeps = [ "protobuf" ];
+
   optional-dependencies = {
     pandas = [ pandas ];
   };
diff --git a/pkgs/development/python-modules/google-cloud-pubsub/default.nix b/pkgs/development/python-modules/google-cloud-pubsub/default.nix
index 64a4aa53702d..a2a635cd758a 100644
--- a/pkgs/development/python-modules/google-cloud-pubsub/default.nix
+++ b/pkgs/development/python-modules/google-cloud-pubsub/default.nix
@@ -43,6 +43,8 @@ buildPythonPackage rec {
   ]
   ++ google-api-core.optional-dependencies.grpc;
 
+  pythonRelaxDeps = [ "protobuf" ];
+
   optional-dependencies = {
     libcst = [ libcst ];
   };
diff --git a/pkgs/development/python-modules/grpc-google-iam-v1/default.nix b/pkgs/development/python-modules/grpc-google-iam-v1/default.nix
index cc782b962948..871ed0c66ead 100644
--- a/pkgs/development/python-modules/grpc-google-iam-v1/default.nix
+++ b/pkgs/development/python-modules/grpc-google-iam-v1/default.nix
@@ -29,6 +29,8 @@ buildPythonPackage rec {
     googleapis-common-protos
   ];
 
+  pythonRelaxDeps = [ "protobuf" ];
+
   nativeCheckInputs = [ pytestCheckHook ];
 
   pythonImportsCheck = [
