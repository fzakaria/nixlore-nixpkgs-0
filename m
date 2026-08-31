From: "Gaetan Lepage" <gaetan@glepage.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 2/3] python3Packages.torchrl: 0.13.3 -> 0.14.0
Date: Mon, 31 Aug 2026 11:27:36 +0000
Message-ID: <558357.patch.f17ee1e2a4be@nixpkgs.nixlore.dev>
In-Reply-To: <558357@nixpkgs.nixlore.dev>
References: <558357@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/558357/commits/f17ee1e2a4beeb3b1295140d5d8881e3cd30ff10
X-GitHub-Login: GaetanLepage
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Diff: https://github.com/pytorch/rl/compare/v0.13.3...6e18e35b2c68be1a56afebfb0676d217925114cd
---
 .../development/python-modules/torchrl/default.nix | 14 +++++++++-----
 1 file changed, 9 insertions(+), 5 deletions(-)

diff --git a/pkgs/development/python-modules/torchrl/default.nix b/pkgs/development/python-modules/torchrl/default.nix
index e69d8c102bac..9f442c370fc0 100644
--- a/pkgs/development/python-modules/torchrl/default.nix
+++ b/pkgs/development/python-modules/torchrl/default.nix
@@ -76,15 +76,18 @@
 
 buildPythonPackage (finalAttrs: {
   pname = "torchrl";
-  version = "0.13.3";
+  version = "0.14.0";
   pyproject = true;
   __structuredAttrs = true;
 
+  # No tags have been made for 0.14.0
+  # https://github.com/pytorch/rl/pull/4108#issuecomment-5558175190
   src = fetchFromGitHub {
     owner = "pytorch";
     repo = "rl";
-    tag = "v${finalAttrs.version}";
-    hash = "sha256-GdiGZZlx8olRMzl4CJD11S1+q0+pOeCD2wrDPcji5p0=";
+    # tag = "v${finalAttrs.version}";
+    rev = "6e18e35b2c68be1a56afebfb0676d217925114cd";
+    hash = "sha256-a1Ehbr6N5w9sVH1ygFhlPEm8J51zIrXB37N18OQqiDM=";
   };
 
   postPatch = ''
@@ -191,8 +194,8 @@ buildPythonPackage (finalAttrs: {
   '';
 
   nativeCheckInputs = [
-    h5py
     gymnasium
+    h5py
     imageio
     pytest-rerunfailures
     pytestCheckHook
@@ -310,7 +313,8 @@ buildPythonPackage (finalAttrs: {
   meta = {
     description = "Modular, primitive-first, python-first PyTorch library for Reinforcement Learning";
     homepage = "https://github.com/pytorch/rl";
-    changelog = "https://github.com/pytorch/rl/releases/tag/${finalAttrs.src.tag}";
+    # TODO: uncomment when src is using a git tag again
+    # changelog = "https://github.com/pytorch/rl/releases/tag/${finalAttrs.src.tag}";
     license = lib.licenses.mit;
     maintainers = with lib.maintainers; [ GaetanLepage ];
   };
