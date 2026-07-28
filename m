From: "Sarah Clark" <seclark@nextquestion.net>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] python3Packages.dlinfo: select platform-appropriate tests
Date: Tue, 28 Jul 2026 17:22:42 +0000
Message-ID: <546760.patch.47e0278a5bd7@nixpkgs.nixlore.dev>
In-Reply-To: <546760@nixpkgs.nixlore.dev>
References: <546760@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/546760/commits/47e0278a5bd75447c7507a4346c6d5e1dd0d8ffd
X-GitHub-Login: sarahec
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

*nix with glibc needs a different test than darwinhas a specific test as
does darwin.
---
 pkgs/development/python-modules/dlinfo/default.nix | 9 ++++++++-
 1 file changed, 8 insertions(+), 1 deletion(-)

diff --git a/pkgs/development/python-modules/dlinfo/default.nix b/pkgs/development/python-modules/dlinfo/default.nix
index 1937f601ff22..b418484fec03 100644
--- a/pkgs/development/python-modules/dlinfo/default.nix
+++ b/pkgs/development/python-modules/dlinfo/default.nix
@@ -23,6 +23,14 @@ buildPythonPackage rec {
 
   nativeCheckInputs = [ pytestCheckHook ];
 
+  enabledTestPaths =
+    if stdenv.hostPlatform.isDarwin then
+      [
+        "tests/dlinfo_macosx_mock_test.py"
+      ]
+    else
+      [ "tests/dlinfo_glibc_test.py" ];
+
   pythonImportsCheck = [ "dlinfo" ];
 
   meta = {
@@ -31,6 +39,5 @@ buildPythonPackage rec {
     homepage = "https://github.com/fphammerle/python-dlinfo";
     license = lib.licenses.mit;
     maintainers = with lib.maintainers; [ dotlambda ];
-    broken = stdenv.hostPlatform.isDarwin;
   };
 }
