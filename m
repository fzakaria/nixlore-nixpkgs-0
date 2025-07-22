From: "Martin Weinelt" <hexa@darmstadt.ccc.de>
To: nixpkgs@nixlore.dev
Subject: [PATCH 10/10] python3Packages.ahocorapy: drop future dependency
Date: Tue, 22 Jul 2025 20:20:36 +0000
Message-ID: <427555.patch.0b44ff1c6e90@nixpkgs.nixlore.dev>
In-Reply-To: <427555@nixpkgs.nixlore.dev>
References: <427555@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/427555/commits/0b44ff1c6e90b382c2213caa0ee9ac29420c8443
X-GitHub-Login: mweinelt
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

This fixes the build on Python 3.13.
---
 pkgs/development/python-modules/ahocorapy/default.nix | 5 +----
 1 file changed, 1 insertion(+), 4 deletions(-)

diff --git a/pkgs/development/python-modules/ahocorapy/default.nix b/pkgs/development/python-modules/ahocorapy/default.nix
index c22228234e46..589e84089e9d 100644
--- a/pkgs/development/python-modules/ahocorapy/default.nix
+++ b/pkgs/development/python-modules/ahocorapy/default.nix
@@ -1,7 +1,6 @@
 {
   buildPythonPackage,
   fetchFromGitHub,
-  future,
   lib,
   pytestCheckHook,
   setuptools,
@@ -21,9 +20,7 @@ buildPythonPackage rec {
 
   build-system = [ setuptools ];
 
-  dependencies = [
-    future
-  ];
+  pythonRemoveDeps = [ "future" ];
 
   pythonImportsCheck = [ "ahocorapy" ];
 
