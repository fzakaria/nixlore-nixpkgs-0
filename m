From: "Anthony Roussel" <anthony@roussel.dev>
To: nixpkgs@nixlore.dev
Subject: [PATCH 11/44] python3Packages.oslo-config: build from source
Date: Thu, 29 Oct 2026 07:39:06 +0000
Message-ID: <580416.patch.d1f95c0cf508@nixpkgs.nixlore.dev>
In-Reply-To: <580416@nixpkgs.nixlore.dev>
References: <580416@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/580416/commits/d1f95c0cf508d60ff7ee39b263fd80bb0314cc71
X-GitHub-Login: anthonyroussel
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 .../python-modules/oslo-config/default.nix    | 22 ++++++++++++++-----
 1 file changed, 16 insertions(+), 6 deletions(-)

diff --git a/pkgs/development/python-modules/oslo-config/default.nix b/pkgs/development/python-modules/oslo-config/default.nix
index 117e0e037ce6..3f5c10366caf 100644
--- a/pkgs/development/python-modules/oslo-config/default.nix
+++ b/pkgs/development/python-modules/oslo-config/default.nix
@@ -1,7 +1,7 @@
 {
   lib,
   buildPythonPackage,
-  fetchPypi,
+  fetchFromGitHub,
   netaddr,
   oslo-i18n,
   pbr,
@@ -18,13 +18,20 @@ buildPythonPackage (finalAttrs: {
   version = "10.7.0";
   pyproject = true;
 
-  src = fetchPypi {
-    pname = "oslo_config";
-    inherit (finalAttrs) version;
-    hash = "sha256-Tw/Uyn7P5RH7wOAS08Y/zlcAnzYBmenpzCMp7VXskR4=";
+  src = fetchFromGitHub {
+    owner = "openstack";
+    repo = "oslo.config";
+    tag = finalAttrs.version;
+    hash = "sha256-5LSJGmEaKG6FV8NHUd6UpfijtzBp4CuvPHbFa73WXpQ=";
   };
 
+  # Manually set version since pbr wants to get it from git (not in a tarball)
+  env.PBR_VERSION = finalAttrs.version;
+
   postPatch = ''
+    # pbr needs git to ship subpackages and package data
+    echo "recursive-include oslo_config *" > MANIFEST.in
+
     # only a small portion of the listed packages are actually needed for running the tests
     # so instead of removing them one by one remove everything
     rm test-requirements.txt
@@ -49,7 +56,10 @@ buildPythonPackage (finalAttrs: {
     tests = callPackage ./tests.nix { };
   };
 
-  pythonImportsCheck = [ "oslo_config" ];
+  pythonImportsCheck = [
+    "oslo_config"
+    "oslo_config.sources"
+  ];
 
   meta = {
     description = "Oslo Configuration API";
