From: "Anthony Roussel" <anthony@roussel.dev>
To: nixpkgs@nixlore.dev
Subject: [PATCH 40/44] python3Packages.sphinxcontrib-apidoc: build from source, use finalAttrs
Date: Thu, 29 Oct 2026 07:39:35 +0000
Message-ID: <580416.patch.988d12d43dc7@nixpkgs.nixlore.dev>
In-Reply-To: <580416@nixpkgs.nixlore.dev>
References: <580416@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/580416/commits/988d12d43dc753cc91138a4e0399caa1fc68c4a0
X-GitHub-Login: anthonyroussel
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 .../sphinxcontrib-apidoc/default.nix           | 18 +++++++++++-------
 1 file changed, 11 insertions(+), 7 deletions(-)

diff --git a/pkgs/development/python-modules/sphinxcontrib-apidoc/default.nix b/pkgs/development/python-modules/sphinxcontrib-apidoc/default.nix
index 4e4348fd8219..743a1527c01d 100644
--- a/pkgs/development/python-modules/sphinxcontrib-apidoc/default.nix
+++ b/pkgs/development/python-modules/sphinxcontrib-apidoc/default.nix
@@ -1,22 +1,26 @@
 {
   lib,
   buildPythonPackage,
-  fetchPypi,
+  fetchFromGitHub,
   pbr,
   setuptools,
 }:
 
-buildPythonPackage rec {
+buildPythonPackage (finalAttrs: {
   pname = "sphinxcontrib-apidoc";
   version = "0.6.0";
   pyproject = true;
 
-  src = fetchPypi {
-    pname = "sphinxcontrib_apidoc";
-    inherit version;
-    hash = "sha256-MpuYENZpiPSOEnpr0YzI77vRzSC43rRpGjVzivSa2I0=";
+  src = fetchFromGitHub {
+    owner = "sphinx-contrib";
+    repo = "apidoc";
+    tag = finalAttrs.version;
+    hash = "sha256-zJmthFeeLsEkVPiFO/42AEhfCj+e85v8nNRd6v7SlZI=";
   };
 
+  # Manually set version since pbr wants to get it from git (not in a tarball)
+  env.PBR_VERSION = finalAttrs.version;
+
   postPatch = ''
     # break infite recursion, remove pytest 4 requirement
     rm test-requirements.txt requirements.txt
@@ -38,4 +42,4 @@ buildPythonPackage rec {
     license = lib.licenses.bsd2;
     teams = [ lib.teams.openstack ];
   };
-}
+})
