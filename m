From: "Sarah Clark" <seclark@nextquestion.net>
To: nixpkgs@nixlore.dev
Subject: [PATCH 08/30] treewide: disable python bulk updater for monorepo huggingface/datasets
Date: Fri, 18 Sep 2026 19:11:56 +0000
Message-ID: <564691.patch.332e8de2d430@nixpkgs.nixlore.dev>
In-Reply-To: <564691@nixpkgs.nixlore.dev>
References: <564691@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/564691/commits/332e8de2d4308199c7c0923d0a8b97c7afa5e7f4
X-GitHub-Login: sarahec
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/development/python-modules/datasets/3.nix       | 5 +++++
 pkgs/development/python-modules/datasets/default.nix | 5 +++++
 2 files changed, 10 insertions(+)

diff --git a/pkgs/development/python-modules/datasets/3.nix b/pkgs/development/python-modules/datasets/3.nix
index c8afbe89da5f..bf203bd8c34c 100644
--- a/pkgs/development/python-modules/datasets/3.nix
+++ b/pkgs/development/python-modules/datasets/3.nix
@@ -71,6 +71,11 @@ buildPythonPackage (finalAttrs: {
 
   pythonImportsCheck = [ "datasets" ];
 
+  passthru = {
+    # bulk updater uses wrong tag
+    skipBulkUpdate = true;
+  };
+
   meta = {
     description = "Open-access datasets and evaluation metrics for natural language processing";
     mainProgram = "datasets-cli";
diff --git a/pkgs/development/python-modules/datasets/default.nix b/pkgs/development/python-modules/datasets/default.nix
index c6e3c172f8a5..3fc65b8e5010 100644
--- a/pkgs/development/python-modules/datasets/default.nix
+++ b/pkgs/development/python-modules/datasets/default.nix
@@ -71,6 +71,11 @@ buildPythonPackage (finalAttrs: {
 
   pythonImportsCheck = [ "datasets" ];
 
+  passthru = {
+    # bulk updater uses wrong tag
+    skipBulkUpdate = true;
+  };
+
   meta = {
     description = "Open-access datasets and evaluation metrics for natural language processing";
     mainProgram = "datasets-cli";
