From: =?utf-8?q?Robert_Sch=C3=BCtz?= <nix@dotlambda.de>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/2] python3Packages.pkginfo: 1.12.1.2 -> 1.13.3
Date: Sun, 25 Oct 2026 17:28:57 +0000
Message-ID: <578911.patch.a9715a3fdd04@nixpkgs.nixlore.dev>
In-Reply-To: <578911@nixpkgs.nixlore.dev>
References: <578911@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/578911/commits/a9715a3fdd046d11c4f8d4c3094361ae7f38db86
X-GitHub-Login: dotlambda
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Changelog: https://pypi.org/project/pkginfo/#pkginfo-changelog
---
 pkgs/development/python-modules/pkginfo/default.nix | 13 ++-----------
 1 file changed, 2 insertions(+), 11 deletions(-)

diff --git a/pkgs/development/python-modules/pkginfo/default.nix b/pkgs/development/python-modules/pkginfo/default.nix
index 5106a6865554..f10e6a258a55 100644
--- a/pkgs/development/python-modules/pkginfo/default.nix
+++ b/pkgs/development/python-modules/pkginfo/default.nix
@@ -8,27 +8,18 @@
 
 buildPythonPackage rec {
   pname = "pkginfo";
-  version = "1.12.1.2";
+  version = "1.13.3";
   pyproject = true;
 
   src = fetchPypi {
     inherit pname version;
-    hash = "sha256-XNlXgkrDbxQCYJZOujxr5kQqg1m4xI9K35AhDzOgS3s=";
+    hash = "sha256-rXTMgYSyi3ewbMzEk2H9D9xW/YfjB0Jc4cK3WW2+MYU=";
   };
 
   build-system = [ setuptools ];
 
   nativeCheckInputs = [ pytestCheckHook ];
 
-  disabledTests = [
-    # wheel metadata version mismatch 2.1 vs 2.2
-    "test_get_metadata_w_module"
-    "test_get_metadata_w_package_name"
-    "test_installed_ctor_w_dist_info"
-    "test_installed_ctor_w_name"
-    "test_installed_ctor_w_package"
-  ];
-
   pythonImportsCheck = [ "pkginfo" ];
 
   meta = {
