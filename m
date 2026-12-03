From: "Fabian Affolter" <mail@fabian-affolter.ch>
To: nixpkgs@nixlore.dev
Subject: [PATCH 3/6] python3Packages.pyvex: 10.0.7 -> 10.0.8
Date: Thu, 03 Dec 2026 17:47:19 +0000
Message-ID: <597140.patch.47c3e4f9ed08@nixpkgs.nixlore.dev>
In-Reply-To: <597140@nixpkgs.nixlore.dev>
References: <597140@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/597140/commits/47c3e4f9ed08c87a77f71b6e1827e0269a06938a
X-GitHub-Login: fabaff
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/development/python-modules/pyvex/default.nix | 9 ++++-----
 1 file changed, 4 insertions(+), 5 deletions(-)

diff --git a/pkgs/development/python-modules/pyvex/default.nix b/pkgs/development/python-modules/pyvex/default.nix
index bcb92bdf1c57..d40fca51154e 100644
--- a/pkgs/development/python-modules/pyvex/default.nix
+++ b/pkgs/development/python-modules/pyvex/default.nix
@@ -2,14 +2,14 @@
   lib,
   stdenv,
   bitstring,
-  buildPythonPackage,
   buildPackages,
+  buildPythonPackage,
   cffi,
   cmake,
   fetchFromGitHub,
   ninja,
+  pyprojectVersionPatchHook,
   pytestCheckHook,
-  pythonOlder,
   scikit-build-core,
 }:
 
@@ -17,11 +17,9 @@ buildPythonPackage (finalAttrs: {
   pname = "pyvex";
   # Keep angr-management, angr, archinfo, cle, and pyvex in sync.
   # nixpkgs-update: no auto update
-  version = "10.0.7";
+  version = "10.0.8";
   pyproject = true;
 
-  disabled = pythonOlder "3.12";
-
   src = fetchFromGitHub {
     owner = "angr";
     repo = "pyvex";
@@ -45,6 +43,7 @@ buildPythonPackage (finalAttrs: {
   nativeBuildInputs = [
     cmake
     ninja
+    pyprojectVersionPatchHook
   ];
 
   dontUseCmakeConfigure = true;
