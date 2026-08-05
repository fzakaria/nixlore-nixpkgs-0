From: "Gaetan Lepage" <gaetan@glepage.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 8/9] python3Packages.torchrl: 0.13.1 -> 0.13.3
Date: Wed, 05 Aug 2026 11:40:35 +0000
Message-ID: <549501.patch.723681f97606@nixpkgs.nixlore.dev>
In-Reply-To: <549501@nixpkgs.nixlore.dev>
References: <549501@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/549501/commits/723681f976063f75894e6ef37a21a3c2f5876866
X-GitHub-Login: GaetanLepage
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Diff: https://github.com/pytorch/rl/compare/v0.13.1...v0.13.3

Changelog: https://github.com/pytorch/rl/releases/tag/v0.13.3
---
 .../python-modules/torchrl/default.nix          | 17 ++++++++++++++---
 1 file changed, 14 insertions(+), 3 deletions(-)

diff --git a/pkgs/development/python-modules/torchrl/default.nix b/pkgs/development/python-modules/torchrl/default.nix
index a52bc0323e3c..e69d8c102bac 100644
--- a/pkgs/development/python-modules/torchrl/default.nix
+++ b/pkgs/development/python-modules/torchrl/default.nix
@@ -15,6 +15,7 @@
 
   # dependencies
   cloudpickle,
+  hoptorch,
   packaging,
   pyvers,
   tensordict,
@@ -75,7 +76,7 @@
 
 buildPythonPackage (finalAttrs: {
   pname = "torchrl";
-  version = "0.13.1";
+  version = "0.13.3";
   pyproject = true;
   __structuredAttrs = true;
 
@@ -83,7 +84,7 @@ buildPythonPackage (finalAttrs: {
     owner = "pytorch";
     repo = "rl";
     tag = "v${finalAttrs.version}";
-    hash = "sha256-xnQLwOofHwdRvrOMNJpAEiOT7BEfxoPmrcxw2H3CTvI=";
+    hash = "sha256-GdiGZZlx8olRMzl4CJD11S1+q0+pOeCD2wrDPcji5p0=";
   };
 
   postPatch = ''
@@ -104,10 +105,11 @@ buildPythonPackage (finalAttrs: {
 
   dependencies = [
     cloudpickle
+    hoptorch
     numpy
     packaging
-    tensordict
     pyvers
+    tensordict
     torch
   ];
 
@@ -204,6 +206,15 @@ buildPythonPackage (finalAttrs: {
   ++ finalAttrs.passthru.optional-dependencies.rendering;
 
   disabledTests = [
+    # mujoco.FatalError: an OpenGL platform library has not been loaded into this process, this most
+    # likely means that a valid OpenGL context has not been created before mjr_makeContext was
+    # called
+    "test_from_pixels_spec_and_rollout"
+
+    # Hang forever
+    "test_pixels_only_drops_observation_key"
+    "test_render_method"
+
     # Require network
     "test_create_or_load_dataset"
     "test_from_text_env_tokenizer"
