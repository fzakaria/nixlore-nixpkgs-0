From: "Sigmanificient" <edhyjox@gmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 2/3] dkimpy: use pytestCheckHook
Date: Thu, 21 May 2026 21:57:58 +0000
Message-ID: <522806.patch.f8dbf24ce1bd@nixpkgs.nixlore.dev>
In-Reply-To: <522806@nixpkgs.nixlore.dev>
References: <522806@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/522806/commits/f8dbf24ce1bdbd1e2f6013b1c8d7e3854db4efdb
X-GitHub-Login: Sigmanificient
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/development/python-modules/dkimpy/default.nix | 9 ++-------
 1 file changed, 2 insertions(+), 7 deletions(-)

diff --git a/pkgs/development/python-modules/dkimpy/default.nix b/pkgs/development/python-modules/dkimpy/default.nix
index 754e5b2f73f9..ab41cee512bb 100644
--- a/pkgs/development/python-modules/dkimpy/default.nix
+++ b/pkgs/development/python-modules/dkimpy/default.nix
@@ -4,11 +4,10 @@
   openssl,
   buildPythonPackage,
   setuptools,
-  pytest,
+  pytestCheckHook,
   dnspython,
   pynacl,
   authres,
-  python,
 }:
 
 buildPythonPackage rec {
@@ -21,8 +20,6 @@ buildPythonPackage rec {
     hash = "sha256-tfYPtHu/XY12LxNLzqDDiOumtJg0KmgqIfFoZUUJS3c=";
   };
 
-  nativeCheckInputs = [ pytest ];
-
   build-system = [ setuptools ];
 
   dependencies = [
@@ -37,9 +34,7 @@ buildPythonPackage rec {
       /usr/bin/openssl ${openssl}/bin/openssl
   '';
 
-  checkPhase = ''
-    ${python.interpreter} ./test.py
-  '';
+  nativeCheckInputs = [ pytestCheckHook ];
 
   meta = {
     description = "DKIM + ARC email signing/verification tools + Python module";
