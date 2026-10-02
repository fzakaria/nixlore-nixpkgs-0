From: "R. Ryantm" <ryantm-bot@ryantm.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] python3Packages.google-cloud-appengine-logging: 1.10.0 -> 1.11.0
Date: Fri, 02 Oct 2026 17:07:58 +0000
Message-ID: <569514.patch.46fcd04d670e@nixpkgs.nixlore.dev>
In-Reply-To: <569514@nixpkgs.nixlore.dev>
References: <569514@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/569514/commits/46fcd04d670ea0c823380580ac0d49e81a0eaa63
X-GitHub-Login: r-ryantm
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 .../google-cloud-appengine-logging/default.nix      | 13 ++++++++-----
 1 file changed, 8 insertions(+), 5 deletions(-)

diff --git a/pkgs/development/python-modules/google-cloud-appengine-logging/default.nix b/pkgs/development/python-modules/google-cloud-appengine-logging/default.nix
index fe7dbded4bd7..183a78515cab 100644
--- a/pkgs/development/python-modules/google-cloud-appengine-logging/default.nix
+++ b/pkgs/development/python-modules/google-cloud-appengine-logging/default.nix
@@ -3,7 +3,8 @@
   buildPythonPackage,
   fetchPypi,
   google-api-core,
-  grpc-google-iam-v1,
+  google-auth,
+  grpcio,
   mock,
   proto-plus,
   protobuf,
@@ -14,13 +15,13 @@
 
 buildPythonPackage rec {
   pname = "google-cloud-appengine-logging";
-  version = "1.10.0";
+  version = "1.11.0";
   pyproject = true;
 
   src = fetchPypi {
     pname = "google_cloud_appengine_logging";
     inherit version;
-    hash = "sha256-tVY+dgEKNuat8cxIliDCnuT7O5hrAG0jfpoGHrDwq7c=";
+    hash = "sha256-zgU3kt+Y/eR5DF8HAXYIjJ6/DlWjfHVMj44Rso3bTXM=";
   };
 
   build-system = [ setuptools ];
@@ -31,7 +32,9 @@ buildPythonPackage rec {
 
   dependencies = [
     google-api-core
-    grpc-google-iam-v1
+    google-auth
+    grpcio
+    proto-plus
     proto-plus
     protobuf
   ]
@@ -51,7 +54,7 @@ buildPythonPackage rec {
   meta = {
     description = "Appengine logging client library";
     homepage = "https://github.com/googleapis/python-appengine-logging";
-    changelog = "https://github.com/googleapis/python-appengine-logging/blob/v${version}/CHANGELOG.md";
+    changelog = "https://github.com/googleapis/google-cloud-python/blob/google-cloud-appengine-logging-v${version}/packages/google-cloud-appengine-logging/CHANGELOG.md";
     license = lib.licenses.asl20;
     maintainers = with lib.maintainers; [ fab ];
   };
