From: "Fabian Affolter" <mail@fabian-affolter.ch>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] python313Packages.sendgrid: 6.12.4 -> 6.12.5
Date: Fri, 19 Sep 2025 10:56:12 +0000
Message-ID: <444304.patch.c3f2d08e875e@nixpkgs.nixlore.dev>
In-Reply-To: <444304@nixpkgs.nixlore.dev>
References: <444304@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/444304/commits/c3f2d08e875e246e7de40ce0dcbe0553af632095
X-GitHub-Login: fabaff
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Changelog: https://github.com/sendgrid/sendgrid-python/blob/6.12.5/CHANGELOG.md
---
 .../development/python-modules/sendgrid/default.nix | 13 +++++++------
 1 file changed, 7 insertions(+), 6 deletions(-)

diff --git a/pkgs/development/python-modules/sendgrid/default.nix b/pkgs/development/python-modules/sendgrid/default.nix
index cda996c0ec91..84a8272e8c39 100644
--- a/pkgs/development/python-modules/sendgrid/default.nix
+++ b/pkgs/development/python-modules/sendgrid/default.nix
@@ -1,12 +1,12 @@
 {
   lib,
   buildPythonPackage,
+  cryptography,
   ecdsa,
   fetchFromGitHub,
   flask,
   pytestCheckHook,
   python-http-client,
-  pythonOlder,
   pyyaml,
   setuptools,
   starkbank-ecdsa,
@@ -15,21 +15,22 @@
 
 buildPythonPackage rec {
   pname = "sendgrid";
-  version = "6.12.4";
+  version = "6.12.5";
   pyproject = true;
 
-  disabled = pythonOlder "3.6";
-
   src = fetchFromGitHub {
     owner = pname;
     repo = "sendgrid-python";
     tag = version;
-    hash = "sha256-TXFoNipUVaSvNquMy9xHHu0h5qxxvWTRw4JUK4acl3E=";
+    hash = "sha256-7r1FHcGmHRQK9mfpV3qcuZlIe7G6CIyarnpWLjduw4E=";
   };
 
+  pythonRelaxDeps = [ "cryptography" ];
+
   build-system = [ setuptools ];
 
   dependencies = [
+    cryptography
     ecdsa
     python-http-client
     starkbank-ecdsa
@@ -54,7 +55,7 @@ buildPythonPackage rec {
     description = "Python client for SendGrid";
     homepage = "https://github.com/sendgrid/sendgrid-python";
     changelog = "https://github.com/sendgrid/sendgrid-python/blob/${src.tag}/CHANGELOG.md";
-    license = with licenses; [ mit ];
+    license = licenses.mit;
     maintainers = with maintainers; [ fab ];
   };
 }
