From: "Anthony Roussel" <anthony@roussel.dev>
To: nixpkgs@nixlore.dev
Subject: [PATCH 33/40] python3Packages.python-glanceclient: use stestrCheckHook
Date: Tue, 04 Aug 2026 21:32:05 +0000
Message-ID: <549305.patch.d76f17ba0415@nixpkgs.nixlore.dev>
In-Reply-To: <549305@nixpkgs.nixlore.dev>
References: <549305@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/549305/commits/d76f17ba0415c198e8f5cdd4c673520d606d8ac1
X-GitHub-Login: anthonyroussel
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 .../python-glanceclient/default.nix           | 27 ++++++++-----------
 1 file changed, 11 insertions(+), 16 deletions(-)

diff --git a/pkgs/development/python-modules/python-glanceclient/default.nix b/pkgs/development/python-modules/python-glanceclient/default.nix
index 274dbf67dc17..527f2233a51c 100644
--- a/pkgs/development/python-modules/python-glanceclient/default.nix
+++ b/pkgs/development/python-modules/python-glanceclient/default.nix
@@ -14,23 +14,14 @@
   oslo-utils,
   wrapt,
   pyopenssl,
-  stestr,
+  stestrCheckHook,
   testscenarios,
   ddt,
   requests-mock,
-  writeText,
 }:
 let
   pname = "python-glanceclient";
   version = "4.13.0";
-
-  disabledTests = [
-    # Skip tests which require networking.
-    "glanceclient.tests.unit.test_http.TestClient.test_http_chunked_response"
-    "glanceclient.tests.unit.test_http.TestClient.test_log_request_id_once"
-    "glanceclient.tests.unit.test_http.TestClient.test_log_request_id_once"
-    ''glanceclient\.tests\.unit\.test_ssl\.TestHTTPSVerifyCert\..*''
-  ];
 in
 buildPythonPackage {
   inherit pname version;
@@ -65,15 +56,19 @@ buildPythonPackage {
     ddt
     openstacksdk
     requests-mock
-    stestr
+    stestrCheckHook
     testscenarios
   ];
 
-  checkPhase = ''
-    runHook preCheck
-    stestr run -e ${writeText "disabled-tests" (lib.concatStringsSep "\n" disabledTests)}
-    runHook postCheck
-  '';
+  # Skip tests which require networking.
+  disabledTests = [
+    "glanceclient.tests.unit.test_http.TestClient.test_http_chunked_response"
+    "glanceclient.tests.unit.test_http.TestClient.test_log_request_id_once"
+  ];
+
+  disabledTestsRegex = [
+    ''glanceclient\.tests\.unit\.test_ssl\.TestHTTPSVerifyCert\..*''
+  ];
 
   pythonImportsCheck = [ "glanceclient" ];
 
