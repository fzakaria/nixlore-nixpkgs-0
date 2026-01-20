From: "SkohTV" <contact@skoh.dev>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/2] python3Packages.assay: fix for python 3.14
Date: Tue, 20 Jan 2026 23:07:08 +0000
Message-ID: <482109.patch.ac00c3044131@nixpkgs.nixlore.dev>
In-Reply-To: <482109@nixpkgs.nixlore.dev>
References: <482109@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/482109/commits/ac00c30441318e37c6fb3b307c88fd11e7722764
X-GitHub-Login: SkohTV
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/development/python-modules/assay/default.nix | 10 +++++++++-
 1 file changed, 9 insertions(+), 1 deletion(-)

diff --git a/pkgs/development/python-modules/assay/default.nix b/pkgs/development/python-modules/assay/default.nix
index 468e3254a451..d4cdd4d04cf5 100644
--- a/pkgs/development/python-modules/assay/default.nix
+++ b/pkgs/development/python-modules/assay/default.nix
@@ -3,12 +3,13 @@
   buildPythonPackage,
   fetchFromGitHub,
   pythonAtLeast,
+  setuptools,
 }:
 
 buildPythonPackage {
   pname = "assay";
   version = "0-unstable-2024-05-09";
-  format = "setuptools";
+  pyproject = true;
 
   src = fetchFromGitHub {
     owner = "brandon-rhodes";
@@ -17,6 +18,13 @@ buildPythonPackage {
     hash = "sha256-zYpLtcXZ16EJWKSCqxFkSz/G9PwIZEQGBrYiJKuqnc4=";
   };
 
+  build-system = [ setuptools ];
+
+  postPatch = lib.optionalString (pythonAtLeast "3.14") ''
+    substituteInPlace assay/assertion.py \
+      --replace-fail "op.load_assertion_error" "op.load_common_constant"
+  '';
+
   pythonImportsCheck = [ "assay" ];
 
   meta = {
