From: "Sigmanificient" <edhyjox@gmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 2/2] python313Packages.pywbem: run tests
Date: Tue, 13 Jan 2026 01:56:34 +0000
Message-ID: <479546.patch.3cbe410268ab@nixpkgs.nixlore.dev>
In-Reply-To: <479546@nixpkgs.nixlore.dev>
References: <479546@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/479546/commits/3cbe410268ab33d943b4ba21fc03a886b9e41bde
X-GitHub-Login: Sigmanificient
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/development/python-modules/pywbem/default.nix | 9 +++++++--
 1 file changed, 7 insertions(+), 2 deletions(-)

diff --git a/pkgs/development/python-modules/pywbem/default.nix b/pkgs/development/python-modules/pywbem/default.nix
index c160eeaf983e..d5ca03329117 100644
--- a/pkgs/development/python-modules/pywbem/default.nix
+++ b/pkgs/development/python-modules/pywbem/default.nix
@@ -14,7 +14,7 @@
   nocaselist,
   pbr,
   ply,
-  pytest,
+  pytestCheckHook,
   pytz,
   pyyaml,
   requests,
@@ -62,7 +62,7 @@ buildPythonPackage rec {
     httpretty
     libxml2
     lxml
-    pytest
+    pytestCheckHook
     pytz
     requests-mock
     testfixtures
@@ -70,6 +70,11 @@ buildPythonPackage rec {
 
   pythonImportsCheck = [ "pywbem" ];
 
+  disabledTestPaths = [
+    "tests/leaktest" # requires 'yagot'
+    "tests/end2endtest" # requires 'pytest_easy_server'
+  ];
+
   meta = {
     description = "Support for the WBEM standard for systems management";
     homepage = "https://pywbem.github.io";
