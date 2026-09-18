From: "Sarah Clark" <seclark@nextquestion.net>
To: nixpkgs@nixlore.dev
Subject: [PATCH 01/30] treewide: disable python bulk updater for monorepo Azure/azure-sdk-for-python
Date: Fri, 18 Sep 2026 19:11:49 +0000
Message-ID: <564691.patch.76f5bdc81998@nixpkgs.nixlore.dev>
In-Reply-To: <564691@nixpkgs.nixlore.dev>
References: <564691@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/564691/commits/76f5bdc81998868d70257e1104d80029fd576167
X-GitHub-Login: sarahec
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 .../python-modules/azure-ai-vision-imageanalysis/default.nix | 5 +++++
 pkgs/development/python-modules/azure-eventhub/default.nix   | 2 ++
 2 files changed, 7 insertions(+)

diff --git a/pkgs/development/python-modules/azure-ai-vision-imageanalysis/default.nix b/pkgs/development/python-modules/azure-ai-vision-imageanalysis/default.nix
index 00156c47e701..7a6830b4cc53 100644
--- a/pkgs/development/python-modules/azure-ai-vision-imageanalysis/default.nix
+++ b/pkgs/development/python-modules/azure-ai-vision-imageanalysis/default.nix
@@ -35,6 +35,11 @@ buildPythonPackage (finalAttrs: {
 
   doCheck = false; # cannot import 'devtools_testutils'
 
+  passthru = {
+    # bulk updater uses wrong tag
+    skipBulkUpdate = true;
+  };
+
   meta = {
     description = "Azure Image Analysis client library for Python";
     homepage = "https://github.com/Azure/azure-sdk-for-python/tree/main/sdk/vision/azure-ai-vision-imageanalysis";
diff --git a/pkgs/development/python-modules/azure-eventhub/default.nix b/pkgs/development/python-modules/azure-eventhub/default.nix
index 47256c6bdf7e..42ff978c93cc 100644
--- a/pkgs/development/python-modules/azure-eventhub/default.nix
+++ b/pkgs/development/python-modules/azure-eventhub/default.nix
@@ -38,6 +38,8 @@ buildPythonPackage rec {
   ];
 
   passthru = {
+    # bulk updater uses wrong tag
+    skipBulkUpdate = true;
     updateScript = gitUpdater { rev-prefix = "azure.eventhub."; };
   };
 
