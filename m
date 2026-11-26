From: =?utf-8?q?Robert_Sch=C3=BCtz?= <nix@dotlambda.de>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] python3Packages.pythonMetadataCheckHook: don't run when `pyproject = false`
Date: Thu, 26 Nov 2026 17:42:09 +0000
Message-ID: <593737.patch.444fdc84ba57@nixpkgs.nixlore.dev>
In-Reply-To: <593737@nixpkgs.nixlore.dev>
References: <593737@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/593737/commits/444fdc84ba574011ff426714d1547ed13ef98bf1
X-GitHub-Login: dotlambda
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 .../interpreters/python/mk-python-derivation.nix         | 9 ++++++---
 1 file changed, 6 insertions(+), 3 deletions(-)

diff --git a/pkgs/development/interpreters/python/mk-python-derivation.nix b/pkgs/development/interpreters/python/mk-python-derivation.nix
index 20ff511200ca..5d7f847c6528 100644
--- a/pkgs/development/interpreters/python/mk-python-derivation.nix
+++ b/pkgs/development/interpreters/python/mk-python-derivation.nix
@@ -349,9 +349,12 @@ lib.extendMkDerivation {
         # This is a test, however, it should be ran independent of the checkPhase and checkInputs
         pythonImportsCheckHook
       ]
-      ++ optionals (finalAttrs ? "pname" && finalAttrs ? "version" && !isBootstrapPackage) [
-        pythonMetadataCheckHook
-      ]
+      ++
+        optionals
+          (finalAttrs ? "pname" && finalAttrs ? "version" && !isBootstrapPackage && pyproject != false)
+          [
+            pythonMetadataCheckHook
+          ]
       ++ optionals (python.pythonAtLeast "3.3") [
         # Optionally enforce PEP420 for python3
         pythonNamespacesHook
