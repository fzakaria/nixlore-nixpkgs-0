From: "Sarah Clark" <seclark@nextquestion.net>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/2] python3Packages.google-cloud-asset: fix broken update
Date: Fri, 27 Mar 2026 01:11:08 +0000
Message-ID: <503915.patch.59204f1458ef@nixpkgs.nixlore.dev>
In-Reply-To: <503915@nixpkgs.nixlore.dev>
References: <503915@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/503915/commits/59204f1458efadd0b7316ae6bd2a599248be5dfc
X-GitHub-Login: sarahec
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 .../google-cloud-asset/default.nix               | 16 +++++++++-------
 1 file changed, 9 insertions(+), 7 deletions(-)

diff --git a/pkgs/development/python-modules/google-cloud-asset/default.nix b/pkgs/development/python-modules/google-cloud-asset/default.nix
index 328218688a74..7d7c1d370a2e 100644
--- a/pkgs/development/python-modules/google-cloud-asset/default.nix
+++ b/pkgs/development/python-modules/google-cloud-asset/default.nix
@@ -2,7 +2,6 @@
   lib,
   buildPythonPackage,
   fetchFromGitHub,
-  gitUpdater,
   google-api-core,
   google-cloud-access-context-manager,
   google-cloud-org-policy,
@@ -11,6 +10,7 @@
   grpc-google-iam-v1,
   libcst,
   mock,
+  nix-update-script,
   proto-plus,
   protobuf,
   pytest-asyncio,
@@ -20,14 +20,14 @@
 
 buildPythonPackage rec {
   pname = "google-cloud-asset";
-  version = "3.31.3";
+  version = "4.2.0";
   pyproject = true;
 
   src = fetchFromGitHub {
     owner = "googleapis";
     repo = "google-cloud-python";
-    tag = "google-cloud-build-v${version}";
-    sha256 = "sha256-qQ+8X6I8lt4OTgbvODsbdab2dYUk0wxWsbaVT2T651U=";
+    tag = "google-cloud-asset-v${version}";
+    sha256 = "sha256-dVgcnnInqjUjySL7wjxGzI33t1YZJ8e9mSsmjAJ+fBI=";
   };
 
   sourceRoot = "${src.name}/packages/google-cloud-asset";
@@ -66,15 +66,17 @@ buildPythonPackage rec {
     "google.cloud.asset_v1"
     "google.cloud.asset_v1p1beta1"
     "google.cloud.asset_v1p2beta1"
-    "google.cloud.asset_v1p4beta1"
     "google.cloud.asset_v1p5beta1"
   ];
 
   passthru = {
     # python updater script sets the wrong tag
     skipBulkUpdate = true;
-    updateScript = gitUpdater {
-      rev-prefix = "google-cloud-asset-v";
+    updateScript = nix-update-script {
+      extraArgs = [
+        "--version-regexp"
+        "^google-cloud-asset: v([0-9.]+)"
+      ];
     };
   };
 
