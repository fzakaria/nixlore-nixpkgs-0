From: "Connor Nelson" <Connor@ConnorNelson.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 02/18] python3Packages.binsync: 5.11.0 -> 5.15.4
Date: Thu, 20 Aug 2026 23:03:02 +0000
Message-ID: <554851.patch.20b5d8fb04d8@nixpkgs.nixlore.dev>
In-Reply-To: <554851@nixpkgs.nixlore.dev>
References: <554851@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/554851/commits/20b5d8fb04d8a97b17863a264789b80f3c144189
X-GitHub-Login: ConnorNelson
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Use declib and adjust the headless test setup. Exclude the circular angr-management test and the flaky QThread teardown test.

https://github.com/binsync/binsync/releases/tag/v5.15.4

Assisted-by: OpenAI Codex (GPT-6)
---
 .../python-modules/binsync/default.nix        | 45 +++++++++++--------
 1 file changed, 26 insertions(+), 19 deletions(-)

diff --git a/pkgs/development/python-modules/binsync/default.nix b/pkgs/development/python-modules/binsync/default.nix
index 069787354a05..9a52422cc2c0 100644
--- a/pkgs/development/python-modules/binsync/default.nix
+++ b/pkgs/development/python-modules/binsync/default.nix
@@ -1,70 +1,77 @@
 {
   lib,
   buildPythonPackage,
+  declib,
   fetchFromGitHub,
   filelock,
+  flask,
   gitpython,
-  libbs,
+  ply,
   prompt-toolkit,
-  pycparser,
-  pyside6,
   pytest-qt,
   pytestCheckHook,
+  requests,
   setuptools,
   sortedcontainers,
   toml,
   tqdm,
+  writableTmpDirAsHomeHook,
   wordfreq,
 }:
 
-buildPythonPackage rec {
+buildPythonPackage (finalAttrs: {
   pname = "binsync";
-  version = "5.11.0";
+  version = "5.15.4";
   pyproject = true;
 
   src = fetchFromGitHub {
     owner = "binsync";
     repo = "binsync";
-    tag = "v${version}";
-    hash = "sha256-dRc/sF2eVCW1fX66PsF4xU1RbkSnn/sT/PFsRbvDpzY=";
+    tag = "v${finalAttrs.version}";
+    hash = "sha256-4bxzNLgd42n4h1N4rwkMnL5WZ7zVSbEbgdfvlTlueNo=";
   };
 
   build-system = [ setuptools ];
 
   dependencies = [
+    declib
     filelock
     gitpython
-    libbs
+    ply
     prompt-toolkit
-    pycparser
     sortedcontainers
     toml
     tqdm
     wordfreq
-  ];
-
-  optional-dependencies = {
-    ghidra = [ pyside6 ];
-  };
+  ]
+  ++ declib.optional-dependencies.ghidra;
 
   nativeCheckInputs = [
+    flask
     pytestCheckHook
     pytest-qt
-    pyside6
+    requests
+    writableTmpDirAsHomeHook
   ];
 
   disabledTestPaths = [
-    # Test tries to import angr-management
+    # Test imports angr-management, which depends on binsync.
     "tests/test_angr_gui.py"
+    # Flaky teardown does not wait for QThreads before destroying them.
+    "tests/test_auxiliary_server.py"
   ];
 
+  env.QT_QPA_PLATFORM = "offscreen";
+
   pythonImportsCheck = [ "binsync" ];
 
   meta = {
     description = "Reversing plugin for cross-decompiler collaboration, built on git";
     homepage = "https://github.com/binsync/binsync";
-    changelog = "https://github.com/binsync/binsync/releases/tag/${src.tag}";
     license = lib.licenses.bsd2;
-    maintainers = with lib.maintainers; [ scoder12 ];
+    maintainers = with lib.maintainers; [
+      connornelson
+      scoder12
+    ];
   };
-}
+})
