From: "Martin Weinelt" <hexa@darmstadt.ccc.de>
To: nixpkgs@nixlore.dev
Subject: [PATCH 23/53] python3Packages.systembridgeconnector: 4.1.6 -> 4.1.11
Date: Thu, 04 Sep 2025 14:03:56 +0000
Message-ID: <440176.patch.e0fcca9e4427@nixpkgs.nixlore.dev>
In-Reply-To: <440176@nixpkgs.nixlore.dev>
References: <440176@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/440176/commits/e0fcca9e44277a9ca532ac48099f19224f6bfb73
X-GitHub-Login: mweinelt
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

https://github.com/timmo001/system-bridge-connector/releases/tag/4.1.11
---
 .../systembridgeconnector/default.nix           | 17 +++++++----------
 1 file changed, 7 insertions(+), 10 deletions(-)

diff --git a/pkgs/development/python-modules/systembridgeconnector/default.nix b/pkgs/development/python-modules/systembridgeconnector/default.nix
index dcc0765dada0..9588af7f7a72 100644
--- a/pkgs/development/python-modules/systembridgeconnector/default.nix
+++ b/pkgs/development/python-modules/systembridgeconnector/default.nix
@@ -16,7 +16,7 @@
 
 buildPythonPackage rec {
   pname = "systembridgeconnector";
-  version = "4.1.6";
+  version = "4.1.11";
   pyproject = true;
 
   disabled = pythonOlder "3.11";
@@ -25,17 +25,9 @@ buildPythonPackage rec {
     owner = "timmo001";
     repo = "system-bridge-connector";
     tag = version;
-    hash = "sha256-E04ETXfrh+1OY8WsNNJEeYlnqQcHWR3CX/E7SOd7/24=";
+    hash = "sha256-C7J2G5Go5y1iXjEPS6uIB38C8SAkEWfn9K1cnUhi+8k=";
   };
 
-  postPatch = ''
-    substituteInPlace requirements_setup.txt \
-      --replace-fail ">=" " #"
-
-    substituteInPlace systembridgeconnector/_version.py \
-      --replace-fail ", dev=0" ""
-  '';
-
   build-system = [
     incremental
     setuptools
@@ -63,6 +55,11 @@ buildPythonPackage rec {
     "test_wait_for_response_timeout"
   ];
 
+  disabledTestPaths = [
+    # https://github.com/timmo001/system-bridge-connector/commit/18da51bd67e6d2a83d08f0c19c904326863264ca
+    "tests/test__version.py"
+  ];
+
   pytestFlags = [ "--snapshot-warn-unused" ];
 
   meta = {
