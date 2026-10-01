From: "Gaetan Lepage" <gaetan@glepage.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 12/17] python3Packages.lerobot: fix compatibility with huggingface-hub 2.x and datasets 5.x
Date: Thu, 01 Oct 2026 08:54:53 +0000
Message-ID: <568954.patch.9fabcf73f9c2@nixpkgs.nixlore.dev>
In-Reply-To: <568954@nixpkgs.nixlore.dev>
References: <568954@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/568954/commits/9fabcf73f9c2bc670f91344764ab86fabb3c7ae9
X-GitHub-Login: GaetanLepage
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Assisted-by: Claude Code (claude-opus-5-5)
---
 .../development/python-modules/lerobot/default.nix | 14 ++++++++++++++
 1 file changed, 14 insertions(+)

diff --git a/pkgs/development/python-modules/lerobot/default.nix b/pkgs/development/python-modules/lerobot/default.nix
index 8f99973b4293..a7805ece8aef 100644
--- a/pkgs/development/python-modules/lerobot/default.nix
+++ b/pkgs/development/python-modules/lerobot/default.nix
@@ -58,6 +58,18 @@ buildPythonPackage (finalAttrs: {
         --replace-fail \
           "int(video_stream.base_rate)" \
           "int(float(video_stream.base_rate))"
+    ''
+    # huggingface-hub 2.x compatibility, pending upstream inclusion:
+    # https://github.com/huggingface/lerobot/pull/5145
+    + ''
+      substituteInPlace src/lerobot/datasets/lerobot_dataset.py \
+        --replace-fail \
+          "hub_api.upload_large_folder(" \
+          "hub_api.upload_folder("
+      substituteInPlace src/lerobot/jobs/hf.py tests/jobs/test_hf.py \
+        --replace-fail \
+          "import httpx" \
+          "from huggingface_hub.utils import httpx"
     '';
 
   build-system = [
@@ -68,6 +80,8 @@ buildPythonPackage (finalAttrs: {
 
   pythonRelaxDeps = [
     "cmake"
+    "datasets"
+    "huggingface-hub"
     "numpy"
     "packaging"
     "setuptools"
