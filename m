From: =?utf-8?q?Jan_van_Br=C3=BCgge?= <supermanitu@gmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/5] python3Packages.rsa: 4.9 -> 4.9.1
Date: Thu, 23 Jul 2026 09:58:56 +0000
Message-ID: <544826.patch.d2d52ab864d7@nixpkgs.nixlore.dev>
In-Reply-To: <544826@nixpkgs.nixlore.dev>
References: <544826@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/544826/commits/d2d52ab864d7bc1d51a490d1ae273dd54eeb1e1e
X-GitHub-Login: jvanbruegge
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 .../python-modules/rsa/default.nix            | 26 +++++++------------
 1 file changed, 9 insertions(+), 17 deletions(-)

diff --git a/pkgs/development/python-modules/rsa/default.nix b/pkgs/development/python-modules/rsa/default.nix
index a8392a452856..bfd7154cedcb 100644
--- a/pkgs/development/python-modules/rsa/default.nix
+++ b/pkgs/development/python-modules/rsa/default.nix
@@ -1,7 +1,7 @@
 {
   lib,
   buildPythonPackage,
-  fetchFromGitHub,
+  fetchPypi,
   poetry-core,
   pyasn1,
   pytestCheckHook,
@@ -9,27 +9,19 @@
 
 buildPythonPackage rec {
   pname = "rsa";
-  version = "4.9";
+  version = "4.9.1";
   pyproject = true;
 
-  src = fetchFromGitHub {
-    owner = "sybrenstuvel";
-    repo = "python-rsa";
-    rev = "version-${version}";
-    hash = "sha256-PwaRe+ICy0UoguXSMSh3PFl5R+YAhJwNdNN9isadlJY=";
+  src = fetchPypi {
+    inherit pname version;
+    hash = "sha256-572/21SX2kwH39NVMOGpAmWdtv8kHjnZlTytBuvQrnU=";
   };
 
-  nativeBuildInputs = [ poetry-core ];
+  build-system = [ poetry-core ];
+  dependencies = [ pyasn1 ];
 
-  propagatedBuildInputs = [ pyasn1 ];
-
-  preCheck = ''
-    sed -i '/addopts/d' tox.ini
-  '';
-
-  nativeCheckInputs = [ pytestCheckHook ];
-
-  disabledTestPaths = [ "tests/test_mypy.py" ];
+  # PyPi package does not include tests.
+  doCheck = false;
 
   meta = {
     homepage = "https://stuvel.eu/rsa";
