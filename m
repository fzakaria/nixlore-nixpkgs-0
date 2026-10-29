From: "Anthony Roussel" <anthony@roussel.dev>
To: nixpkgs@nixlore.dev
Subject: [PATCH 43/44] python3Packages.tempest: build from source, use finalAttrs
Date: Thu, 29 Oct 2026 07:39:38 +0000
Message-ID: <580416.patch.a7454f3bbc68@nixpkgs.nixlore.dev>
In-Reply-To: <580416@nixpkgs.nixlore.dev>
References: <580416@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/580416/commits/a7454f3bbc680afc5eed15b5f442c1f9ae930e19
X-GitHub-Login: anthonyroussel
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 .../python-modules/tempest/default.nix        | 25 +++++++++++++------
 1 file changed, 18 insertions(+), 7 deletions(-)

diff --git a/pkgs/development/python-modules/tempest/default.nix b/pkgs/development/python-modules/tempest/default.nix
index f5be47d2f668..b2ecf782f0c7 100644
--- a/pkgs/development/python-modules/tempest/default.nix
+++ b/pkgs/development/python-modules/tempest/default.nix
@@ -5,7 +5,7 @@
   cliff,
   debtcollector,
   defusedxml,
-  fetchPypi,
+  fetchFromGitHub,
   fixtures,
   hacking,
   jsonschema,
@@ -31,17 +31,25 @@
   urllib3,
 }:
 
-buildPythonPackage rec {
+buildPythonPackage (finalAttrs: {
   pname = "tempest";
   version = "46.3.0";
   pyproject = true;
 
-  src = fetchPypi {
-    inherit pname version;
-    hash = "sha256-z/WtY/wqhxaqhudHHy0nA8jbwoSzBJE/5DNxKVp1cRg=";
+  src = fetchFromGitHub {
+    owner = "openstack";
+    repo = "tempest";
+    tag = finalAttrs.version;
+    hash = "sha256-FwWMIfLjI7ZMb5/B9SXLNNv+XeGr7UTblpCybcRD7dk=";
   };
 
+  # Manually set version since pbr wants to get it from git (not in a tarball)
+  env.PBR_VERSION = finalAttrs.version;
+
   postPatch = ''
+    # pbr needs git to ship subpackages and package data
+    echo "recursive-include tempest *" > MANIFEST.in
+
     substituteInPlace tempest/lib/common/http.py \
       --replace-fail 'getheaders()' 'headers'
   '';
@@ -104,7 +112,10 @@ buildPythonPackage rec {
     "tempest.tests.lib.common.test_rest_client.TestRestClientServiceToken.test_log_request_full_omits_service_token"
   ];
 
-  pythonImportsCheck = [ "tempest" ];
+  pythonImportsCheck = [
+    "tempest"
+    "tempest.lib.services.compute"
+  ];
 
   meta = {
     description = "OpenStack integration test suite that runs against live OpenStack cluster and validates an OpenStack deployment";
@@ -113,4 +124,4 @@ buildPythonPackage rec {
     mainProgram = "tempest";
     teams = [ lib.teams.openstack ];
   };
-}
+})
