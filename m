From: "Sarah Clark" <seclark@nextquestion.net>
To: nixpkgs@nixlore.dev
Subject: [PATCH 5/5] python3Packages.pydevd: 3.3.0 -> 3.4.1
Date: Mon, 05 Jan 2026 19:06:54 +0000
Message-ID: <477241.patch.18c9400fc9fd@nixpkgs.nixlore.dev>
In-Reply-To: <477241@nixpkgs.nixlore.dev>
References: <477241@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/477241/commits/18c9400fc9fd27ca7bd050d9f52430b7068b9316
X-GitHub-Login: sarahec
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Also disabled on python3.14 due to current incompatibility.

DIFF: https://github.com/fabioz/PyDev.Debugger/compare/pydev_debugger_3_3_0...pydev_debugger_3_4_1
---
 .../python-modules/pydevd/default.nix            | 16 ++++++++++------
 1 file changed, 10 insertions(+), 6 deletions(-)

diff --git a/pkgs/development/python-modules/pydevd/default.nix b/pkgs/development/python-modules/pydevd/default.nix
index 47280989ba08..8e7bda0f9008 100644
--- a/pkgs/development/python-modules/pydevd/default.nix
+++ b/pkgs/development/python-modules/pydevd/default.nix
@@ -10,25 +10,25 @@
   pytest-xdist,
   pytestCheckHook,
   pythonAtLeast,
-  pythonOlder,
   trio,
   untangle,
 }:
 
 buildPythonPackage rec {
   pname = "pydevd";
-  version = "3.3.0";
+  version = "3.4.1";
   pyproject = true;
 
-  disabled = pythonOlder "3.8";
-
   src = fetchFromGitHub {
     owner = "fabioz";
     repo = "PyDev.Debugger";
-    rev = "pydev_debugger_${lib.replaceStrings [ "." ] [ "_" ] version}";
-    hash = "sha256-V5pM0xnMFnpR1oK0purHFCV3wu+4fOmd72kmy7pVeyk=";
+    tag = "pydev_debugger_${lib.replaceStrings [ "." ] [ "_" ] version}";
+    hash = "sha256-srcYeN4IsnX/B0AWLynr62UC5o+DcjnUrGjcTpvHTCM=";
   };
 
+  # https://github.com/fabioz/PyDev.Debugger/issues/316
+  disabled = pythonAtLeast "3.14";
+
   postPatch = ''
     sed -i '/addopts/d' pytest.ini
   '';
@@ -49,6 +49,10 @@ buildPythonPackage rec {
     untangle
   ];
 
+  enabledTestPaths = [
+    "tests/"
+  ];
+
   disabledTests = [
     # Require network connection
     "test_completion_sockets_and_messages"
