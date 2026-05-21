From: "Sigmanificient" <edhyjox@gmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/3] dkimpy: migrate to pyproject
Date: Thu, 21 May 2026 21:57:57 +0000
Message-ID: <522806.patch.3c1cdb241984@nixpkgs.nixlore.dev>
In-Reply-To: <522806@nixpkgs.nixlore.dev>
References: <522806@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/522806/commits/3c1cdb241984ecddaafc94a689833dd3ef94f8d9
X-GitHub-Login: Sigmanificient
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/development/python-modules/dkimpy/default.nix | 8 ++++++--
 1 file changed, 6 insertions(+), 2 deletions(-)

diff --git a/pkgs/development/python-modules/dkimpy/default.nix b/pkgs/development/python-modules/dkimpy/default.nix
index e3a97d08e5c5..754e5b2f73f9 100644
--- a/pkgs/development/python-modules/dkimpy/default.nix
+++ b/pkgs/development/python-modules/dkimpy/default.nix
@@ -3,6 +3,7 @@
   fetchPypi,
   openssl,
   buildPythonPackage,
+  setuptools,
   pytest,
   dnspython,
   pynacl,
@@ -13,7 +14,7 @@
 buildPythonPackage rec {
   pname = "dkimpy";
   version = "1.1.8";
-  format = "setuptools";
+  pyproject = true;
 
   src = fetchPypi {
     inherit pname version;
@@ -21,7 +22,10 @@ buildPythonPackage rec {
   };
 
   nativeCheckInputs = [ pytest ];
-  propagatedBuildInputs = [
+
+  build-system = [ setuptools ];
+
+  dependencies = [
     openssl
     dnspython
     pynacl
