From: =?utf-8?q?Robert_Sch=C3=BCtz?= <nix@dotlambda.de>
To: nixpkgs@nixlore.dev
Subject: [PATCH 053/100] python3Packages.zope-testbrowser: 7.0.1 -> 8.0
Date: Tue, 18 Nov 2025 01:10:13 +0000
Message-ID: <462746.patch.3547d1778bcf@nixpkgs.nixlore.dev>
In-Reply-To: <462746@nixpkgs.nixlore.dev>
References: <462746@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/462746/commits/3547d1778bcffe95059d90adb282c8a766eb09ff
X-GitHub-Login: mweinelt
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Diff: https://github.com/zopefoundation/zope.testbrowser/compare/7.0.1...8.0

Changelog: https://github.com/zopefoundation/zope.testbrowser/blob/refs/tags/8.0/CHANGES.rst
---
 .../python-modules/zope-testbrowser/default.nix          | 9 +++++++--
 1 file changed, 7 insertions(+), 2 deletions(-)

diff --git a/pkgs/development/python-modules/zope-testbrowser/default.nix b/pkgs/development/python-modules/zope-testbrowser/default.nix
index 7e5c17e2e2c5..c1598c60ecab 100644
--- a/pkgs/development/python-modules/zope-testbrowser/default.nix
+++ b/pkgs/development/python-modules/zope-testbrowser/default.nix
@@ -11,6 +11,7 @@
   beautifulsoup4,
   soupsieve,
   wsgiproxy2,
+  legacy-cgi,
   mock,
   zope-testing,
   zope-testrunner,
@@ -19,17 +20,20 @@
 
 buildPythonPackage rec {
   pname = "zope-testbrowser";
-  version = "7.0.1";
+  version = "8.0";
   pyproject = true;
 
   src = fetchFromGitHub {
     owner = "zopefoundation";
     repo = "zope.testbrowser";
     tag = version;
-    hash = "sha256-GxSH3JBuQ3B4CeHzr58FEYv0gsTlUhlO/0CCHcTdOfg=";
+    hash = "sha256-CcNlK7EKYng0GKYTZ2U2slkyQ9wTqwzOXGHt9S5p3L0=";
   };
 
   postPatch = ''
+    substituteInPlace pyproject.toml \
+      --replace-fail "setuptools ==" "setuptools >="
+
     # remove test that requires network access
     substituteInPlace src/zope/testbrowser/tests/test_doctests.py \
       --replace-fail "suite.addTests(wire)" ""
@@ -47,6 +51,7 @@ buildPythonPackage rec {
     beautifulsoup4
     soupsieve
     wsgiproxy2
+    legacy-cgi
   ];
 
   nativeCheckInputs = [
