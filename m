From: "Michael Daniels" <mdaniels5757@gmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] python3Packages.pipdeptree: 4.2.14 -> 4.2.16
Date: Thu, 26 Nov 2026 17:01:23 +0000
Message-ID: <593718.patch.8c98c8efaaa6@nixpkgs.nixlore.dev>
In-Reply-To: <593718@nixpkgs.nixlore.dev>
References: <593718@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/593718/commits/8c98c8efaaa6db74789be7fafe91bbaf2f9d77a5
X-GitHub-Login: mdaniels5757
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Changelog: https://github.com/tox-dev/pipdeptree/blob/refs/tags/4.2.16/docs/changelog.rst
---
 .../python-modules/pipdeptree/default.nix     | 19 ++++++++++---------
 1 file changed, 10 insertions(+), 9 deletions(-)

diff --git a/pkgs/development/python-modules/pipdeptree/default.nix b/pkgs/development/python-modules/pipdeptree/default.nix
index 778bdadbaf72..c5c3cd9d2f5a 100644
--- a/pkgs/development/python-modules/pipdeptree/default.nix
+++ b/pkgs/development/python-modules/pipdeptree/default.nix
@@ -15,29 +15,30 @@
   pytest-mock,
   pytestCheckHook,
   python-sbom,
-  rustc,
-  rustPlatform,
+  rustPackages_1_100,
   scikit-build-core,
   setuptools-scm,
-  stdenvNoCC,
   versionCheckHook,
 }:
 
+let
+  rustPackages = rustPackages_1_100;
+in
 buildPythonPackage (finalAttrs: {
   pname = "pipdeptree";
-  version = "4.2.14";
+  version = "4.2.16";
   pyproject = true;
 
   src = fetchFromGitHub {
     owner = "tox-dev";
     repo = "pipdeptree";
     tag = finalAttrs.version;
-    hash = "sha256-kneg+woQFZt1wqTvF/DEqd7OXLZ5vUk2QA0MXUKolEI=";
+    hash = "sha256-MrIhETMECoo1P7v/8KUwgHDq8Apcp3QMWtv6AreK2KE=";
   };
 
-  cargoDeps = rustPlatform.fetchCargoVendor {
+  cargoDeps = rustPackages.rustPlatform.fetchCargoVendor {
     inherit (finalAttrs) pname version src;
-    hash = "sha256-iLeSUqvGf0MsrpQOV52p3uqN9TlW0g71LIxBEqEU8zg=";
+    hash = "sha256-LrhB2L75y/Ejz3TW6++PelMrVWigvV4XAU8ItAE+xQs=";
   };
 
   postPatch = ''
@@ -49,8 +50,8 @@ buildPythonPackage (finalAttrs: {
 
   nativeBuildInputs = [
     cargo
-    rustc
-    rustPlatform.cargoSetupHook
+    rustPackages.rustc
+    rustPackages.rustPlatform.cargoSetupHook
   ];
 
   build-system = [
