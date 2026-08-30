From: "Harinn" <prinn.dev@pm.me>
To: nixpkgs@nixlore.dev
Subject: [PATCH 2/2] python3Packages.cvxopt: modernize
Date: Sun, 30 Aug 2026 15:15:34 +0000
Message-ID: <558081.patch.6dc3e5f47958@nixpkgs.nixlore.dev>
In-Reply-To: <558081@nixpkgs.nixlore.dev>
References: <558081@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/558081/commits/6dc3e5f479580b8f60aa8490c3167cbc482946cb
X-GitHub-Login: MiniHarinn
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/development/python-modules/cvxopt/default.nix | 10 +++++++---
 1 file changed, 7 insertions(+), 3 deletions(-)

diff --git a/pkgs/development/python-modules/cvxopt/default.nix b/pkgs/development/python-modules/cvxopt/default.nix
index c68620a3a314..52ce851715f9 100644
--- a/pkgs/development/python-modules/cvxopt/default.nix
+++ b/pkgs/development/python-modules/cvxopt/default.nix
@@ -19,15 +19,17 @@
 
 assert (!blas.isILP64) && (!lapack.isILP64);
 
-buildPythonPackage rec {
+buildPythonPackage (finalAttrs: {
   pname = "cvxopt";
   version = "1.3.3";
   pyproject = true;
 
+  __structuredAttrs = true;
+
   disabled = isPyPy; # hangs at [translation:info]
 
   src = fetchPypi {
-    inherit pname version;
+    inherit (finalAttrs) pname version;
     hash = "sha256-gFnO9B8fEVyHvJt1/sn4bblefwr88DpS1hm6Qz5EO8s=";
   };
 
@@ -73,6 +75,8 @@ buildPythonPackage rec {
     "tests"
   ];
 
+  pythonImportsCheck = [ "cvxopt" ];
+
   meta = {
     homepage = "https://cvxopt.org/";
     description = "Python Software for Convex Optimization";
@@ -89,4 +93,4 @@ buildPythonPackage rec {
     maintainers = with lib.maintainers; [ edwtjo ];
     license = lib.licenses.gpl3Plus;
   };
-}
+})
