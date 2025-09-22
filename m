From: "Marvin Ludwig" <kontakt@marvinludwig.de>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] python3Packages.ldapdomaindump: add pycryptodome runtime dep (fix NTLM on py3.13)
Date: Mon, 22 Sep 2025 16:53:47 +0000
Message-ID: <445275.patch.d5cf02a3b2ca@nixpkgs.nixlore.dev>
In-Reply-To: <445275@nixpkgs.nixlore.dev>
References: <445275@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/445275/commits/d5cf02a3b2ca7e59349ef134436ddb647e031945
X-GitHub-Login: Marv963
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/development/python-modules/ldapdomaindump/default.nix | 2 ++
 1 file changed, 2 insertions(+)

diff --git a/pkgs/development/python-modules/ldapdomaindump/default.nix b/pkgs/development/python-modules/ldapdomaindump/default.nix
index b81b2dddafa8..a7879120804a 100644
--- a/pkgs/development/python-modules/ldapdomaindump/default.nix
+++ b/pkgs/development/python-modules/ldapdomaindump/default.nix
@@ -4,6 +4,7 @@
   fetchFromGitHub,
   dnspython,
   ldap3,
+  pycryptodome,
   setuptools,
 }:
 
@@ -24,6 +25,7 @@ buildPythonPackage rec {
   dependencies = [
     dnspython
     ldap3
+    pycryptodome
   ];
 
   # Tests require LDAP server
