From: "Gaetan Lepage" <gaetan@glepage.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] python3Packages.lerobot: 0.4.2 -> 0.4.3
Date: Fri, 30 Jan 2026 23:26:36 +0000
Message-ID: <485500.patch.305c8e09b412@nixpkgs.nixlore.dev>
In-Reply-To: <485500@nixpkgs.nixlore.dev>
References: <485500@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/485500/commits/305c8e09b4121cc5da98e412f7d38d71a471fea9
X-GitHub-Login: GaetanLepage
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Diff: https://github.com/huggingface/lerobot/compare/v0.4.2...v0.4.3

Changelog: https://github.com/huggingface/lerobot/releases/tag/v0.4.3
---
 .../python-modules/lerobot/default.nix         | 18 +++++-------------
 1 file changed, 5 insertions(+), 13 deletions(-)

diff --git a/pkgs/development/python-modules/lerobot/default.nix b/pkgs/development/python-modules/lerobot/default.nix
index 4a3783819b24..675833d6ec06 100644
--- a/pkgs/development/python-modules/lerobot/default.nix
+++ b/pkgs/development/python-modules/lerobot/default.nix
@@ -39,27 +39,16 @@
 
 buildPythonPackage (finalAttrs: {
   pname = "lerobot";
-  version = "0.4.2";
+  version = "0.4.3";
   pyproject = true;
 
   src = fetchFromGitHub {
     owner = "huggingface";
     repo = "lerobot";
     tag = "v${finalAttrs.version}";
-    hash = "sha256-qBbXFvVQ+cESBrNy8NIoT6GR6dqzeLbRNe3JmcpiiTw=";
+    hash = "sha256-3z8gyK9bx5GpFXM/kLbxume/e8F2U84yUTUhmn57mLs=";
   };
 
-  # ValueError: mutable default <class 'lerobot.configs.types.PolicyFeature'> for field value is not allowed: use default_factory
-  postPatch = ''
-    substituteInPlace tests/processor/test_pipeline.py \
-      --replace-fail \
-        "from dataclasses import dataclass" \
-        "from dataclasses import dataclass, field" \
-      --replace-fail \
-        "value: PolicyFeature = PolicyFeature(type=FeatureType.STATE, shape=(1,))" \
-        "value: PolicyFeature = field(default_factory=lambda: PolicyFeature(type=FeatureType.STATE, shape=(1,)))"
-  '';
-
   build-system = [
     cmake
     setuptools
@@ -68,6 +57,7 @@ buildPythonPackage (finalAttrs: {
 
   pythonRelaxDeps = [
     "av"
+    "datasets"
     "draccus"
     "gymnasium"
     "rerun-sdk"
@@ -123,6 +113,8 @@ buildPythonPackage (finalAttrs: {
     # Require internet access
     "test_act_backbone_lr"
     "test_backward_compatibility"
+    "test_convert_image_to_video_dataset"
+    "test_convert_image_to_video_dataset_subset_episodes"
     "test_dataset_initialization"
     "test_factory"
     "test_from_pretrained_nonexistent_path"
