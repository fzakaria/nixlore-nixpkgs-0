From: "Anthony ROUSSEL" <anthony@roussel.dev>
To: nixpkgs@nixlore.dev
Subject: [PATCH 02/10] python3Packages.os-service-types: 1.7.0 -> 1.8.0
Date: Wed, 23 Jul 2025 20:31:02 +0000
Message-ID: <427857.patch.5d00c12a6303@nixpkgs.nixlore.dev>
In-Reply-To: <427857@nixpkgs.nixlore.dev>
References: <427857@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/427857/commits/5d00c12a6303361805c5af6bb20e1a823a6ca5c3
X-GitHub-Login: anthonyroussel
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

https://github.com/openstack/os-service-types/compare/1.7.0...1.8.0
---
 .../os-service-types/default.nix              | 19 +++++++++++++------
 1 file changed, 13 insertions(+), 6 deletions(-)

diff --git a/pkgs/development/python-modules/os-service-types/default.nix b/pkgs/development/python-modules/os-service-types/default.nix
index c2698d1b0287..6368bedb27df 100644
--- a/pkgs/development/python-modules/os-service-types/default.nix
+++ b/pkgs/development/python-modules/os-service-types/default.nix
@@ -1,20 +1,22 @@
 {
   lib,
   buildPythonPackage,
+  callPackage,
   fetchPypi,
   pbr,
+  setuptools,
   six,
-  callPackage,
 }:
 
 buildPythonPackage rec {
   pname = "os-service-types";
-  version = "1.7.0";
-  format = "setuptools";
+  version = "1.8.0";
+  pyproject = true;
 
   src = fetchPypi {
-    inherit pname version;
-    sha256 = "31800299a82239363995b91f1ebf9106ac7758542a1e4ef6dc737a5932878c6c";
+    pname = "os_service_types";
+    inherit version;
+    hash = "sha256-iQznTxMsozTCsj8AJRErR8aSbabSjC91vPwKg96jYD4=";
   };
 
   postPatch = ''
@@ -23,7 +25,12 @@ buildPythonPackage rec {
     rm test-requirements.txt
   '';
 
-  propagatedBuildInputs = [
+  build-system = [
+    pbr
+    setuptools
+  ];
+
+  dependencies = [
     pbr
     six
   ];
