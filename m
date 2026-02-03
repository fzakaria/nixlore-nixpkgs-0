From: "Gaetan Lepage" <gaetan@glepage.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/2] python3Packages.numericalunits: use finalAttrs
Date: Tue, 03 Feb 2026 14:55:43 +0000
Message-ID: <486579.patch.7bf227bd3206@nixpkgs.nixlore.dev>
In-Reply-To: <486579@nixpkgs.nixlore.dev>
References: <486579@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/486579/commits/7bf227bd3206394ab5f9df29a341534dc7940011
X-GitHub-Login: GaetanLepage
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 .../development/python-modules/numericalunits/default.nix | 8 +++++---
 1 file changed, 5 insertions(+), 3 deletions(-)

diff --git a/pkgs/development/python-modules/numericalunits/default.nix b/pkgs/development/python-modules/numericalunits/default.nix
index b4b463ddc5d8..93d5e2b8e545 100644
--- a/pkgs/development/python-modules/numericalunits/default.nix
+++ b/pkgs/development/python-modules/numericalunits/default.nix
@@ -6,7 +6,7 @@
   pytestCheckHook,
 }:
 
-buildPythonPackage rec {
+buildPythonPackage (finalAttrs: {
   pname = "numericalunits";
   version = "1.26";
   pyproject = true;
@@ -14,7 +14,7 @@ buildPythonPackage rec {
   src = fetchFromGitHub {
     owner = "sbyrnes321";
     repo = "numericalunits";
-    tag = "numericalunits-${version}";
+    tag = "numericalunits-${finalAttrs.version}";
     hash = "sha256-vPB1r+j+p9n+YLnBjHuk2t+QSr+adEOjyC45QSbeb4M=";
   };
 
@@ -26,6 +26,8 @@ buildPythonPackage rec {
     pytestCheckHook
   ];
 
+  pythonImportsCheck = [ "numericalunits" ];
+
   enabledTestPaths = [
     "tests/tests.py"
   ];
@@ -36,4 +38,4 @@ buildPythonPackage rec {
     license = lib.licenses.mit;
     maintainers = with lib.maintainers; [ nickcao ];
   };
-}
+})
