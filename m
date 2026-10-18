From: "Sarah Clark" <seclark@nextquestion.net>
To: nixpkgs@nixlore.dev
Subject: [PATCH 10/11] python3Packages.google-cloud-artifact-registry: build from GitHub, modernize
Date: Sun, 18 Oct 2026 23:12:32 +0000
Message-ID: <575783.patch.6367a23c8b6f@nixpkgs.nixlore.dev>
In-Reply-To: <575783@nixpkgs.nixlore.dev>
References: <575783@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/575783/commits/6367a23c8b6f7b69d732b70cd88ab1040ea54ba3
X-GitHub-Login: sarahec
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 .../default.nix                               | 30 ++++++++++++++-----
 1 file changed, 22 insertions(+), 8 deletions(-)

diff --git a/pkgs/development/python-modules/google-cloud-artifact-registry/default.nix b/pkgs/development/python-modules/google-cloud-artifact-registry/default.nix
index e10f2d5e3850..e345b9baff85 100644
--- a/pkgs/development/python-modules/google-cloud-artifact-registry/default.nix
+++ b/pkgs/development/python-modules/google-cloud-artifact-registry/default.nix
@@ -1,10 +1,11 @@
 {
   buildPythonPackage,
-  fetchPypi,
+  fetchFromGitHub,
   google-api-core,
   google-auth,
   grpc-google-iam-v1,
   lib,
+  nix-update-script,
   proto-plus,
   protobuf,
   pytest-asyncio,
@@ -12,17 +13,20 @@
   setuptools,
 }:
 
-buildPythonPackage rec {
+buildPythonPackage (finalAttrs: {
   pname = "google-cloud-artifact-registry";
   version = "1.22.0";
   pyproject = true;
 
-  src = fetchPypi {
-    pname = "google_cloud_artifact_registry";
-    inherit version;
-    hash = "sha256-DoFzqXrmld/PAsgyd6D9V04aOb5AnaY0W5Rb6+V3rZQ=";
+  src = fetchFromGitHub {
+    owner = "googleapis";
+    repo = "google-cloud-python";
+    tag = "google-cloud-artifact-registry-v${finalAttrs.version}";
+    hash = "sha256-M/7uDWWz4YCfxa4gyM9BaAo10iyTMvtR2MhNpdFYnis=";
   };
 
+  sourceRoot = "${finalAttrs.src.name}/packages/google-cloud-artifact-registry";
+
   build-system = [ setuptools ];
 
   pythonRelaxDeps = [
@@ -49,11 +53,21 @@ buildPythonPackage rec {
     "google.cloud.artifactregistry_v1beta2"
   ];
 
+  passthru = {
+    skipBulkUpdate = true;
+    updateScript = nix-update-script {
+      extraArgs = [
+        "--version-regex"
+        "^google-cloud-artifact-registry: v([0-9.]+)"
+      ];
+    };
+  };
+
   meta = {
     description = "Google Cloud Artifact Registry API client library";
     homepage = "https://github.com/googleapis/google-cloud-python/tree/main/packages/google-cloud-artifact-registry";
-    changelog = "https://github.com/googleapis/google-cloud-python/blob/google-cloud-artifact-registry-v${version}/packages/google-cloud-artifact-registry/CHANGELOG.md";
+    changelog = "https://github.com/googleapis/google-cloud-python/blob/${finalAttrs.src.tag}/packages/google-cloud-artifact-registry/CHANGELOG.md";
     license = lib.licenses.asl20;
     maintainers = with lib.maintainers; [ samuela ];
   };
-}
+})
