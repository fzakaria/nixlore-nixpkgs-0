From: =?utf-8?q?Robert_Sch=C3=BCtz?= <nix@dotlambda.de>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] python3Packages.panasonic-viera: 0.4.2 -> 0.4.4
Date: Tue, 25 Nov 2025 16:19:08 +0000
Message-ID: <464977.patch.5ade39a6229a@nixpkgs.nixlore.dev>
In-Reply-To: <464977@nixpkgs.nixlore.dev>
References: <464977@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/464977/commits/5ade39a6229a6a4f5081dfc76c7a5282e612e34c
X-GitHub-Login: dotlambda
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Diff: https://github.com/florianholzapfel/panasonic-viera/compare/0.4.2...0.4.4

Changelog: https://github.com/florianholzapfel/panasonic-viera/releases/tag/0.4.4
---
 .../python-modules/panasonic-viera/default.nix   | 16 ++++++++--------
 1 file changed, 8 insertions(+), 8 deletions(-)

diff --git a/pkgs/development/python-modules/panasonic-viera/default.nix b/pkgs/development/python-modules/panasonic-viera/default.nix
index e89427103b12..e74aa63b06eb 100644
--- a/pkgs/development/python-modules/panasonic-viera/default.nix
+++ b/pkgs/development/python-modules/panasonic-viera/default.nix
@@ -1,7 +1,7 @@
 {
   lib,
   buildPythonPackage,
-  fetchPypi,
+  fetchFromGitHub,
   poetry-core,
   aiohttp,
   pycryptodome,
@@ -10,19 +10,18 @@
 
 buildPythonPackage rec {
   pname = "panasonic-viera";
-  version = "0.4.2";
+  version = "0.4.4";
   pyproject = true;
 
-  src = fetchPypi {
-    pname = "panasonic_viera";
-    inherit version;
-    hash = "sha256-gcFAFwEdCqiC1yHIA2B/gzmwvRwMC9fDxkgCbzIOpjM=";
+  src = fetchFromGitHub {
+    owner = "florianholzapfel";
+    repo = "panasonic-viera";
+    tag = version;
+    hash = "sha256-f/FLM6xoJwRZwq8Q6uf9W+fJN96wE6HvJozaNVmORtg=";
   };
 
   build-system = [ poetry-core ];
 
-  pythonRelaxDeps = [ "xmltodict" ];
-
   dependencies = [
     aiohttp
     pycryptodome
@@ -35,6 +34,7 @@ buildPythonPackage rec {
   pythonImportsCheck = [ "panasonic_viera" ];
 
   meta = {
+    changelog = "https://github.com/florianholzapfel/panasonic-viera/releases/tag/${src.tag}";
     description = "Library to control Panasonic Viera TVs";
     homepage = "https://github.com/florianholzapfel/panasonic-viera";
     license = lib.licenses.mit;
