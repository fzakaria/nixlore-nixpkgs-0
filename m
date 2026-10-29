From: "Anthony Roussel" <anthony@roussel.dev>
To: nixpkgs@nixlore.dev
Subject: [PATCH 16/44] python3Packages.oslo-metrics: use finalAttrs
Date: Thu, 29 Oct 2026 07:39:11 +0000
Message-ID: <580416.patch.4a9d5d7ef594@nixpkgs.nixlore.dev>
In-Reply-To: <580416@nixpkgs.nixlore.dev>
References: <580416@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/580416/commits/4a9d5d7ef5948878f1e72daf5a0c4bc7525c12d0
X-GitHub-Login: anthonyroussel
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 .../python-modules/oslo-metrics/default.nix   | 19 ++++++++++++++-----
 1 file changed, 14 insertions(+), 5 deletions(-)

diff --git a/pkgs/development/python-modules/oslo-metrics/default.nix b/pkgs/development/python-modules/oslo-metrics/default.nix
index 54080539e049..d2503d24cdd5 100644
--- a/pkgs/development/python-modules/oslo-metrics/default.nix
+++ b/pkgs/development/python-modules/oslo-metrics/default.nix
@@ -17,7 +17,7 @@
   stestrCheckHook,
 }:
 
-buildPythonPackage rec {
+buildPythonPackage (finalAttrs: {
   pname = "oslo-metrics";
   version = "0.16.0";
   pyproject = true;
@@ -25,11 +25,17 @@ buildPythonPackage rec {
   src = fetchFromGitHub {
     owner = "openstack";
     repo = "oslo.metrics";
-    tag = version;
+    tag = finalAttrs.version;
     hash = "sha256-LV4NGHs0lBtktjzboOsPOnA56QqjnaKwtGGdy5WlW6Q=";
   };
 
-  env.PBR_VERSION = version;
+  # Manually set version since pbr wants to get it from git (not in a tarball)
+  env.PBR_VERSION = finalAttrs.version;
+
+  postPatch = ''
+    # pbr needs git to ship subpackages and package data
+    echo "recursive-include oslo_metrics *" > MANIFEST.in
+  '';
 
   build-system = [
     pbr
@@ -47,7 +53,10 @@ buildPythonPackage rec {
     stestrCheckHook
   ];
 
-  pythonImportsCheck = [ "oslo_metrics" ];
+  pythonImportsCheck = [
+    "oslo_metrics"
+    "oslo_metrics.metrics"
+  ];
 
   meta = {
     description = "OpenStack library for collecting metrics from Oslo libraries";
@@ -55,4 +64,4 @@ buildPythonPackage rec {
     license = lib.licenses.asl20;
     teams = [ lib.teams.openstack ];
   };
-}
+})
