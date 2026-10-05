From: "liberodark" <liberodark@gmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/2] python3Packages.torchrl: fix tests
Date: Mon, 05 Oct 2026 13:26:55 +0000
Message-ID: <570513.patch.21e9d3557a7f@nixpkgs.nixlore.dev>
In-Reply-To: <570513@nixpkgs.nixlore.dev>
References: <570513@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/570513/commits/21e9d3557a7f076affd718aa55d0c59e361b3623
X-GitHub-Login: liberodark
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/development/python-modules/torchrl/default.nix | 5 +++++
 1 file changed, 5 insertions(+)

diff --git a/pkgs/development/python-modules/torchrl/default.nix b/pkgs/development/python-modules/torchrl/default.nix
index 93e4fd341ceb..684c08100044 100644
--- a/pkgs/development/python-modules/torchrl/default.nix
+++ b/pkgs/development/python-modules/torchrl/default.nix
@@ -73,6 +73,7 @@
   pytestCheckHook,
   pyyaml,
   scipy,
+  writableTmpDirAsHomeHook,
 }:
 
 buildPythonPackage (finalAttrs: {
@@ -212,6 +213,7 @@ buildPythonPackage (finalAttrs: {
     pyyaml
     scipy
     torchvision
+    writableTmpDirAsHomeHook
   ]
   ++ finalAttrs.passthru.optional-dependencies.atari
   ++ finalAttrs.passthru.optional-dependencies.gym-continuous
@@ -250,6 +252,9 @@ buildPythonPackage (finalAttrs: {
     # ray.exceptions.RuntimeEnvSetupError: Failed to set up runtime environment
     "TestRayCollector"
 
+    # AttributeError: module 'ray.internal' has no attribute 'free'
+    "test_ray_collector_stats"
+
     # torchrl is incompatible with gymnasium>=1.0
     # https://github.com/pytorch/rl/discussions/2483
     "test_resetting_strategies"
