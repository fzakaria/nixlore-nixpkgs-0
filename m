From: "Sigmanificient" <edhyjox@gmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] python3Packages.easyprocess: enable tests
Date: Mon, 20 Jul 2026 00:09:30 +0000
Message-ID: <543657.patch.b91faa7a5aa1@nixpkgs.nixlore.dev>
In-Reply-To: <543657@nixpkgs.nixlore.dev>
References: <543657@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/543657/commits/b91faa7a5aa1a6e7061ad0a3ff7aa6e8cdefe531
X-GitHub-Login: Sigmanificient
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 .../python-modules/easyprocess/default.nix    | 20 +++++++++++++++++--
 1 file changed, 18 insertions(+), 2 deletions(-)

diff --git a/pkgs/development/python-modules/easyprocess/default.nix b/pkgs/development/python-modules/easyprocess/default.nix
index fd533a2bf978..c6cacf55bc67 100644
--- a/pkgs/development/python-modules/easyprocess/default.nix
+++ b/pkgs/development/python-modules/easyprocess/default.nix
@@ -3,6 +3,12 @@
   buildPythonPackage,
   fetchPypi,
   setuptools,
+  pytestCheckHook,
+  pytest-timeout,
+  pyvirtualdisplay,
+  imagemagick,
+  inetutils,
+  xvfb,
 }:
 
 buildPythonPackage (finalAtrrs: {
@@ -22,8 +28,18 @@ buildPythonPackage (finalAtrrs: {
     setuptools
   ];
 
-  # No tests
-  doCheck = false;
+  nativeCheckInputs = [
+    pytestCheckHook
+    pytest-timeout
+    (pyvirtualdisplay.overridePythonAttrs { doCheck = false; }) # avoid reference loop
+    imagemagick
+    inetutils
+    xvfb
+  ];
+
+  disabledTests = [
+    "test_deadlock_pipe" # hangs, https://github.com/ponty/EasyProcess/issues/24
+  ];
 
   meta = {
     description = "Easy to use python subprocess interface";
