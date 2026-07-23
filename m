From: "Sigmanificient" <edhyjox@gmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 070/100] python3Packages.dicttoxml2: enable tests
Date: Thu, 23 Jul 2026 18:10:44 +0000
Message-ID: <544946.patch.f6da83538e6d@nixpkgs.nixlore.dev>
In-Reply-To: <544946@nixpkgs.nixlore.dev>
References: <544946@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/544946/commits/f6da83538e6d8c4e4c86ec13c40888efb48f8222
X-GitHub-Login: panchoh
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/development/python-modules/dicttoxml2/default.nix | 6 +++---
 1 file changed, 3 insertions(+), 3 deletions(-)

diff --git a/pkgs/development/python-modules/dicttoxml2/default.nix b/pkgs/development/python-modules/dicttoxml2/default.nix
index a510f2aafce2..594d9d00d1df 100644
--- a/pkgs/development/python-modules/dicttoxml2/default.nix
+++ b/pkgs/development/python-modules/dicttoxml2/default.nix
@@ -3,6 +3,7 @@
   buildPythonPackage,
   fetchPypi,
   setuptools,
+  pytestCheckHook,
 }:
 
 buildPythonPackage (finalAttrs: {
@@ -17,11 +18,10 @@ buildPythonPackage (finalAttrs: {
 
   build-system = [ setuptools ];
 
-  # Module has no tests
-  doCheck = false;
-
   pythonImportsCheck = [ "dicttoxml2" ];
 
+  nativeCheckInputs = [ pytestCheckHook ];
+
   meta = {
     description = "Converts a Python dictionary or other native data type into a valid XML string";
     homepage = "https://pypi.org/project/dicttoxml2/";
