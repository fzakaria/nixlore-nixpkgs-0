From: "Michael Daniels" <mdaniels5757@gmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] python3Packages.pipdeptree: 4.2.14 -> 4.2.16
Date: Sun, 06 Dec 2026 19:07:24 +0000
Message-ID: <598418.patch.b56fdf747b6d@nixpkgs.nixlore.dev>
In-Reply-To: <598418@nixpkgs.nixlore.dev>
References: <598418@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/598418/commits/b56fdf747b6da3f0825ec1539bf8d716e9376494
X-GitHub-Login: nixpkgs-ci
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Changelog: https://github.com/tox-dev/pipdeptree/blob/refs/tags/4.2.16/docs/changelog.rst
(cherry picked from commit 8c98c8efaaa6db74789be7fafe91bbaf2f9d77a5)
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
