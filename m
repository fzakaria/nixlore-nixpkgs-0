From: "Gaetan Lepage" <gaetan@glepage.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 07/10] pytnon3Packages.swh-scanner: cleanup, disable on python>=3.14
Date: Tue, 14 Apr 2026 21:03:53 +0000
Message-ID: <510097.patch.02dc683284ec@nixpkgs.nixlore.dev>
In-Reply-To: <510097@nixpkgs.nixlore.dev>
References: <510097@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/510097/commits/02dc683284ec328d1eea905359f6865d886e1c90
X-GitHub-Login: GaetanLepage
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 .../python-modules/swh-scanner/default.nix    | 42 ++++++++++++-------
 1 file changed, 28 insertions(+), 14 deletions(-)

diff --git a/pkgs/development/python-modules/swh-scanner/default.nix b/pkgs/development/python-modules/swh-scanner/default.nix
index 883f4b53f54b..9423d307eb10 100644
--- a/pkgs/development/python-modules/swh-scanner/default.nix
+++ b/pkgs/development/python-modules/swh-scanner/default.nix
@@ -3,20 +3,27 @@
   stdenv,
   buildPythonPackage,
   fetchFromGitLab,
+  pythonAtLeast,
+
+  # build-system
   setuptools,
   setuptools-scm,
-  requests,
-  ndjson,
+
+  # dependencies
   flask,
   importlib-metadata,
+  ndjson,
+  requests,
+  swh-auth,
   swh-core,
   swh-model,
-  swh-auth,
   swh-web-client,
+
+  # tests
   beautifulsoup4,
-  pytestCheckHook,
   pytest-flask,
   pytest-mock,
+  pytestCheckHook,
   types-beautifulsoup4,
   types-pyyaml,
   types-requests,
@@ -42,13 +49,13 @@ buildPythonPackage (finalAttrs: {
   ];
 
   dependencies = [
-    requests
-    ndjson
     flask
     importlib-metadata
+    ndjson
+    requests
+    swh-auth
     swh-core
     swh-model
-    swh-auth
     swh-web-client
   ];
 
@@ -56,9 +63,9 @@ buildPythonPackage (finalAttrs: {
 
   nativeCheckInputs = [
     beautifulsoup4
-    pytestCheckHook
     pytest-flask
     pytest-mock
+    pytestCheckHook
     swh-core
     swh-model
     types-beautifulsoup4
@@ -66,12 +73,19 @@ buildPythonPackage (finalAttrs: {
     types-requests
   ];
 
-  disabledTests = lib.optionals stdenv.hostPlatform.isDarwin [
-    # Failed: Failed to start the server after 5 seconds.
-    "test_add_provenance_with_release"
-    "test_add_provenance_with_revision"
-    "test_scanner_result"
-  ];
+  disabledTests =
+    lib.optionals (pythonAtLeast "3.14") [
+      # _pickle.PicklingError: Can't pickle local object
+      "test_add_provenance_with_release"
+      "test_add_provenance_with_revision"
+      "test_scanner_result"
+    ]
+    ++ lib.optionals stdenv.hostPlatform.isDarwin [
+      # Failed: Failed to start the server after 5 seconds.
+      "test_add_provenance_with_release"
+      "test_add_provenance_with_revision"
+      "test_scanner_result"
+    ];
 
   disabledTestPaths = [
     # pytestRemoveBytecodePhase fails with: "error (ignored): error: opening directory "/tmp/nix-build-python3.12-swh-scanner-0.8.3.drv-5/build/pytest-of-nixbld/pytest-0/test_randomdir_policy_info_cal0/big-directory/dir/dir/dir/ ......"
