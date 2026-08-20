From: =?utf-8?q?Sandro_J=C3=A4ckel?= <sandro.jaeckel@gmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] python3Packages.accelerate: speed up tests by using pytest-xdist
Date: Thu, 20 Aug 2026 03:51:41 +0000
Message-ID: <554580.patch.15064da12cec@nixpkgs.nixlore.dev>
In-Reply-To: <554580@nixpkgs.nixlore.dev>
References: <554580@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/554580/commits/15064da12cecbc7f0afe85cb90bf1453580839d9
X-GitHub-Login: SuperSandro2000
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

From ~86.84s to ~54.02s on my machine
---
 pkgs/development/python-modules/accelerate/default.nix | 4 ++++
 1 file changed, 4 insertions(+)

diff --git a/pkgs/development/python-modules/accelerate/default.nix b/pkgs/development/python-modules/accelerate/default.nix
index b1a3d57db386..716f8f1d559b 100644
--- a/pkgs/development/python-modules/accelerate/default.nix
+++ b/pkgs/development/python-modules/accelerate/default.nix
@@ -21,6 +21,8 @@
   addBinToPathHook,
   evaluate,
   parameterized,
+  pytest-order,
+  pytest-xdist,
   pytestCheckHook,
   torchvision,
   transformers,
@@ -57,6 +59,8 @@ buildPythonPackage (finalAttrs: {
     addBinToPathHook
     evaluate
     parameterized
+    pytest-order
+    pytest-xdist
     pytestCheckHook
     torchvision
     transformers
