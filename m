From: "Sarah Clark" <seclark@nextquestion.net>
To: nixpkgs@nixlore.dev
Subject: [PATCH 07/11] python3Packages.google-cloud-logging: build from GitHub, modernize
Date: Sun, 18 Oct 2026 23:12:29 +0000
Message-ID: <575783.patch.6fccaca4b276@nixpkgs.nixlore.dev>
In-Reply-To: <575783@nixpkgs.nixlore.dev>
References: <575783@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/575783/commits/6fccaca4b2765fa1c39b0b46d703cdc53e0eee43
X-GitHub-Login: sarahec
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 .../google-cloud-logging/default.nix          | 36 ++++++++++++++-----
 1 file changed, 27 insertions(+), 9 deletions(-)

diff --git a/pkgs/development/python-modules/google-cloud-logging/default.nix b/pkgs/development/python-modules/google-cloud-logging/default.nix
index f4de6a36e21a..35c65966d42c 100644
--- a/pkgs/development/python-modules/google-cloud-logging/default.nix
+++ b/pkgs/development/python-modules/google-cloud-logging/default.nix
@@ -2,7 +2,7 @@
   lib,
   buildPythonPackage,
   django,
-  fetchPypi,
+  fetchFromGitHub,
   flask,
   google-api-core,
   google-cloud-appengine-logging,
@@ -19,19 +19,24 @@
   pytestCheckHook,
   rich,
   setuptools,
+  nix-update-script,
 }:
 
-buildPythonPackage rec {
+buildPythonPackage (finalAttrs: {
   pname = "google-cloud-logging";
   version = "3.16.0";
   pyproject = true;
+  __structuredAttrs = true;
 
-  src = fetchPypi {
-    pname = "google_cloud_logging";
-    inherit version;
-    hash = "sha256-CKMHa48PckIZ1vc7KiQu9p1R6LziJhM66+QaJfI/VAA=";
+  src = fetchFromGitHub {
+    owner = "googleapis";
+    repo = "google-cloud-python";
+    tag = "google-cloud-logging-v${finalAttrs.version}";
+    hash = "sha256-M/7uDWWz4YCfxa4gyM9BaAo10iyTMvtR2MhNpdFYnis=";
   };
 
+  sourceRoot = "${finalAttrs.src.name}/packages/google-cloud-logging";
+
   build-system = [ setuptools ];
 
   pythonRelaxDeps = [
@@ -84,11 +89,24 @@ buildPythonPackage rec {
     "google.cloud.logging_v2"
   ];
 
+  # The ATOM feed loses this update most of the time due to a high update volume,
+  # so query github directly.
+  passthru = {
+    skipBulkUpdate = true;
+    updateScript = nix-update-script {
+      extraArgs = [
+        "--version-regex"
+        "google-cloud-logging-v([0-9.]+)"
+        "--use-github-releases"
+      ];
+    };
+  };
+
   meta = {
     description = "Stackdriver Logging API client library";
     homepage = "https://github.com/googleapis/google-cloud-python/tree/main/packages/google-cloud-logging";
-    changelog = "https://github.com/googleapis/google-cloud-python/blob/${version}/packages/google-cloud-logging/CHANGELOG.md";
+    changelog = "https://github.com/googleapis/google-cloud-python/blob/${finalAttrs.version}/packages/google-cloud-logging/CHANGELOG.md";
     license = lib.licenses.asl20;
-    maintainers = [ ];
+    maintainers = with lib.maintainers; [ sarahec ];
   };
-}
+})
