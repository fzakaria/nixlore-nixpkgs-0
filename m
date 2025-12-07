From: "Gaetan Lepage" <gaetan@glepage.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 3/4] python3Packages.lerobot: 0.4.2 -> 0.4.3
Date: Sun, 07 Dec 2025 20:03:05 +0000
Message-ID: <468769.patch.deb495550331@nixpkgs.nixlore.dev>
In-Reply-To: <468769@nixpkgs.nixlore.dev>
References: <468769@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/468769/commits/deb4955503319320edc4f757fc3e847dfd0a703c
X-GitHub-Login: GaetanLepage
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Diff: https://github.com/huggingface/lerobot/compare/v0.4.2...v0.4.3

Changelog: https://github.com/huggingface/lerobot/releases/tag/v0.4.3
---
 .../python-modules/lerobot/default.nix        | 23 ++++++-------------
 1 file changed, 7 insertions(+), 16 deletions(-)

diff --git a/pkgs/development/python-modules/lerobot/default.nix b/pkgs/development/python-modules/lerobot/default.nix
index 4a3783819b24..0cfd75ad5c6b 100644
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
@@ -68,8 +57,10 @@ buildPythonPackage (finalAttrs: {
 
   pythonRelaxDeps = [
     "av"
+    "datasets"
     "draccus"
     "gymnasium"
+    "huggingface-hub"
     "rerun-sdk"
     "torch"
     "torchvision"
@@ -101,9 +92,7 @@ buildPythonPackage (finalAttrs: {
     torchvision
     wandb
   ]
-  ++ imageio.optional-dependencies.ffmpeg
-  ++ huggingface-hub.optional-dependencies.hf_transfer
-  ++ huggingface-hub.optional-dependencies.cli;
+  ++ imageio.optional-dependencies.ffmpeg;
 
   pythonImportsCheck = [ "lerobot" ];
 
@@ -123,6 +112,8 @@ buildPythonPackage (finalAttrs: {
     # Require internet access
     "test_act_backbone_lr"
     "test_backward_compatibility"
+    "test_convert_image_to_video_dataset"
+    "test_convert_image_to_video_dataset_subset_episodes"
     "test_dataset_initialization"
     "test_factory"
     "test_from_pretrained_nonexistent_path"
