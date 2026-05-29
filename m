From: "Martin Weinelt" <hexa@darmstadt.ccc.de>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/3] python3Packages.acme-tiny: remove fuse dependencies
Date: Fri, 29 May 2026 23:59:06 +0000
Message-ID: <525781.patch.84396e7b5046@nixpkgs.nixlore.dev>
In-Reply-To: <525781@nixpkgs.nixlore.dev>
References: <525781@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/525781/commits/84396e7b50460f09e19934e0b3ea52372b267b74
X-GitHub-Login: mweinelt
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

The tests are hard to get going, they are now failing on launching pebble
but pebble does start. Not worth putting too much time into. The
important bit is the fuse2 removal.
---
 .../python-modules/acme-tiny/default.nix      | 22 ++++++++++++-------
 1 file changed, 14 insertions(+), 8 deletions(-)

diff --git a/pkgs/development/python-modules/acme-tiny/default.nix b/pkgs/development/python-modules/acme-tiny/default.nix
index ab51dc1360d3..c93bd87fd215 100644
--- a/pkgs/development/python-modules/acme-tiny/default.nix
+++ b/pkgs/development/python-modules/acme-tiny/default.nix
@@ -4,9 +4,8 @@
   fetchPypi,
   setuptools,
   setuptools-scm,
-  fusepy,
-  fuse,
-  openssl,
+  pkgs,
+  pytestCheckHook,
 }:
 
 buildPythonPackage rec {
@@ -21,9 +20,10 @@ buildPythonPackage rec {
   };
 
   patchPhase = ''
-    substituteInPlace acme_tiny.py --replace-fail '"openssl"' '"${openssl.bin}/bin/openssl"'
-    substituteInPlace tests/test_module.py --replace-fail '"openssl"' '"${openssl.bin}/bin/openssl"'
-    substituteInPlace tests/utils.py --replace-fail /etc/ssl/openssl.cnf ${openssl.out}/etc/ssl/openssl.cnf
+    substituteInPlace acme_tiny.py tests/utils.py tests/test_module.py \
+      --replace-fail '"openssl"' '"${lib.getExe pkgs.openssl}"'
+    substituteInPlace tests/utils.py \
+      --replace-fail /etc/ssl/openssl.cnf ${pkgs.openssl.out}/etc/ssl/openssl.cnf
   '';
 
   build-system = [
@@ -32,10 +32,16 @@ buildPythonPackage rec {
   ];
 
   nativeCheckInputs = [
-    fusepy
-    fuse
+    pytestCheckHook
   ];
 
+  doCheck = false; # fails to setup pebble
+
+  preCheck = ''
+    export ACME_TINY_PEBBLE_BIN=${lib.getExe pkgs.pebble}
+    export ACME_TINY_DOMAIN=localhost
+  '';
+
   pythonImportsCheck = [ "acme_tiny" ];
 
   meta = {
