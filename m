From: "tioan" <mail@tioan.org>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] python3Packages.mdtraj: 1.11.1 -> 1.11.2
Date: Sun, 22 Nov 2026 18:25:20 +0000
Message-ID: <591807.patch.89ae65004968@nixpkgs.nixlore.dev>
In-Reply-To: <591807@nixpkgs.nixlore.dev>
References: <591807@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/591807/commits/89ae65004968c23952667d5177c49a6d0d5a2938
X-GitHub-Login: tioan
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Assisted-by: Claude Code (Claude Opus 5.5)
---
 pkgs/development/python-modules/mdtraj/default.nix | 12 ++----------
 1 file changed, 2 insertions(+), 10 deletions(-)

diff --git a/pkgs/development/python-modules/mdtraj/default.nix b/pkgs/development/python-modules/mdtraj/default.nix
index 16cbb0e1fb2c..4b4e250daf99 100644
--- a/pkgs/development/python-modules/mdtraj/default.nix
+++ b/pkgs/development/python-modules/mdtraj/default.nix
@@ -22,19 +22,18 @@
   pytest-xdist,
   pytestCheckHook,
   tables,
-  pythonAtLeast,
 }:
 
 buildPythonPackage rec {
   pname = "mdtraj";
-  version = "1.11.1";
+  version = "1.11.2";
   pyproject = true;
 
   src = fetchFromGitHub {
     owner = "mdtraj";
     repo = "mdtraj";
     tag = version;
-    hash = "sha256-xSXfV/lrUy33RSOpz3FsX5HP1Wr84rKCYmEKNVVnQao=";
+    hash = "sha256-mB0A9+jh6JWSmKjTUDFwnxaOtrXi070YS2sUZHQ4Hlw=";
   };
 
   patches = [
@@ -100,13 +99,6 @@ buildPythonPackage rec {
     "test_precentered_2"
   ];
 
-  # these files import distutils
-  # remove once https://github.com/mdtraj/mdtraj/pull/1916 is merged
-  disabledTestPaths = lib.optionals (pythonAtLeast "3.12") [
-    "test_mol2.py"
-    "test_netcdf.py"
-  ];
-
   pythonImportsCheck = [ "mdtraj" ];
 
   meta = {
