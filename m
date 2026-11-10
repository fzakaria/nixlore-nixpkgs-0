From: =?utf-8?q?Robert_Sch=C3=BCtz?= <nix@dotlambda.de>
To: nixpkgs@nixlore.dev
Subject: [PATCH 2/4] python3Packages.pythonMetadataCheckHook: also check non-pyproject packages
Date: Tue, 10 Nov 2026 17:57:22 +0000
Message-ID: <586294.patch.eb4cfc5779c0@nixpkgs.nixlore.dev>
In-Reply-To: <586294@nixpkgs.nixlore.dev>
References: <586294@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/586294/commits/eb4cfc5779c03f6174a440f9db15941d9118bb45
X-GitHub-Login: dotlambda
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 .../interpreters/python/mk-python-derivation.nix  | 15 +++------------
 1 file changed, 3 insertions(+), 12 deletions(-)

diff --git a/pkgs/development/interpreters/python/mk-python-derivation.nix b/pkgs/development/interpreters/python/mk-python-derivation.nix
index b7884e6c5e9c..583217b7cedb 100644
--- a/pkgs/development/interpreters/python/mk-python-derivation.nix
+++ b/pkgs/development/interpreters/python/mk-python-derivation.nix
@@ -349,18 +349,9 @@ lib.extendMkDerivation {
         # This is a test, however, it should be ran independent of the checkPhase and checkInputs
         pythonImportsCheckHook
       ]
-      ++
-        optionals
-          (
-            finalAttrs ? "pname"
-            && finalAttrs ? "version"
-            # METADATA is unlikely to be correct if pyproject is false or null.
-            && pyproject == true
-            && !isBootstrapPackage
-          )
-          [
-            pythonMetadataCheckHook
-          ]
+      ++ optionals (finalAttrs ? "pname" && finalAttrs ? "version" && !isBootstrapPackage) [
+        pythonMetadataCheckHook
+      ]
       ++ optionals (python.pythonAtLeast "3.3") [
         # Optionally enforce PEP420 for python3
         pythonNamespacesHook
