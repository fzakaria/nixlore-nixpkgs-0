From: "Sarah Clark" <seclark@nextquestion.net>
To: nixpkgs@nixlore.dev
Subject: [PATCH 2/2] python3Packages.func-timeout: disable timing-sensitive tests that fail under load
Date: Thu, 06 Nov 2025 23:56:41 +0000
Message-ID: <459311.patch.3914320ec019@nixpkgs.nixlore.dev>
In-Reply-To: <459311@nixpkgs.nixlore.dev>
References: <459311@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/459311/commits/3914320ec01900e4fa616f1a352d3a5eca77e372
X-GitHub-Login: sarahec
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/development/python-modules/func-timeout/default.nix | 9 +++++++++
 1 file changed, 9 insertions(+)

diff --git a/pkgs/development/python-modules/func-timeout/default.nix b/pkgs/development/python-modules/func-timeout/default.nix
index 836ac9b6718d..8b6a09149f30 100644
--- a/pkgs/development/python-modules/func-timeout/default.nix
+++ b/pkgs/development/python-modules/func-timeout/default.nix
@@ -18,6 +18,15 @@ buildPythonPackage rec {
 
   nativeCheckInputs = [ pytestCheckHook ];
 
+  disabledTests = [
+    # Calculates the amount of time the machine slept but doesn't account for heavy loads
+    "test_retry"
+    "test_funcSetTimeout"
+    "test_funcSetTimeCalculate"
+    "test_funcSetTimeCalculateWithOverride"
+    "test_setFuncTimeoutetry"
+  ];
+
   pythonImportsCheck = [ "func_timeout" ];
 
   meta = {
