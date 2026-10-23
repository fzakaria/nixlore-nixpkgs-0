From: "Darren Rambaud" <225436867+debtquity@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/3] python3Packages.python-ldap: fix build failure `aarch64-darwin`
Date: Fri, 23 Oct 2026 04:36:07 +0000
Message-ID: <577659.patch.6a0bfa5dd90a@nixpkgs.nixlore.dev>
In-Reply-To: <577659@nixpkgs.nixlore.dev>
References: <577659@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/577659/commits/6a0bfa5dd90a91ba4f729aaa6de389b563e6c598
X-GitHub-Login: debtquity
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

* re-introduce `test_tls_ext_noca` as this is no longer problematic
  (confirmed by rebuild and https://github.com/python-ldap/python-ldap/issues/501#issuecomment-5452822854)
* use recommended patch from upstream for failed test on darwin (https://github.com/python-ldap/python-ldap/issues/687#issuecomment-6360014514)

Resolves: #577657
Related: python-ldap/python-ldap#687
---
 .../001-test-simple-bind-fileno-invalid.patch       | 13 +++++++++++++
 .../python-modules/python-ldap/default.nix          | 12 +++++++-----
 2 files changed, 20 insertions(+), 5 deletions(-)
 create mode 100644 pkgs/development/python-modules/python-ldap/001-test-simple-bind-fileno-invalid.patch

diff --git a/pkgs/development/python-modules/python-ldap/001-test-simple-bind-fileno-invalid.patch b/pkgs/development/python-modules/python-ldap/001-test-simple-bind-fileno-invalid.patch
new file mode 100644
index 000000000000..cad87b04e615
--- /dev/null
+++ b/pkgs/development/python-modules/python-ldap/001-test-simple-bind-fileno-invalid.patch
@@ -0,0 +1,13 @@
+diff --git a/Tests/t_cext.py b/Tests/t_cext.py
+index bc095fa..504dc74 100644
+--- a/Tests/t_cext.py
++++ b/Tests/t_cext.py
+@@ -247,7 +247,7 @@ class TestLdapCExtension(SlapdTestCase):
+ 
+     @requires_init_fd()
+     def test_simple_bind_fileno_invalid(self):
+-        fd = os.open(os.devnull, os.O_RDWR)
++        fd = os.open(os.devnull, os.O_RDONLY)
+         l = _ldap.initialize_fd(fd, self.server.ldap_uri)
+         with self.assertRaises(_ldap.SERVER_DOWN):
+             self._bind_conn(l)
diff --git a/pkgs/development/python-modules/python-ldap/default.nix b/pkgs/development/python-modules/python-ldap/default.nix
index adcf0813ebe0..b005fdaa8edb 100644
--- a/pkgs/development/python-modules/python-ldap/default.nix
+++ b/pkgs/development/python-modules/python-ldap/default.nix
@@ -2,6 +2,7 @@
   lib,
   buildPythonPackage,
   fetchFromGitHub,
+  stdenv,
 
   # build-system
   distutils,
@@ -31,6 +32,12 @@ buildPythonPackage (finalAttrs: {
     hash = "sha256-EvLH8Yyx2iEde4OFk9MkzPtPr/n7NnGxAb8xJTo8Tn8=";
   };
 
+  patches = [
+    # 20261023: can remove patch once it's upstreamed
+    #   https://github.com/python-ldap/python-ldap/issues/687#issuecomment-6360014514
+    ./001-test-simple-bind-fileno-invalid.patch
+  ];
+
   build-system = [
     distutils
     setuptools
@@ -59,11 +66,6 @@ buildPythonPackage (finalAttrs: {
     export SCHEMA="${openldap}/etc/schema"
   '';
 
-  disabledTests = [
-    # https://github.com/python-ldap/python-ldap/issues/501
-    "test_tls_ext_noca"
-  ];
-
   __darwinAllowLocalNetworking = true;
 
   meta = {
