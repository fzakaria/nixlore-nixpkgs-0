From: "Fabian Affolter" <mail@fabian-affolter.ch>
To: nixpkgs@nixlore.dev
Subject: [PATCH 2/2] python3Packages.spatialmath-python: modernize
Date: Sat, 29 Aug 2026 10:21:28 +0000
Message-ID: <557657.patch.d36843f2f6ac@nixpkgs.nixlore.dev>
In-Reply-To: <557657@nixpkgs.nixlore.dev>
References: <557657@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/557657/commits/d36843f2f6ac234930afe63e6300c2020bbbdec6
X-GitHub-Login: r-ryantm
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

- add changelog to meta
- migrate to finalAttrs
---
 .../python-modules/spatialmath-python/default.nix        | 9 +++++----
 1 file changed, 5 insertions(+), 4 deletions(-)

diff --git a/pkgs/development/python-modules/spatialmath-python/default.nix b/pkgs/development/python-modules/spatialmath-python/default.nix
index da6f29d7cf13..816390713801 100644
--- a/pkgs/development/python-modules/spatialmath-python/default.nix
+++ b/pkgs/development/python-modules/spatialmath-python/default.nix
@@ -13,14 +13,14 @@
   pytestCheckHook,
 }:
 
-buildPythonPackage rec {
+buildPythonPackage (finalAttrs: {
   pname = "spatialmath-python";
   version = "1.1.17";
   pyproject = true;
 
   src = fetchPypi {
     pname = "spatialmath_python";
-    inherit version;
+    inherit (finalAttrs) version;
     hash = "sha256-kRzJLAcKDQxa/VI34N86kiRw/H5LxNA0pl1HyAlujPg=";
   };
 
@@ -54,11 +54,12 @@ buildPythonPackage rec {
 
   meta = {
     description = "Provides spatial maths capability for Python";
-    homepage = "https://pypi.org/project/spatialmath-python/";
+    homepage = "https://github.com/rai-opensource/spatialmath-python";
+    changelog = "https://github.com/rai-opensource/spatialmath-python/releases/tag/${finalAttrs.version}";
     license = lib.licenses.mit;
     maintainers = with lib.maintainers; [
       djacu
       a-camarillo
     ];
   };
-}
+})
