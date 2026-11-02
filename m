From: "Anthony Roussel" <anthony@roussel.dev>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] python3Packages.pbr: 7.1.2 -> 7.1.3
Date: Mon, 02 Nov 2026 14:42:26 +0000
Message-ID: <582260.patch.4bee51b5332d@nixpkgs.nixlore.dev>
In-Reply-To: <582260@nixpkgs.nixlore.dev>
References: <582260@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/582260/commits/4bee51b5332da99165a8968ee59756636f637221
X-GitHub-Login: anthonyroussel
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

* Build from upstream Git source
* Migrate to finalAttrs

Diff: https://github.com/openstack/pbr/compare/7.1.2...7.1.3
---
 .../development/python-modules/pbr/default.nix | 18 +++++++++++-------
 1 file changed, 11 insertions(+), 7 deletions(-)

diff --git a/pkgs/development/python-modules/pbr/default.nix b/pkgs/development/python-modules/pbr/default.nix
index a31a700e5c5d..7d1eecbced42 100644
--- a/pkgs/development/python-modules/pbr/default.nix
+++ b/pkgs/development/python-modules/pbr/default.nix
@@ -3,20 +3,24 @@
   buildPythonPackage,
   callPackage,
   distutils,
-  fetchPypi,
+  fetchFromGitHub,
   setuptools,
 }:
 
-buildPythonPackage rec {
+buildPythonPackage (finalAttrs: {
   pname = "pbr";
-  version = "7.1.2";
+  version = "7.1.3";
   pyproject = true;
 
-  src = fetchPypi {
-    inherit pname version;
-    hash = "sha256-Rjm4fMkdDVhHG3vaHyi30ISbpD15NcTEgvPHT+9xmAQ=";
+  src = fetchFromGitHub {
+    owner = "openstack";
+    repo = "pbr";
+    tag = finalAttrs.version;
+    hash = "sha256-6u6xxeWFo19lXxO9L1OeBNIR+2qi3OR8+jwluf9pt5Q=";
   };
 
+  env.PBR_VERSION = finalAttrs.version;
+
   build-system = [ setuptools ];
 
   dependencies = [
@@ -40,4 +44,4 @@ buildPythonPackage rec {
     license = lib.licenses.asl20;
     teams = [ lib.teams.openstack ];
   };
-}
+})
