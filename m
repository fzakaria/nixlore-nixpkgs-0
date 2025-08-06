From: "Simon Hauser" <simon.hauser@helsinki-systems.de>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] python313Packages.paramiko: 3.5.1 -> 4.0.0
Date: Wed, 06 Aug 2025 10:41:27 +0000
Message-ID: <431412.patch.41e8248cc9f3@nixpkgs.nixlore.dev>
In-Reply-To: <431412@nixpkgs.nixlore.dev>
References: <431412@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/431412/commits/41e8248cc9f3f2647a4aabb87ff2be65e8678037
X-GitHub-Login: Conni2461
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Changelog: https://www.paramiko.org/changelog.html#4.0.0
---
 .../python-modules/paramiko/default.nix         | 17 ++++-------------
 1 file changed, 4 insertions(+), 13 deletions(-)

diff --git a/pkgs/development/python-modules/paramiko/default.nix b/pkgs/development/python-modules/paramiko/default.nix
index c779ec730b49..1d8267612591 100644
--- a/pkgs/development/python-modules/paramiko/default.nix
+++ b/pkgs/development/python-modules/paramiko/default.nix
@@ -3,7 +3,6 @@
   bcrypt,
   buildPythonPackage,
   cryptography,
-  fetchpatch,
   fetchPypi,
   gssapi,
   icecream,
@@ -18,28 +17,20 @@
 
 buildPythonPackage rec {
   pname = "paramiko";
-  version = "3.5.1";
+  version = "4.0.0";
   pyproject = true;
 
   src = fetchPypi {
     inherit pname version;
-    hash = "sha256-ssZlvEWyshW9fX8DmQGxSwZ9oA86EeZkCZX9WPJmSCI=";
+    hash = "sha256-aiXwezgMycmojSuSCtNxZ6xGZ/jZiGzOvY+Q9lS11p8=";
   };
 
-  patches = [
-    # Fix usage of dsa keys
-    # https://github.com/paramiko/paramiko/pull/1606/
-    (fetchpatch {
-      url = "https://github.com/paramiko/paramiko/commit/18e38b99f515056071fb27b9c1a4f472005c324a.patch";
-      hash = "sha256-bPDghPeLo3NiOg+JwD5CJRRLv2VEqmSx1rOF2Tf8ZDA=";
-    })
-  ];
-
   build-system = [ setuptools ];
 
   dependencies = [
     bcrypt
     cryptography
+    invoke
     pynacl
   ];
 
@@ -49,7 +40,7 @@ buildPythonPackage rec {
       gssapi
     ];
     ed25519 = [ ];
-    invoke = [ invoke ];
+    invoke = [ ];
   };
 
   nativeCheckInputs = [
