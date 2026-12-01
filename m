From: "Sarah Clark" <seclark@nextquestion.net>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/2] python3Packages.google-cloud-bigtable: migrate to google-cloud-python
Date: Tue, 01 Dec 2026 00:56:57 +0000
Message-ID: <595889.patch.6d9022373577@nixpkgs.nixlore.dev>
In-Reply-To: <595889@nixpkgs.nixlore.dev>
References: <595889@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/595889/commits/6d9022373577843e47033bbcec00d1aa6e94db0c
X-GitHub-Login: sarahec
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 .../google-cloud-bigtable/default.nix         | 29 +++++++++++++++----
 1 file changed, 24 insertions(+), 5 deletions(-)

diff --git a/pkgs/development/python-modules/google-cloud-bigtable/default.nix b/pkgs/development/python-modules/google-cloud-bigtable/default.nix
index f67dbf9c2eba..ef8e439693fc 100644
--- a/pkgs/development/python-modules/google-cloud-bigtable/default.nix
+++ b/pkgs/development/python-modules/google-cloud-bigtable/default.nix
@@ -21,6 +21,9 @@
   grpcio,
   mock,
   pytestCheckHook,
+
+  # update
+  nix-update-script,
 }:
 
 buildPythonPackage rec {
@@ -29,11 +32,13 @@ buildPythonPackage rec {
 
   src = fetchFromGitHub {
     owner = "googleapis";
-    repo = "python-bigtable";
-    tag = "v${version}";
-    hash = "sha256-rvw7mHWifJ6+g89DXtV0pOFwbbGQNlK1J+IRhy/7W5o=";
+    repo = "google-cloud-python";
+    tag = "google-cloud-bigtable-v${version}";
+    hash = "sha256-icJUy2iHqrO0Om6WTj31f6JWtnv9BXiFoTD0ZZCmXJ4=";
   };
 
+  sourceRoot = "${src.name}/packages/google-cloud-bigtable";
+
   pyproject = true;
 
   build-system = [ setuptools ];
@@ -75,10 +80,24 @@ buildPythonPackage rec {
     "google.cloud.bigtable"
   ];
 
+  # The ATOM feed loses this update most of the time due to a high update volume,
+  # so query github directly.
+  passthru = {
+    # bulk updater uses wrong tag
+    skipBulkUpdate = true;
+    updateScript = nix-update-script {
+      extraArgs = [
+        "--version-regex"
+        "google-cloud-bigtable-v([0-9.]+)"
+        "--use-github-releases"
+      ];
+    };
+  };
+
   meta = {
     description = "Google Cloud Bigtable API client library";
-    homepage = "https://github.com/googleapis/python-bigtable";
-    changelog = "https://github.com/googleapis/python-bigtable/blob/${src.tag}/CHANGELOG.md";
+    homepage = "https://github.com/googleapis/google-cloud-python/tree/main/packages/google-cloud-bigtable";
+    changelog = "https://github.com/googleapis/google-cloud-python/blob/google-cloud-bigtable-v${version}/packages/google-cloud-bigtable/CHANGELOG.md";
     license = lib.licenses.asl20;
     maintainers = [ lib.maintainers.sarahec ];
   };
