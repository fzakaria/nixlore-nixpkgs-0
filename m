From: =?utf-8?q?Sandro_J=C3=A4ckel?= <sandro.jaeckel@gmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] python3Packages.pytorch-metric-learning: speed up tests by 2x
Date: Thu, 20 Aug 2026 03:51:11 +0000
Message-ID: <554579.patch.de02445432af@nixpkgs.nixlore.dev>
In-Reply-To: <554579@nixpkgs.nixlore.dev>
References: <554579@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/554579/commits/de02445432af80569cb1387a0eb7089b3421ba81
X-GitHub-Login: SuperSandro2000
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

From ~185.69s to ~98.05s
---
 .../python-modules/pytorch-metric-learning/default.nix          | 2 ++
 1 file changed, 2 insertions(+)

diff --git a/pkgs/development/python-modules/pytorch-metric-learning/default.nix b/pkgs/development/python-modules/pytorch-metric-learning/default.nix
index 374889c3bf6c..6a3d1bf2d50e 100644
--- a/pkgs/development/python-modules/pytorch-metric-learning/default.nix
+++ b/pkgs/development/python-modules/pytorch-metric-learning/default.nix
@@ -19,6 +19,7 @@
   tensorboard,
 
   # tests
+  pytest-xdist,
   pytestCheckHook,
   torchvision,
   writableTmpDirAsHomeHook,
@@ -69,6 +70,7 @@ buildPythonPackage rec {
 
   # package only requires `unittest`, but use `pytest` to exclude tests
   nativeCheckInputs = [
+    pytest-xdist
     pytestCheckHook
     torchvision
     writableTmpDirAsHomeHook
