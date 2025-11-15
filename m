From: =?utf-8?q?Robert_Sch=C3=BCtz?= <nix@dotlambda.de>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] python3Packages.jsonpath: modernize
Date: Sat, 15 Nov 2025 23:03:19 +0000
Message-ID: <462070.patch.4f65914b04bd@nixpkgs.nixlore.dev>
In-Reply-To: <462070@nixpkgs.nixlore.dev>
References: <462070@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/462070/commits/4f65914b04bd7fb27011fde595cc446a7b6f498c
X-GitHub-Login: dotlambda
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 .../python-modules/jsonpath/default.nix          | 16 ++++++++--------
 1 file changed, 8 insertions(+), 8 deletions(-)

diff --git a/pkgs/development/python-modules/jsonpath/default.nix b/pkgs/development/python-modules/jsonpath/default.nix
index 24228a27cd1b..0c48c16822f1 100644
--- a/pkgs/development/python-modules/jsonpath/default.nix
+++ b/pkgs/development/python-modules/jsonpath/default.nix
@@ -3,31 +3,31 @@
   buildPythonPackage,
   fetchPypi,
   pytestCheckHook,
-  pythonOlder,
+  setuptools,
 }:
 
 buildPythonPackage rec {
   pname = "jsonpath";
   version = "0.82.2";
-  format = "setuptools";
-
-  disabled = pythonOlder "3.7";
+  pyproject = true;
 
   src = fetchPypi {
     inherit pname version;
     hash = "sha256-2H7yvLze1o7pa8NMGAm2lFfs7JsMTdRxZYoSvTkQAtE=";
   };
 
+  build-system = [ setuptools ];
+
   nativeCheckInputs = [ pytestCheckHook ];
 
   pythonImportsCheck = [ "jsonpath" ];
 
   enabledTestPaths = [ "test/test*.py" ];
 
-  meta = with lib; {
+  meta = {
     description = "XPath for JSON";
-    homepage = "https://github.com/json-path/JsonPath";
-    license = licenses.mit;
-    maintainers = with maintainers; [ mic92 ];
+    homepage = "https://www.ultimate.com/phil/python/#jsonpath";
+    license = lib.licenses.mit;
+    maintainers = with lib.maintainers; [ mic92 ];
   };
 }
