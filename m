From: "Tom Oostveen" <tomoostveen.06@gmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 3/3] python-etcd: drop tests that rely on etcd_3_4
Date: Wed, 01 Jul 2026 22:56:56 +0000
Message-ID: <537615.patch.5ba728b5b15e@nixpkgs.nixlore.dev>
In-Reply-To: <537615@nixpkgs.nixlore.dev>
References: <537615@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/537615/commits/5ba728b5b15eb27492a0da47a1dd004ea08e391a
X-GitHub-Login: dtomvan
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Co-authored-by: Priyanshu Tripathi <priyanshu.tripathi@deshaw.com>
---
 .../development/python-modules/python-etcd/default.nix | 10 ++++++++--
 1 file changed, 8 insertions(+), 2 deletions(-)

diff --git a/pkgs/development/python-modules/python-etcd/default.nix b/pkgs/development/python-modules/python-etcd/default.nix
index 63d7a5c5cff7..03fe65a59be7 100644
--- a/pkgs/development/python-modules/python-etcd/default.nix
+++ b/pkgs/development/python-modules/python-etcd/default.nix
@@ -8,7 +8,6 @@
   urllib3,
   dnspython,
   pytestCheckHook,
-  etcd_3_4,
   mock,
   pyopenssl,
   python,
@@ -42,7 +41,6 @@ buildPythonPackage {
 
   nativeCheckInputs = [
     pytestCheckHook
-    etcd_3_4
     mock
     pyopenssl
   ];
@@ -57,6 +55,14 @@ buildPythonPackage {
     done
   '';
 
+  disabledTestPaths = [
+    # these tests expect that etcd is at version 3.4, which has been dropped in
+    # Nixpkgs due to it being unmaintained.
+    "src/etcd/tests/integration/test_simple.py"
+    "src/etcd/tests/integration/test_ssl.py"
+    "src/etcd/tests/test_auth.py"
+  ];
+
   disabledTests = lib.optionals stdenv.hostPlatform.isDarwin [
     # Seems to be failing because of network restrictions
     # AttributeError: Can't get local object 'TestWatch.test_watch_indexed_generator.<locals>.watch_value'
