From: "Sarah Clark" <seclark@nextquestion.net>
To: nixpkgs@nixlore.dev
Subject: [PATCH 2/3] python3Packages.google-cloud-testutils: 1.7.0 -> 1.7.1, migrate to google-cloud-python
Date: Wed, 04 Nov 2026 23:05:08 +0000
Message-ID: <583368.patch.8e4ca30edf37@nixpkgs.nixlore.dev>
In-Reply-To: <583368@nixpkgs.nixlore.dev>
References: <583368@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/583368/commits/8e4ca30edf3776cdf57669cbe7889d64a3e290aa
X-GitHub-Login: sarahec
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Assisted-by: Devin SWE 2 High
---
 .../google-cloud-testutils/default.nix        | 29 +++++++++++++++----
 1 file changed, 24 insertions(+), 5 deletions(-)

diff --git a/pkgs/development/python-modules/google-cloud-testutils/default.nix b/pkgs/development/python-modules/google-cloud-testutils/default.nix
index 378ad9aca1e6..bccb7098b736 100644
--- a/pkgs/development/python-modules/google-cloud-testutils/default.nix
+++ b/pkgs/development/python-modules/google-cloud-testutils/default.nix
@@ -7,20 +7,25 @@
   packaging,
   pytestCheckHook,
   setuptools,
+
+  # update
+  nix-update-script,
 }:
 
 buildPythonPackage (finalAttrs: {
   pname = "google-cloud-testutils";
-  version = "1.7.0";
+  version = "1.7.1";
   pyproject = true;
 
   src = fetchFromGitHub {
     owner = "googleapis";
     repo = "python-test-utils";
-    tag = "v${finalAttrs.version}";
-    hash = "sha256-g7XwDQp4c+duKfUWqhnI8T001fu6cM22oWLriyCZZag=";
+    tag = "google-cloud-testutils-v${finalAttrs.version}";
+    hash = "sha256-uUBId7RxVfOPtemZYUqJXd4hw2/CU2cogZL39MrKehk=";
   };
 
+  sourceRoot = "${finalAttrs.src.name}/packages/google-cloud-testutils";
+
   build-system = [ setuptools ];
 
   dependencies = [
@@ -35,11 +40,25 @@ buildPythonPackage (finalAttrs: {
 
   pythonImportsCheck = [ "test_utils" ];
 
+  # The ATOM feed loses this update most of the time due to a high update volume,
+  # so query github directly.
+  passthru = {
+    # bulk updater uses wrong tag
+    skipBulkUpdate = true;
+    updateScript = nix-update-script {
+      extraArgs = [
+        "--version-regex"
+        "google-cloud-testutils-v([0-9.]+)"
+        "--use-github-releases"
+      ];
+    };
+  };
+
   meta = {
     description = "System test utilities for google-cloud-python";
     mainProgram = "lower-bound-checker";
-    homepage = "https://github.com/googleapis/python-test-utils";
-    changelog = "https://github.com/googleapis/python-test-utils/blob/${finalAttrs.src.tag}/CHANGELOG.md";
+    homepage = "https://github.com/googleapis/google-cloud-python/tree/main/packages/google-cloud-testutils";
+    changelog = "https://github.com/googleapis/google-cloud-python/blob/google-cloud-testutils-${finalAttrs.src.tag}/packages/google-cloud-testutils/CHANGELOG.md";
     license = lib.licenses.asl20;
     maintainers = [ lib.maintainers.sarahec ];
   };
