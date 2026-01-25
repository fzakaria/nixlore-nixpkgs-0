From: "Anthony Roussel" <anthony@roussel.dev>
To: nixpkgs@nixlore.dev
Subject: [PATCH 5/9] python3Packages.pyeclib: 1.6.4 -> 1.7.0
Date: Sun, 25 Jan 2026 14:27:44 +0000
Message-ID: <483651.patch.1436a81f4fe6@nixpkgs.nixlore.dev>
In-Reply-To: <483651@nixpkgs.nixlore.dev>
References: <483651@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/483651/commits/1436a81f4fe68a4ce933155016cc07266c69aa19
X-GitHub-Login: anthonyroussel
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Diff: https://github.com/openstack/pyeclib/compare/1.6.4...1.7.0
---
 .../python-modules/pyeclib/default.nix        | 28 +++----------------
 1 file changed, 4 insertions(+), 24 deletions(-)

diff --git a/pkgs/development/python-modules/pyeclib/default.nix b/pkgs/development/python-modules/pyeclib/default.nix
index d6ac936cfcb9..d323075207e0 100644
--- a/pkgs/development/python-modules/pyeclib/default.nix
+++ b/pkgs/development/python-modules/pyeclib/default.nix
@@ -1,53 +1,32 @@
 {
   lib,
-  stdenv,
   buildPythonPackage,
-  distutils,
   fetchFromGitHub,
   liberasurecode,
   pytestCheckHook,
   setuptools,
-  six,
 }:
 
 buildPythonPackage rec {
   pname = "pyeclib";
-  version = "1.6.4";
+  version = "1.7.0";
   pyproject = true;
 
   src = fetchFromGitHub {
     owner = "openstack";
     repo = "pyeclib";
     tag = version;
-    hash = "sha256-oRitXlQunfqLSKMaSW3E1BnL0otA4UPj/y6bbiN0kPM=";
+    hash = "sha256-wYzZUtr80KgVTznD0ISy7qhGngm4Xmt8Mauu9lP+2T4=";
   };
 
-  postPatch = ''
-    # python's platform.platform() doesn't return "Darwin" (anymore?)
-    substituteInPlace setup.py \
-      --replace-fail '"Darwin"' '"macOS"'
-  '';
-
   build-system = [
-    distutils
     setuptools
   ];
 
-  preBuild =
-    let
-      ldLibraryPathEnvName =
-        if stdenv.hostPlatform.isDarwin then "DYLD_LIBRARY_PATH" else "LD_LIBRARY_PATH";
-    in
-    ''
-      # required for the custom _find_library function in setup.py
-      export ${ldLibraryPathEnvName}="${lib.makeLibraryPath [ liberasurecode ]}"
-    '';
-
-  dependencies = [ liberasurecode ];
+  buildInputs = [ liberasurecode ];
 
   nativeCheckInputs = [
     pytestCheckHook
-    six
   ];
 
   disabledTests = [
@@ -61,6 +40,7 @@ buildPythonPackage rec {
     description = "This library provides a simple Python interface for implementing erasure codes";
     homepage = "https://github.com/openstack/pyeclib";
     license = lib.licenses.bsd2;
+    mainProgram = "pyeclib-backend";
     teams = [ lib.teams.openstack ];
   };
 }
