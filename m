From: "Fabian Affolter" <mail@fabian-affolter.ch>
To: nixpkgs@nixlore.dev
Subject: [PATCH 2/2] python313Packages.azure-storage-file-datalake: 12.17.0 -> 12.21.0
Date: Wed, 13 Aug 2025 11:01:00 +0000
Message-ID: <433349.patch.bfd4bf126b90@nixpkgs.nixlore.dev>
In-Reply-To: <433349@nixpkgs.nixlore.dev>
References: <433349@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/433349/commits/bfd4bf126b90b19903ef03f35ecf87bbda3c0598
X-GitHub-Login: fabaff
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Changelog: https://github.com/Azure/azure-sdk-for-python/blob/azure-storage-file-datalake_12.21.0/sdk/storage/azure-storage-file-datalake/CHANGELOG.md
---
 .../azure-storage-file-datalake/default.nix   | 25 ++++++++-----------
 1 file changed, 10 insertions(+), 15 deletions(-)

diff --git a/pkgs/development/python-modules/azure-storage-file-datalake/default.nix b/pkgs/development/python-modules/azure-storage-file-datalake/default.nix
index faf0f8c738f4..f64376ed3767 100644
--- a/pkgs/development/python-modules/azure-storage-file-datalake/default.nix
+++ b/pkgs/development/python-modules/azure-storage-file-datalake/default.nix
@@ -1,28 +1,25 @@
 {
   lib,
-  buildPythonPackage,
-  fetchFromGitHub,
-  setuptools,
   azure-core,
   azure-storage-blob,
+  buildPythonPackage,
+  fetchPypi,
   isodate,
+  setuptools,
   typing-extensions,
 }:
 
 buildPythonPackage rec {
   pname = "azure-storage-file-datalake";
-  version = "12.17.0";
+  version = "12.21.0";
   pyproject = true;
 
-  src = fetchFromGitHub {
-    owner = "Azure";
-    repo = "azure-sdk-for-python";
-    tag = "azure-storage-file-datalake_${version}";
-    hash = "sha256-FT51a7yuSMLJSnMFK9N09Rc8p/uaoYCcj9WliSvY6UA=";
+  src = fetchPypi {
+    pname = "azure_storage_file_datalake";
+    inherit version;
+    hash = "sha256-tJzSFW6jJfb0So9mdNc8WUnprEjWSA+vkBspOYVfzdM=";
   };
 
-  sourceRoot = "${src.name}/sdk/storage/azure-storage-file-datalake";
-
   build-system = [ setuptools ];
 
   dependencies = [
@@ -38,15 +35,13 @@ buildPythonPackage rec {
 
   pythonImportsCheck = [ "azure.storage.filedatalake" ];
 
-  # require devtools_testutils which is a internal package for azure-sdk
+  # Tests are only available in mono repo
   doCheck = false;
 
-  # multiple packages in a singel repo, and the updater picks the wrong tag
-  passthru.skipBulkUpdate = true;
-
   meta = {
     description = "Microsoft Azure File DataLake Storage Client Library for Python";
     homepage = "https://github.com/Azure/azure-sdk-for-python/tree/main/sdk/storage/azure-storage-file-datalake";
+    changelog = "https://github.com/Azure/azure-sdk-for-python/blob/azure-storage-file-datalake_${version}/sdk/storage/azure-storage-file-datalake/CHANGELOG.md";
     license = lib.licenses.mit;
     maintainers = with lib.maintainers; [ ];
   };
