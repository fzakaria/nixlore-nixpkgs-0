From: "Sarah Clark" <seclark@nextquestion.net>
To: nixpkgs@nixlore.dev
Subject: [PATCH 13/30] treewide: disable python bulk updater for monorepo googleapis/google-cloud-python
Date: Fri, 18 Sep 2026 19:12:01 +0000
Message-ID: <564691.patch.a4355de2b135@nixpkgs.nixlore.dev>
In-Reply-To: <564691@nixpkgs.nixlore.dev>
References: <564691@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/564691/commits/a4355de2b1358f1315b1780b224c7ced994e78f0
X-GitHub-Login: sarahec
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 .../python-modules/db-dtypes/default.nix         |  5 +++++
 .../google-ai-generativelanguage/default.nix     |  5 +++++
 .../google-auth-oauthlib/default.nix             | 16 ++++++++++------
 .../python-modules/google-auth/default.nix       |  8 ++++++--
 .../google-cloud-firestore/default.nix           | 14 +++++++++-----
 .../google-cloud-storage/default.nix             |  5 +++++
 .../googleapis-common-protos/default.nix         | 14 +++++++++-----
 7 files changed, 49 insertions(+), 18 deletions(-)

diff --git a/pkgs/development/python-modules/db-dtypes/default.nix b/pkgs/development/python-modules/db-dtypes/default.nix
index 4393f725aafe..7cfc087651b6 100644
--- a/pkgs/development/python-modules/db-dtypes/default.nix
+++ b/pkgs/development/python-modules/db-dtypes/default.nix
@@ -51,6 +51,11 @@ buildPythonPackage (finalAttrs: {
 
   pythonImportsCheck = [ "db_dtypes" ];
 
+  passthru = {
+    # bulk updater uses wrong tag
+    skipBulkUpdate = true;
+  };
+
   meta = {
     description = "Pandas Data Types for SQL systems (BigQuery, Spanner)";
     homepage = "https://github.com/googleapis/google-cloud-python/tree/main/packages/db-dtypes";
diff --git a/pkgs/development/python-modules/google-ai-generativelanguage/default.nix b/pkgs/development/python-modules/google-ai-generativelanguage/default.nix
index 9a376ae59007..df97942fa166 100644
--- a/pkgs/development/python-modules/google-ai-generativelanguage/default.nix
+++ b/pkgs/development/python-modules/google-ai-generativelanguage/default.nix
@@ -60,6 +60,11 @@ buildPythonPackage (finalAttrs: {
     "google.ai.generativelanguage_v1beta2"
   ];
 
+  passthru = {
+    # bulk updater uses wrong tag
+    skipBulkUpdate = true;
+  };
+
   meta = {
     description = "Google Ai Generativelanguage API client library";
     homepage = "https://github.com/googleapis/google-cloud-python/tree/main/packages/google-ai-generativelanguage";
diff --git a/pkgs/development/python-modules/google-auth-oauthlib/default.nix b/pkgs/development/python-modules/google-auth-oauthlib/default.nix
index 433ed557864e..8521f0e8edae 100644
--- a/pkgs/development/python-modules/google-auth-oauthlib/default.nix
+++ b/pkgs/development/python-modules/google-auth-oauthlib/default.nix
@@ -56,12 +56,16 @@ buildPythonPackage (finalAttrs: {
 
   # The ATOM feed loses this update most of the time due to a high update volume,
   # so query github directly.
-  passthru.updateScript = nix-update-script {
-    extraArgs = [
-      "--version-regex"
-      "google-auth-oauthlib-v([0-9.]+)"
-      "--use-github-releases"
-    ];
+  passthru = {
+    # bulk updater uses wrong tag
+    skipBulkUpdate = true;
+    updateScript = nix-update-script {
+      extraArgs = [
+        "--version-regex"
+        "google-auth-oauthlib-v([0-9.]+)"
+        "--use-github-releases"
+      ];
+    };
   };
 
   meta = {
diff --git a/pkgs/development/python-modules/google-auth/default.nix b/pkgs/development/python-modules/google-auth/default.nix
index 229941de5daf..749c9f4dc194 100644
--- a/pkgs/development/python-modules/google-auth/default.nix
+++ b/pkgs/development/python-modules/google-auth/default.nix
@@ -99,8 +99,12 @@ buildPythonPackage rec {
 
   __darwinAllowLocalNetworking = true;
 
-  passthru.updateScript = gitUpdater {
-    rev-prefix = "google-auth-v";
+  passthru = {
+    # bulk updater uses wrong tag
+    skipBulkUpdate = true;
+    updateScript = gitUpdater {
+      rev-prefix = "google-auth-v";
+    };
   };
 
   meta = {
diff --git a/pkgs/development/python-modules/google-cloud-firestore/default.nix b/pkgs/development/python-modules/google-cloud-firestore/default.nix
index 8df7e12ca120..6a2d9ba0f33f 100644
--- a/pkgs/development/python-modules/google-cloud-firestore/default.nix
+++ b/pkgs/development/python-modules/google-cloud-firestore/default.nix
@@ -91,11 +91,15 @@ buildPythonPackage (finalAttrs: {
     "google.cloud.firestore_admin_v1"
   ];
 
-  passthru.updateScript = nix-update-script {
-    extraArgs = [
-      "--version-regex"
-      "google-cloud-firestore-v(.*)"
-    ];
+  passthru = {
+    # bulk updater uses wrong tag
+    skipBulkUpdate = true;
+    updateScript = nix-update-script {
+      extraArgs = [
+        "--version-regex"
+        "google-cloud-firestore-v(.*)"
+      ];
+    };
   };
 
   meta = {
diff --git a/pkgs/development/python-modules/google-cloud-storage/default.nix b/pkgs/development/python-modules/google-cloud-storage/default.nix
index 10ca5fc8ec98..04ea80b40c3a 100644
--- a/pkgs/development/python-modules/google-cloud-storage/default.nix
+++ b/pkgs/development/python-modules/google-cloud-storage/default.nix
@@ -127,6 +127,11 @@ buildPythonPackage rec {
 
   pythonImportsCheck = [ "google.cloud.storage" ];
 
+  passthru = {
+    # bulk updater uses wrong tag
+    skipBulkUpdate = true;
+  };
+
   meta = {
     description = "Google Cloud Storage API client library";
     homepage = "https://github.com/googleapis/google-cloud-python/tree/main/packages/google-cloud-storage";
diff --git a/pkgs/development/python-modules/googleapis-common-protos/default.nix b/pkgs/development/python-modules/googleapis-common-protos/default.nix
index 84a518517da1..75354c8680aa 100644
--- a/pkgs/development/python-modules/googleapis-common-protos/default.nix
+++ b/pkgs/development/python-modules/googleapis-common-protos/default.nix
@@ -33,11 +33,15 @@ buildPythonPackage (finalAttrs: {
     protobuf
   ];
 
-  passthru.updateScript = nix-update-script {
-    extraArgs = [
-      "--version-regex"
-      "googleapis-common-protos-v([0-9.]+)"
-    ];
+  passthru = {
+    # bulk updater uses wrong tag
+    skipBulkUpdate = true;
+    updateScript = nix-update-script {
+      extraArgs = [
+        "--version-regex"
+        "googleapis-common-protos-v([0-9.]+)"
+      ];
+    };
   };
 
   # does not contain tests
