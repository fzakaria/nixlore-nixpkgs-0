From: "Fabian Affolter" <mail@fabian-affolter.ch>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] python313Packages.asdf-transform-schemas: modernize
Date: Sun, 18 Jan 2026 08:59:04 +0000
Message-ID: <481261.patch.e8007cd7e176@nixpkgs.nixlore.dev>
In-Reply-To: <481261@nixpkgs.nixlore.dev>
References: <481261@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/481261/commits/e8007cd7e176f07083ca13579799af5077664a57
X-GitHub-Login: fabaff
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 .../asdf-transform-schemas/default.nix               | 12 +++++-------
 1 file changed, 5 insertions(+), 7 deletions(-)

diff --git a/pkgs/development/python-modules/asdf-transform-schemas/default.nix b/pkgs/development/python-modules/asdf-transform-schemas/default.nix
index 683b1760d0d0..f913e7e429b7 100644
--- a/pkgs/development/python-modules/asdf-transform-schemas/default.nix
+++ b/pkgs/development/python-modules/asdf-transform-schemas/default.nix
@@ -3,25 +3,23 @@
   asdf-standard,
   buildPythonPackage,
   fetchPypi,
-  importlib-resources,
-  pythonOlder,
   setuptools-scm,
 }:
 
-buildPythonPackage rec {
+buildPythonPackage (finalAttrs: {
   pname = "asdf-transform-schemas";
   version = "0.6.0";
   pyproject = true;
 
   src = fetchPypi {
     pname = "asdf_transform_schemas";
-    inherit version;
+    inherit (finalAttrs) version;
     hash = "sha256-D1D44Jb//S0UucgplZASZu8lsj0N/8MK1Bu6RoUalzI=";
   };
 
   build-system = [ setuptools-scm ];
 
-  dependencies = [ asdf-standard ] ++ lib.optionals (pythonOlder "3.9") [ importlib-resources ];
+  dependencies = [ asdf-standard ];
 
   # Circular dependency on asdf
   doCheck = false;
@@ -31,8 +29,8 @@ buildPythonPackage rec {
   meta = {
     description = "ASDF schemas for validating transform tags";
     homepage = "https://github.com/asdf-format/asdf-transform-schemas";
-    changelog = "https://github.com/asdf-format/asdf-transform-schemas/releases/tag/${version}";
+    changelog = "https://github.com/asdf-format/asdf-transform-schemas/releases/tag/${finalAttrs.version}";
     license = lib.licenses.bsd3;
     maintainers = with lib.maintainers; [ fab ];
   };
-}
+})
