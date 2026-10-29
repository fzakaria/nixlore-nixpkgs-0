From: "Sighery" <11218602+Sighery@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] python3Packages.recline: 2025.12 -> 2026.5.1
Date: Thu, 29 Oct 2026 19:53:17 +0000
Message-ID: <580656.patch.79ae2be8a4a1@nixpkgs.nixlore.dev>
In-Reply-To: <580656@nixpkgs.nixlore.dev>
References: <580656@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/580656/commits/79ae2be8a4a168aad35aba45d49bc59e20591d6c
X-GitHub-Login: Sighery
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

For some reason the GitHub tag name is 2026.5.1 while the Python package
version is 2026.5
---
 .../python-modules/recline/default.nix        | 22 +++++++++++--------
 1 file changed, 13 insertions(+), 9 deletions(-)

diff --git a/pkgs/development/python-modules/recline/default.nix b/pkgs/development/python-modules/recline/default.nix
index 4d8e3a29fb0d..4a0ab9a1f98b 100644
--- a/pkgs/development/python-modules/recline/default.nix
+++ b/pkgs/development/python-modules/recline/default.nix
@@ -1,28 +1,32 @@
 {
-  lib,
   argcomplete,
   buildPythonPackage,
+  docstring-parser,
   fetchFromGitHub,
+  lib,
+  poetry-core,
   pudb,
   pytestCheckHook,
-  setuptools,
 }:
 
-buildPythonPackage rec {
+buildPythonPackage (finalAttrs: {
   pname = "recline";
-  version = "2025.12";
+  version = "2026.5";
   pyproject = true;
 
   src = fetchFromGitHub {
     owner = "NetApp";
     repo = "recline";
-    tag = "v${version}";
-    hash = "sha256-xEH6fEq84nD3X6bPj1Yw36mjwHKlFKsVaMh4Iogzl18=";
+    tag = "v${finalAttrs.version}.1";
+    hash = "sha256-DQSLsMGS/YxchR4OfZGX2iPg7cqIJEoAScxYjKxOTFI=";
   };
 
-  build-system = [ setuptools ];
+  build-system = [ poetry-core ];
 
-  dependencies = [ argcomplete ];
+  dependencies = [
+    argcomplete
+    docstring-parser
+  ];
 
   nativeCheckInputs = [
     pudb
@@ -37,4 +41,4 @@ buildPythonPackage rec {
     license = lib.licenses.bsd3;
     maintainers = [ ];
   };
-}
+})
