From: "Martin Weinelt" <hexa@darmstadt.ccc.de>
To: nixpkgs@nixlore.dev
Subject: [PATCH 089/100] python3Packages.fissix: 24.4.24 -> 26.10.29
Date: Sat, 21 Nov 2026 22:09:20 +0000
Message-ID: <591501.patch.aaafdba7975e@nixpkgs.nixlore.dev>
In-Reply-To: <591501@nixpkgs.nixlore.dev>
References: <591501@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/591501/commits/aaafdba7975eca32123933922eed927bd1727909
X-GitHub-Login: mweinelt
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

https://github.com/amyreese/fissix/compare/v24.4.24...v26.10.29
---
 .../python-modules/fissix/default.nix         | 22 ++++++++-----------
 1 file changed, 9 insertions(+), 13 deletions(-)

diff --git a/pkgs/development/python-modules/fissix/default.nix b/pkgs/development/python-modules/fissix/default.nix
index d600d8410795..bfa79404840e 100644
--- a/pkgs/development/python-modules/fissix/default.nix
+++ b/pkgs/development/python-modules/fissix/default.nix
@@ -2,30 +2,26 @@
   lib,
   buildPythonPackage,
   fetchFromGitHub,
-  flit-core,
-  appdirs,
+  flit-core_3,
+  platformdirs,
   pytestCheckHook,
 }:
 
-let
-  version = "24.4.24";
-in
-
-buildPythonPackage {
+buildPythonPackage (finalAttrs: {
   pname = "fissix";
-  inherit version;
+  version = "26.10.29";
   pyproject = true;
 
   src = fetchFromGitHub {
     owner = "amyreese";
     repo = "fissix";
-    rev = "v${version}";
-    hash = "sha256-geGctke+1PWFqJyiH1pQ0zWj9wVIjV/SQ5njOOk9gOw=";
+    tag = "v${finalAttrs.version}";
+    hash = "sha256-q1Du3o6VStqrsQkPKaVgcFhrk7PW4C3ctm6VRccoxzA=";
   };
 
-  build-system = [ flit-core ];
+  build-system = [ flit-core_3 ];
 
-  dependencies = [ appdirs ];
+  dependencies = [ platformdirs ];
 
   nativeCheckInputs = [ pytestCheckHook ];
 
@@ -42,4 +38,4 @@ buildPythonPackage {
     license = lib.licenses.psfl;
     maintainers = [ lib.maintainers.emily ];
   };
-}
+})
