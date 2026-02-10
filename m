From: "Rohit Singh" <Rohit1.Singh@deshaw.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] pythonPackages.ldap3: add optional support for GSSAPI
Date: Tue, 10 Feb 2026 12:46:43 +0000
Message-ID: <489070.patch.a0cf82c61761@nixpkgs.nixlore.dev>
In-Reply-To: <489070@nixpkgs.nixlore.dev>
References: <489070@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/489070/commits/a0cf82c61761fe1fb1be7f693e2437d82e907926
X-GitHub-Login: sinrohit-desco
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/development/python-modules/ldap3/default.nix | 4 +++-
 1 file changed, 3 insertions(+), 1 deletion(-)

diff --git a/pkgs/development/python-modules/ldap3/default.nix b/pkgs/development/python-modules/ldap3/default.nix
index eb3530cb9572..3c4d2d5a3356 100644
--- a/pkgs/development/python-modules/ldap3/default.nix
+++ b/pkgs/development/python-modules/ldap3/default.nix
@@ -7,6 +7,8 @@
   setuptools,
   pyasn1,
   unittestCheckHook,
+  gssapi,
+  withGssapi ? false,
 }:
 
 buildPythonPackage rec {
@@ -41,7 +43,7 @@ buildPythonPackage rec {
 
   build-system = [ setuptools ];
 
-  dependencies = [ pyasn1 ];
+  dependencies = [ pyasn1 ] ++ lib.optional withGssapi gssapi;
 
   nativeCheckInputs = [ unittestCheckHook ];
 
