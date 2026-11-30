From: "Gaetan Lepage" <gaetan@glepage.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 3/3] witnessme: cleanup, fix
Date: Mon, 30 Nov 2026 21:26:01 +0000
Message-ID: <595805.patch.54d7cb66663a@nixpkgs.nixlore.dev>
In-Reply-To: <595805@nixpkgs.nixlore.dev>
References: <595805@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/595805/commits/54d7cb66663a54e567cec9b119a2e83c58c87307
X-GitHub-Login: GaetanLepage
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/by-name/wi/witnessme/package.nix | 23 ++++++++++++++++-------
 1 file changed, 16 insertions(+), 7 deletions(-)

diff --git a/pkgs/by-name/wi/witnessme/package.nix b/pkgs/by-name/wi/witnessme/package.nix
index 54525da7365c..12caaf4c21d8 100644
--- a/pkgs/by-name/wi/witnessme/package.nix
+++ b/pkgs/by-name/wi/witnessme/package.nix
@@ -2,10 +2,10 @@
   lib,
   fetchFromGitHub,
   fetchpatch,
-  python3,
+  python3Packages,
 }:
 
-python3.pkgs.buildPythonApplication {
+python3Packages.buildPythonApplication {
   pname = "witnessme";
   version = "0-unstable-2023-12-06";
   pyproject = true;
@@ -27,13 +27,23 @@ python3.pkgs.buildPythonApplication {
     })
   ];
 
-  pythonRelaxDeps = true;
+  # pkg_resources is no longer shipped with setuptools
+  postPatch = ''
+    substituteInPlace witnessme/signatures.py witnessme/reporting.py \
+      --replace-fail \
+        "import pkg_resources" \
+        "import os" \
+      --replace-fail \
+        "pkg_resources.resource_filename(__name__, " \
+        "os.path.join(os.path.dirname(__file__), "
+  '';
 
-  build-system = with python3.pkgs; [
+  build-system = with python3Packages; [
     poetry-core
   ];
 
-  dependencies = with python3.pkgs; [
+  pythonRelaxDeps = true;
+  dependencies = with python3Packages; [
     aiodns
     aiofiles
     aiosqlite
@@ -51,11 +61,10 @@ python3.pkgs.buildPythonApplication {
     xmltodict
   ];
 
-  nativeCheckInputs = with python3.pkgs; [
+  nativeCheckInputs = with python3Packages; [
     httpx
     pytest-asyncio
     pytestCheckHook
-    setuptools
   ];
 
   pythonImportsCheck = [
