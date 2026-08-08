From: "Sigmanificient" <edhyjox@gmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/2] python3Packages.htmlgen: use unittestCheckHook
Date: Sat, 08 Aug 2026 20:12:30 +0000
Message-ID: <550586.patch.1554a1a7f0b4@nixpkgs.nixlore.dev>
In-Reply-To: <550586@nixpkgs.nixlore.dev>
References: <550586@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/550586/commits/1554a1a7f0b401aa340610284041f1ce82513ce2
X-GitHub-Login: Sigmanificient
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 .../python-modules/htmlgen/default.nix         | 18 +++++++++---------
 1 file changed, 9 insertions(+), 9 deletions(-)

diff --git a/pkgs/development/python-modules/htmlgen/default.nix b/pkgs/development/python-modules/htmlgen/default.nix
index 6dbb101b552e..255f5674328f 100644
--- a/pkgs/development/python-modules/htmlgen/default.nix
+++ b/pkgs/development/python-modules/htmlgen/default.nix
@@ -9,6 +9,8 @@
   # dependencies
   asserts,
   mypy,
+
+  unittestCheckHook,
 }:
 
 buildPythonPackage rec {
@@ -33,17 +35,15 @@ buildPythonPackage rec {
 
   nativeCheckInputs = [
     asserts
+    unittestCheckHook
   ];
-  # From some reason, using unittestCheckHook doesn't work, and the list of
-  # test files have to be used explicitly, and also without the `discover`
-  # argument.
-  checkPhase = ''
-    runHook preCheck
-
-    python -m unittest test_htmlgen/*.py
 
-    runHook postCheck
-  '';
+  unittestFlags = [
+    "--start"
+    "test_htmlgen"
+    "--pattern"
+    "*.py"
+  ];
 
   pythonImportsCheck = [
     "htmlgen"
