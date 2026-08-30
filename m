From: "Gaetan Lepage" <gaetan@glepage.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 2/2] python3Packages.spsdk: 3.9.0 -> 3.11.0
Date: Sun, 30 Aug 2026 07:14:07 +0000
Message-ID: <557921.patch.e268b828fd05@nixpkgs.nixlore.dev>
In-Reply-To: <557921@nixpkgs.nixlore.dev>
References: <557921@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/557921/commits/e268b828fd051c2afb0830169bffdf3c36e2a392
X-GitHub-Login: GaetanLepage
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Diff: https://github.com/nxp-mcuxpresso/spsdk/compare/v3.9.0...v3.11.0

Changelog: https://github.com/nxp-mcuxpresso/spsdk/blob/v3.11.0/docs/release_notes.rst
---
 .../python-modules/spsdk/default.nix          | 20 +++++++++++++++----
 1 file changed, 16 insertions(+), 4 deletions(-)

diff --git a/pkgs/development/python-modules/spsdk/default.nix b/pkgs/development/python-modules/spsdk/default.nix
index ac6ad10303c7..fe9756445baa 100644
--- a/pkgs/development/python-modules/spsdk/default.nix
+++ b/pkgs/development/python-modules/spsdk/default.nix
@@ -43,15 +43,16 @@
   cookiecutter,
   ipykernel,
   pytest-notebook,
+  pytest-xdist,
   pytestCheckHook,
-  voluptuous,
   versionCheckHook,
+  voluptuous,
   writableTmpDirAsHomeHook,
 }:
 
 buildPythonPackage (finalAttrs: {
   pname = "spsdk";
-  version = "3.9.0";
+  version = "3.11.0";
   pyproject = true;
   __structuredAttrs = true;
 
@@ -59,22 +60,32 @@ buildPythonPackage (finalAttrs: {
     owner = "nxp-mcuxpresso";
     repo = "spsdk";
     tag = "v${finalAttrs.version}";
-    hash = "sha256-eA18DvQ0IIZtseJXXXMiFYkaOwBIhVXNaWiAObIj55I=";
+    hash = "sha256-BIYCOwXMw0PuZDWj7x4EG+mUBo+7RNJs0hvNVwbxlIg=";
   };
 
+  postPatch = ''
+    substituteInPlace pyproject.toml \
+      --replace-fail \
+        "setuptools_scm<10" \
+        "setuptools_scm"
+  '';
+
   build-system = [
     setuptools
     setuptools-scm
   ];
 
   pythonRelaxDeps = [
+    "chardet"
     "cryptography"
+    "deepmerge"
     "filelock"
     "importlib-metadata"
     "packaging"
     "prettytable"
     "requests"
     "ruamel.yaml.clib"
+    "setuptools"
     "setuptools_scm"
     "typing-extensions"
   ];
@@ -126,8 +137,9 @@ buildPythonPackage (finalAttrs: {
     ipykernel
     pytest-notebook
     pytestCheckHook
-    voluptuous
+    pytest-xdist
     versionCheckHook
+    voluptuous
     writableTmpDirAsHomeHook
   ];
 
