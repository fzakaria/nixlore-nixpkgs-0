From: "Sarah Clark" <seclark@nextquestion.net>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] python3Packages.google-cloud-asset: use gitUpdater
Date: Sat, 16 Aug 2025 17:56:26 +0000
Message-ID: <434277.patch.a30058670971@nixpkgs.nixlore.dev>
In-Reply-To: <434277@nixpkgs.nixlore.dev>
References: <434277@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/434277/commits/a30058670971fdb2a6d211ad8fe15a44cabc0c52
X-GitHub-Login: sarahec
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

The default update script misses updates in fast-moving monorepos.
---
 .../python-modules/google-cloud-asset/default.nix   | 13 +++++++------
 1 file changed, 7 insertions(+), 6 deletions(-)

diff --git a/pkgs/development/python-modules/google-cloud-asset/default.nix b/pkgs/development/python-modules/google-cloud-asset/default.nix
index 6c8f06f8d6f3..6db6de08fde3 100644
--- a/pkgs/development/python-modules/google-cloud-asset/default.nix
+++ b/pkgs/development/python-modules/google-cloud-asset/default.nix
@@ -2,6 +2,7 @@
   lib,
   buildPythonPackage,
   fetchFromGitHub,
+  gitUpdater,
   google-api-core,
   google-cloud-access-context-manager,
   google-cloud-org-policy,
@@ -15,7 +16,6 @@
   pytest-asyncio,
   pytestCheckHook,
   setuptools,
-  nix-update-script,
 }:
 
 buildPythonPackage rec {
@@ -66,11 +66,12 @@ buildPythonPackage rec {
     "google.cloud.asset_v1p5beta1"
   ];
 
-  passthru.updateScript = nix-update-script {
-    extraArgs = [
-      "--version-regex"
-      "google-cloud-asset-v([0-9.]+)"
-    ];
+  passthru = {
+    # python updater script sets the wrong tag
+    skipBulkUpdate = true;
+    updateScript = gitUpdater {
+      rev-prefix = "google-cloud-asset-v";
+    };
   };
 
   meta = {
