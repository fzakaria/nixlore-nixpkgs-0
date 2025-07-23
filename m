From: "Anthony ROUSSEL" <anthony@roussel.dev>
To: nixpkgs@nixlore.dev
Subject: [PATCH 01/10] python3Packages.os-client-config: 2.1.0 -> 2.3.0
Date: Wed, 23 Jul 2025 20:31:01 +0000
Message-ID: <427857.patch.4b92d1d87285@nixpkgs.nixlore.dev>
In-Reply-To: <427857@nixpkgs.nixlore.dev>
References: <427857@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/427857/commits/4b92d1d8728501babc694eb2450334bcaacfb61e
X-GitHub-Login: anthonyroussel
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Diff: https://github.com/openstack/os-client-config/compare/2.1.0...2.3.0
---
 .../os-client-config/default.nix              | 23 ++++++++-----------
 1 file changed, 9 insertions(+), 14 deletions(-)

diff --git a/pkgs/development/python-modules/os-client-config/default.nix b/pkgs/development/python-modules/os-client-config/default.nix
index ea7e88aca8b8..f16b5743d3b0 100644
--- a/pkgs/development/python-modules/os-client-config/default.nix
+++ b/pkgs/development/python-modules/os-client-config/default.nix
@@ -1,13 +1,12 @@
 {
   lib,
   buildPythonPackage,
-  fetchpatch,
   fetchPypi,
   fixtures,
-  hacking,
   jsonschema,
   openstacksdk,
   oslotest,
+  pbr,
   python-glanceclient,
   setuptools,
   stestr,
@@ -18,31 +17,27 @@
 
 buildPythonPackage rec {
   pname = "os-client-config";
-  version = "2.1.0";
+  version = "2.3.0";
   pyproject = true;
 
   src = fetchPypi {
-    inherit pname version;
-    hash = "sha256-q8OKNR+MAG009+5fP2SN5ePs9kVcxdds/YidKRzfP04=";
+    pname = "os_client_config";
+    inherit version;
+    hash = "sha256-4WomDy/VAK8U8Ve5t7fWkpLOg7D4pGHsaM5qikKWfL0=";
   };
 
-  patches = [
-    # Fix compatibility with openstacksdk 4.5.0
-    (fetchpatch {
-      url = "https://github.com/openstack/os-client-config/commit/46bc2deb4c6762dc1dd674686283eb3fa4c1d5e6.patch";
-      hash = "sha256-wZdwCbgrRg0mxs542zjWAlXn0PzCotlbZaEyinYKwb4=";
-    })
+  build-system = [
+    pbr
+    setuptools
   ];
 
-  build-system = [ setuptools ];
-
   dependencies = [
     openstacksdk
+    pbr
     python-glanceclient
   ];
 
   nativeCheckInputs = [
-    hacking
     fixtures
     jsonschema
     subunit
