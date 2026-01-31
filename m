From: "Gaetan Lepage" <gaetan@glepage.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 2/2] python3Packages.fastmri: skip failing tests on python>=3.14
Date: Sat, 31 Jan 2026 20:34:16 +0000
Message-ID: <485722.patch.205ea5d2204e@nixpkgs.nixlore.dev>
In-Reply-To: <485722@nixpkgs.nixlore.dev>
References: <485722@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/485722/commits/205ea5d2204ea659bb30fe48a25b657803abf834
X-GitHub-Login: GaetanLepage
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Tracking: https://github.com/NixOS/nixpkgs/issues/475732
---
 pkgs/development/python-modules/fastmri/default.nix | 7 +++++++
 1 file changed, 7 insertions(+)

diff --git a/pkgs/development/python-modules/fastmri/default.nix b/pkgs/development/python-modules/fastmri/default.nix
index 9b058f093083..1a2e61ab620f 100644
--- a/pkgs/development/python-modules/fastmri/default.nix
+++ b/pkgs/development/python-modules/fastmri/default.nix
@@ -2,6 +2,7 @@
   lib,
   buildPythonPackage,
   fetchFromGitHub,
+  pythonAtLeast,
 
   # build system
   setuptools,
@@ -66,6 +67,12 @@ buildPythonPackage (finalAttrs: {
 
   nativeCheckInputs = [ pytestCheckHook ];
 
+  disabledTests = lib.optionals (pythonAtLeast "3.14") [
+    # AttributeError: '...' object has no attribute '__annotations__'.
+    "test_unet_scripting"
+    "test_varnet_scripting"
+  ];
+
   disabledTestPaths = [
     # much older version of pytorch-lightning is used
     "tests/test_modules.py"
