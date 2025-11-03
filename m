From: "DESPsyched" <priyanshu.tripathi@deshaw.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 2/4] python3Packages.pymongo: add most optional dependencies
Date: Mon, 03 Nov 2025 12:07:14 +0000
Message-ID: <458085.patch.11d021e8c90e@nixpkgs.nixlore.dev>
In-Reply-To: <458085@nixpkgs.nixlore.dev>
References: <458085@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/458085/commits/11d021e8c90e78b8537cd83777eb395d8c7018c4
X-GitHub-Login: DESPsyched
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 .../python-modules/pymongo/default.nix        | 39 +++++++++++++++++--
 1 file changed, 35 insertions(+), 4 deletions(-)

diff --git a/pkgs/development/python-modules/pymongo/default.nix b/pkgs/development/python-modules/pymongo/default.nix
index 50bf8ff31f7a..b520e4e15926 100644
--- a/pkgs/development/python-modules/pymongo/default.nix
+++ b/pkgs/development/python-modules/pymongo/default.nix
@@ -1,12 +1,28 @@
 {
-  lib,
   buildPythonPackage,
   fetchPypi,
+  lib,
+  stdenv,
+
+  # build system
   hatchling,
   hatch-requirements-txt,
   setuptools,
+
+  # dependencies
   dnspython,
 
+  # optional dependencies
+  certifi,
+  cryptography,
+  pykerberos,
+  pymongo-auth-aws,
+  pyopenssl,
+  python-snappy,
+  requests,
+  service-identity,
+  zstandard,
+
   # for passthru.tests
   celery, # check-input only
   flask-pymongo,
@@ -16,13 +32,13 @@
   pymongo-inmemory,
 }:
 
-buildPythonPackage rec {
+buildPythonPackage (finalAttrs: {
   pname = "pymongo";
   version = "4.13.2";
   pyproject = true;
 
   src = fetchPypi {
-    inherit version;
+    inherit (finalAttrs) version;
     pname = "pymongo";
     hash = "sha256-D2TGRpwjYpYubOlyWK4Tkau6FWapU6SSVi0pJLRIFcI=";
   };
@@ -35,6 +51,21 @@ buildPythonPackage rec {
 
   dependencies = [ dnspython ];
 
+  optional-dependencies = {
+    aws = [ pymongo-auth-aws ];
+    encryption = [ pymongo-auth-aws ] ++ lib.optionals stdenv.hostPlatform.isDarwin [ certifi ];
+    gssapi = [ pykerberos ];
+    ocsp = [
+      cryptography
+      pyopenssl
+      requests
+      service-identity
+    ]
+    ++ lib.optionals stdenv.hostPlatform.isDarwin [ certifi ];
+    snappy = [ python-snappy ];
+    zstd = [ zstandard ];
+  };
+
   # Tests call a running mongodb instance
   doCheck = false;
 
@@ -57,4 +88,4 @@ buildPythonPackage rec {
     license = lib.licenses.asl20;
     maintainers = [ ];
   };
-}
+})
