From: =?utf-8?q?Robert_Sch=C3=BCtz?= <nix@dotlambda.de>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] python3Packages.thinc: reduce test dependencies
Date: Mon, 23 Mar 2026 01:28:15 +0000
Message-ID: <502372.patch.f1afb677daec@nixpkgs.nixlore.dev>
In-Reply-To: <502372@nixpkgs.nixlore.dev>
References: <502372@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/502372/commits/f1afb677daec2d5b1fc2b69b341d3d0941197076
X-GitHub-Login: dotlambda
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/development/python-modules/thinc/default.nix | 9 +++++----
 1 file changed, 5 insertions(+), 4 deletions(-)

diff --git a/pkgs/development/python-modules/thinc/default.nix b/pkgs/development/python-modules/thinc/default.nix
index 0663dd68023d..0bbdac74a222 100644
--- a/pkgs/development/python-modules/thinc/default.nix
+++ b/pkgs/development/python-modules/thinc/default.nix
@@ -23,9 +23,7 @@
   wasabi,
 
   # tests
-  coverage,
   hypothesis,
-  mock,
   pytestCheckHook,
 }:
 
@@ -41,6 +39,11 @@ buildPythonPackage (finalAttrs: {
     hash = "sha256-8nf+AWAD7Fy50XRJDINmyk42F7KMDhGgATwqbln3r04=";
   };
 
+  postPatch = ''
+    substituteInPlace pyproject.toml \
+      --replace-fail coverage.exceptions.CoverageWarning ""
+  '';
+
   build-system = [
     blis
     cymem
@@ -71,9 +74,7 @@ buildPythonPackage (finalAttrs: {
   pythonImportsCheck = [ "thinc" ];
 
   nativeCheckInputs = [
-    coverage
     hypothesis
-    mock
     pytestCheckHook
   ];
 
