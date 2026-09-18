From: "Sarah Clark" <seclark@nextquestion.net>
To: nixpkgs@nixlore.dev
Subject: [PATCH 15/30] treewide: disable python bulk updater for monorepo huggingface/huggingface_hub
Date: Fri, 18 Sep 2026 19:12:03 +0000
Message-ID: <564691.patch.2ea4c6c87186@nixpkgs.nixlore.dev>
In-Reply-To: <564691@nixpkgs.nixlore.dev>
References: <564691@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/564691/commits/2ea4c6c871865513eba61b32ca7f3056fa51e43f
X-GitHub-Login: sarahec
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/development/python-modules/huggingface-hub/0.nix       | 5 +++++
 pkgs/development/python-modules/huggingface-hub/default.nix | 5 +++++
 2 files changed, 10 insertions(+)

diff --git a/pkgs/development/python-modules/huggingface-hub/0.nix b/pkgs/development/python-modules/huggingface-hub/0.nix
index 1ca7b24da37f..2b0185513aa4 100644
--- a/pkgs/development/python-modules/huggingface-hub/0.nix
+++ b/pkgs/development/python-modules/huggingface-hub/0.nix
@@ -110,6 +110,11 @@ buildPythonPackage rec {
 
   pythonImportsCheck = [ "huggingface_hub" ];
 
+  passthru = {
+    # bulk updater uses wrong tag
+    skipBulkUpdate = true;
+  };
+
   meta = {
     description = "Download and publish models and other files on the huggingface.co hub";
     mainProgram = "hf";
diff --git a/pkgs/development/python-modules/huggingface-hub/default.nix b/pkgs/development/python-modules/huggingface-hub/default.nix
index 1e0b3a899016..9854c22bb746 100644
--- a/pkgs/development/python-modules/huggingface-hub/default.nix
+++ b/pkgs/development/python-modules/huggingface-hub/default.nix
@@ -107,6 +107,11 @@ buildPythonPackage (finalAttrs: {
 
   pythonImportsCheck = [ "huggingface_hub" ];
 
+  passthru = {
+    # bulk updater uses wrong tag
+    skipBulkUpdate = true;
+  };
+
   meta = {
     description = "Download and publish models and other files on the huggingface.co hub";
     mainProgram = "hf";
