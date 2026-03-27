From: =?utf-8?q?Robert_Sch=C3=BCtz?= <nix@dotlambda.de>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/4] python3Packages.google-cloud-storage: 3.8.0 -> 3.10.1
Date: Fri, 27 Mar 2026 18:40:45 +0000
Message-ID: <504196.patch.33a26c5b4cff@nixpkgs.nixlore.dev>
In-Reply-To: <504196@nixpkgs.nixlore.dev>
References: <504196@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/504196/commits/33a26c5b4cff7ca6201d41c9ef29a5da9dd4295a
X-GitHub-Login: dotlambda
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Diff: https://github.com/googleapis/python-storage/compare/v3.8.0...v3.10.1

Changelog: https://github.com/googleapis/python-storage/blob/v3.10.1/CHANGELOG.md
---
 .../google-cloud-storage/default.nix          | 25 ++++++++++++++++---
 1 file changed, 21 insertions(+), 4 deletions(-)

diff --git a/pkgs/development/python-modules/google-cloud-storage/default.nix b/pkgs/development/python-modules/google-cloud-storage/default.nix
index ce738191c2f6..55e252a4f12c 100644
--- a/pkgs/development/python-modules/google-cloud-storage/default.nix
+++ b/pkgs/development/python-modules/google-cloud-storage/default.nix
@@ -2,13 +2,20 @@
   lib,
   buildPythonPackage,
   fetchFromGitHub,
+  google-api-core,
   google-auth,
   google-cloud-core,
   google-cloud-iam,
   google-cloud-kms,
   google-cloud-testutils,
+  google-crc32c,
   google-resumable-media,
+  grpc-google-iam-v1,
+  grpcio,
+  grpcio-status,
   mock,
+  opentelemetry-api,
+  proto-plus,
   protobuf,
   pytestCheckHook,
   pytest-asyncio,
@@ -18,29 +25,39 @@
 
 buildPythonPackage rec {
   pname = "google-cloud-storage";
-  version = "3.8.0";
+  version = "3.10.1";
   pyproject = true;
 
   src = fetchFromGitHub {
     owner = "googleapis";
     repo = "python-storage";
     tag = "v${version}";
-    hash = "sha256-CHku6tiELE3deP6ZCRx/ekn60FmF3gO51cOAF1DkQrI=";
+    hash = "sha256-pKy1A9RNyRlAn4bXclcdvbfW4kZOP9Z4HqKWwcrDePo=";
   };
 
-  pythonRelaxDeps = [ "google-auth" ];
-
   build-system = [ setuptools ];
 
   dependencies = [
+    google-api-core
     google-auth
     google-cloud-core
+    google-crc32c
     google-resumable-media
     requests
   ];
 
   optional-dependencies = {
+    grpc = [
+      google-api-core
+      grpc-google-iam-v1
+      grpcio
+      grpcio-status
+      proto-plus
+      protobuf
+    ]
+    ++ google-api-core.optional-dependencies.grpc;
     protobuf = [ protobuf ];
+    tracing = [ opentelemetry-api ];
   };
 
   nativeCheckInputs = [
