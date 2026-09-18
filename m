From: "Sarah Clark" <seclark@nextquestion.net>
To: nixpkgs@nixlore.dev
Subject: [PATCH 30/30] treewide: disable python bulk updater for monorepo huggingface/transformers
Date: Fri, 18 Sep 2026 19:12:18 +0000
Message-ID: <564691.patch.8be5deef7e3a@nixpkgs.nixlore.dev>
In-Reply-To: <564691@nixpkgs.nixlore.dev>
References: <564691@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/564691/commits/8be5deef7e3a70e70ef0bf6a80a7561594a81717
X-GitHub-Login: sarahec
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/development/python-modules/transformers/4.nix       | 5 +++++
 pkgs/development/python-modules/transformers/default.nix | 5 +++++
 2 files changed, 10 insertions(+)

diff --git a/pkgs/development/python-modules/transformers/4.nix b/pkgs/development/python-modules/transformers/4.nix
index 273c3d60fb75..884971d8c209 100644
--- a/pkgs/development/python-modules/transformers/4.nix
+++ b/pkgs/development/python-modules/transformers/4.nix
@@ -192,6 +192,11 @@ buildPythonPackage (finalAttrs: {
 
   pythonImportsCheck = [ "transformers" ];
 
+  passthru = {
+    # bulk updater uses wrong tag
+    skipBulkUpdate = true;
+  };
+
   meta = {
     broken = lib.versionAtLeast huggingface-hub.version "1.0";
     homepage = "https://github.com/huggingface/transformers";
diff --git a/pkgs/development/python-modules/transformers/default.nix b/pkgs/development/python-modules/transformers/default.nix
index 89dadbe00427..4f15bb875171 100644
--- a/pkgs/development/python-modules/transformers/default.nix
+++ b/pkgs/development/python-modules/transformers/default.nix
@@ -211,6 +211,11 @@ buildPythonPackage (finalAttrs: {
 
   pythonImportsCheck = [ "transformers" ];
 
+  passthru = {
+    # bulk updater uses wrong tag
+    skipBulkUpdate = true;
+  };
+
   meta = {
     homepage = "https://github.com/huggingface/transformers";
     description = "Natural Language Processing for TensorFlow 2.0 and PyTorch";
