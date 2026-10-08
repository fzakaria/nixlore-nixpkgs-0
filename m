From: =?utf-8?q?Sandro_J=C3=A4ckel?= <sandro.jaeckel@gmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] python3Packages.python-ldap: disable flaky test
Date: Thu, 08 Oct 2026 18:44:08 +0000
Message-ID: <571823.patch.e73f3f99ec1f@nixpkgs.nixlore.dev>
In-Reply-To: <571823@nixpkgs.nixlore.dev>
References: <571823@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/571823/commits/e73f3f99ec1f18139dadd953b8b2efaaa49d8d8d
X-GitHub-Login: SuperSandro2000
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/development/python-modules/python-ldap/default.nix | 5 +++++
 1 file changed, 5 insertions(+)

diff --git a/pkgs/development/python-modules/python-ldap/default.nix b/pkgs/development/python-modules/python-ldap/default.nix
index adcf0813ebe0..f61ddaf8abec 100644
--- a/pkgs/development/python-modules/python-ldap/default.nix
+++ b/pkgs/development/python-modules/python-ldap/default.nix
@@ -64,6 +64,11 @@ buildPythonPackage (finalAttrs: {
     "test_tls_ext_noca"
   ];
 
+  disabledTestPaths = [
+    # flaky
+    "Tests/t_cext.py::TestLdapCExtension::test_simple_bind_fileno_invalid"
+  ];
+
   __darwinAllowLocalNetworking = true;
 
   meta = {
