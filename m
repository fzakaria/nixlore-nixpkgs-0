From: "Gaetan Lepage" <gaetan@glepage.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] python3Packages.pyinfra: 3.6.1 -> 3.8.0
Date: Wed, 06 May 2026 15:04:51 +0000
Message-ID: <517340.patch.506f59c0a3f7@nixpkgs.nixlore.dev>
In-Reply-To: <517340@nixpkgs.nixlore.dev>
References: <517340@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/517340/commits/506f59c0a3f776e49d09b4de41473cf28019e6bc
X-GitHub-Login: GaetanLepage
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Diff: https://github.com/Fizzadar/pyinfra/compare/v3.6.1...v3.8.0

Changelog: https://github.com/Fizzadar/pyinfra/blob/v3.8.0/CHANGELOG.md
---
 .../python-modules/pyinfra/default.nix        | 50 +++++++++----------
 1 file changed, 23 insertions(+), 27 deletions(-)

diff --git a/pkgs/development/python-modules/pyinfra/default.nix b/pkgs/development/python-modules/pyinfra/default.nix
index 4266d6f60096..2e6fc8ede05b 100644
--- a/pkgs/development/python-modules/pyinfra/default.nix
+++ b/pkgs/development/python-modules/pyinfra/default.nix
@@ -1,56 +1,50 @@
 {
   lib,
   buildPythonPackage,
+  fetchFromGitHub,
+
+  # build-system
+  hatchling,
+  uv-dynamic-versioning,
+
+  # dependencies
   click,
   distro,
-  fetchFromGitHub,
-  fetchpatch,
-  freezegun,
   gevent,
-  hatchling,
   jinja2,
   packaging,
   paramiko,
   pydantic,
+  python-dateutil,
+  typeguard,
+  types-paramiko,
+
+  # tests
+  freezegun,
   pyinfra-testgen,
   pytest-testinfra,
   pytestCheckHook,
-  python-dateutil,
-  typeguard,
-  uv-dynamic-versioning,
+  versionCheckHook,
 }:
 
-buildPythonPackage rec {
+buildPythonPackage (finalAttrs: {
   pname = "pyinfra";
-  version = "3.6.1";
+  version = "3.8.0";
   pyproject = true;
+  __structuredAttrs = true;
 
   src = fetchFromGitHub {
     owner = "Fizzadar";
     repo = "pyinfra";
-    tag = "v${version}";
-    hash = "sha256-SB/V5pV10pBaYyYTp/Ty3J+/NX9oT3u++ZWELCk1qkc=";
+    tag = "v${finalAttrs.version}";
+    hash = "sha256-0DIG1Msttg7tqLbCZKi07uWTg3KYgH9rVlWPeJs4wwA=";
   };
 
-  patches = [
-    # paramiko v4 compat
-    # https://github.com/pyinfra-dev/pyinfra/pull/1525
-    (fetchpatch {
-      name = "remove-DSSKey.patch";
-      url = "https://github.com/pyinfra-dev/pyinfra/commit/a655bdf425884055145cfd0011c3b444c9a3ada2.patch";
-      hash = "sha256-puHcA4+KigltCL2tUYRMc9OT3kxvTeW77bbFbxgkcTs=";
-    })
-  ];
-
   build-system = [
     hatchling
     uv-dynamic-versioning
   ];
 
-  pythonRelaxDeps = [
-    "paramiko"
-  ];
-
   dependencies = [
     click
     distro
@@ -61,6 +55,7 @@ buildPythonPackage rec {
     pydantic
     python-dateutil
     typeguard
+    types-paramiko
   ];
 
   nativeCheckInputs = [
@@ -68,6 +63,7 @@ buildPythonPackage rec {
     pyinfra-testgen
     pytest-testinfra
     pytestCheckHook
+    versionCheckHook
   ];
 
   pythonImportsCheck = [ "pyinfra" ];
@@ -85,9 +81,9 @@ buildPythonPackage rec {
     '';
     homepage = "https://pyinfra.com";
     downloadPage = "https://pyinfra.com/Fizzadar/pyinfra/releases";
-    changelog = "https://github.com/Fizzadar/pyinfra/blob/${src.tag}/CHANGELOG.md";
+    changelog = "https://github.com/Fizzadar/pyinfra/blob/${finalAttrs.src.tag}/CHANGELOG.md";
     license = lib.licenses.mit;
     maintainers = with lib.maintainers; [ totoroot ];
     mainProgram = "pyinfra";
   };
-}
+})
