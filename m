From: "Fabian Affolter" <mail@fabian-affolter.ch>
To: nixpkgs@nixlore.dev
Subject: [PATCH 011/100] python3Packages.os-service-types: fix build
Date: Wed, 07 Oct 2026 18:12:06 +0000
Message-ID: <571450.patch.1ca03641bdea@nixpkgs.nixlore.dev>
In-Reply-To: <571450@nixpkgs.nixlore.dev>
References: <571450@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/571450/commits/1ca03641bdea189e397a9b52fa98e174e91e9159
X-GitHub-Login: attilaolah
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

- modernize
---
 .../os-service-types/default.nix              | 20 +++++++------------
 1 file changed, 7 insertions(+), 13 deletions(-)

diff --git a/pkgs/development/python-modules/os-service-types/default.nix b/pkgs/development/python-modules/os-service-types/default.nix
index b1ea73c17f43..2f1096ab283e 100644
--- a/pkgs/development/python-modules/os-service-types/default.nix
+++ b/pkgs/development/python-modules/os-service-types/default.nix
@@ -4,18 +4,17 @@
   callPackage,
   fetchPypi,
   pbr,
-  setuptools,
-  six,
+  typing-extensions,
 }:
 
-buildPythonPackage rec {
+buildPythonPackage (finalAttrs: {
   pname = "os-service-types";
   version = "1.9.0";
   pyproject = true;
 
   src = fetchPypi {
     pname = "os_service_types";
-    inherit version;
+    inherit (finalAttrs) version;
     hash = "sha256-Hy5ftx0fb0/zHYmSZ08jaEZbwvJc2UAYAVw92/xcYX8=";
   };
 
@@ -25,15 +24,9 @@ buildPythonPackage rec {
     rm test-requirements.txt
   '';
 
-  build-system = [
-    pbr
-    setuptools
-  ];
+  build-system = [ pbr ];
 
-  dependencies = [
-    pbr
-    six
-  ];
+  dependencies = [ typing-extensions ];
 
   # check in passthru.tests.pytest to escape infinite recursion with other oslo components
   doCheck = false;
@@ -47,7 +40,8 @@ buildPythonPackage rec {
   meta = {
     description = "Python library for consuming OpenStack service-types-authority data";
     homepage = "https://github.com/openstack/os-service-types";
+    changelog = "https://github.com/openstack/os-service-types/releases/tag/${finalAttrs.version}";
     license = lib.licenses.asl20;
     teams = [ lib.teams.openstack ];
   };
-}
+})
