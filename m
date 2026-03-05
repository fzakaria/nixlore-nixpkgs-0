From: "Sarah Clark" <seclark@nextquestion.net>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/2] python3Packages.google-cloud-firestore: enable on Python 3.14
Date: Thu, 05 Mar 2026 22:33:45 +0000
Message-ID: <497010.patch.68844a4f801b@nixpkgs.nixlore.dev>
In-Reply-To: <497010@nixpkgs.nixlore.dev>
References: <497010@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/497010/commits/68844a4f801b4c08e818928f7ec647c37aa97153
X-GitHub-Login: sarahec
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 .../google-cloud-firestore/default.nix        | 25 +++++++++++++------
 1 file changed, 18 insertions(+), 7 deletions(-)

diff --git a/pkgs/development/python-modules/google-cloud-firestore/default.nix b/pkgs/development/python-modules/google-cloud-firestore/default.nix
index 19ba313198b6..01396bb93773 100644
--- a/pkgs/development/python-modules/google-cloud-firestore/default.nix
+++ b/pkgs/development/python-modules/google-cloud-firestore/default.nix
@@ -12,18 +12,20 @@
   protobuf,
   pytest-asyncio,
   pytestCheckHook,
+  pythonAtLeast,
+  pythonOlder,
   pyyaml,
   setuptools,
 }:
 
-buildPythonPackage rec {
+buildPythonPackage (finalAttrs: {
   pname = "google-cloud-firestore";
   version = "2.23.0";
   pyproject = true;
 
   src = fetchPypi {
     pname = "google_cloud_firestore";
-    inherit version;
+    inherit (finalAttrs) version;
     hash = "sha256-qc/7p83GEBER1tVM3iLVIcmPnn1BXmdIaxN/oW8GqgM=";
   };
 
@@ -38,18 +40,22 @@ buildPythonPackage rec {
   ++ google-api-core.optional-dependencies.grpc;
 
   nativeCheckInputs = [
-    aiounittest
     freezegun
     google-cloud-testutils
     mock
     pytest-asyncio
     pytestCheckHook
     pyyaml
-  ];
+  ]
+  ++ lib.optionals (pythonOlder "3.14") [ aiounittest ];
 
   preCheck = ''
     # do not shadow imports
     rm -r google
+  ''
+  + lib.optionalString (pythonAtLeast "3.14") ''
+    # aiounittest is not available for Python 3.14
+    rm -r tests/unit/v1/test_bulk_writer.py
   '';
 
   disabledTestPaths = [
@@ -58,6 +64,11 @@ buildPythonPackage rec {
     "tests/system/test_system_async.py"
     # Test requires credentials
     "tests/system/test_pipeline_acceptance.py"
+  ]
+  ++ lib.optionals (pythonAtLeast "3.14") [
+    # RuntimeError: There is no current event loop in thread 'MainThread'
+    # due to eliding aiounittest
+    "tests/unit/v1/test_bundle.py::TestAsyncBundle::test_async_query"
   ];
 
   pythonImportsCheck = [
@@ -68,8 +79,8 @@ buildPythonPackage rec {
   meta = {
     description = "Google Cloud Firestore API client library";
     homepage = "https://github.com/googleapis/python-firestore";
-    changelog = "https://github.com/googleapis/python-firestore/blob/v${version}/CHANGELOG.md";
+    changelog = "https://github.com/googleapis/python-firestore/blob/v${finalAttrs.version}/CHANGELOG.md";
     license = lib.licenses.asl20;
-    maintainers = [ ];
+    maintainers = with lib.maintainers; [ sarahec ];
   };
-}
+})
