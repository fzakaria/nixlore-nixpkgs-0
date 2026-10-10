From: "Fabian Affolter" <mail@fabian-affolter.ch>
To: nixpkgs@nixlore.dev
Subject: [PATCH 2/2] python3Packages.python-kasa: migrate to finalAttrs
Date: Sat, 10 Oct 2026 10:08:21 +0000
Message-ID: <572438.patch.4b86f41ac157@nixpkgs.nixlore.dev>
In-Reply-To: <572438@nixpkgs.nixlore.dev>
References: <572438@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/572438/commits/4b86f41ac1574a26bca56a0872e9876b577b0051
X-GitHub-Login: fabaff
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 .../python-modules/python-kasa/default.nix    | 29 ++++++++++---------
 1 file changed, 15 insertions(+), 14 deletions(-)

diff --git a/pkgs/development/python-modules/python-kasa/default.nix b/pkgs/development/python-modules/python-kasa/default.nix
index d1e8b2bd8df7..3a84509fa20b 100644
--- a/pkgs/development/python-modules/python-kasa/default.nix
+++ b/pkgs/development/python-modules/python-kasa/default.nix
@@ -20,7 +20,7 @@
   voluptuous,
 }:
 
-buildPythonPackage rec {
+buildPythonPackage (finalAttrs: {
   pname = "python-kasa";
   version = "0.11.0.1";
   pyproject = true;
@@ -28,7 +28,7 @@ buildPythonPackage rec {
   src = fetchFromGitHub {
     owner = "python-kasa";
     repo = "python-kasa";
-    tag = version;
+    tag = finalAttrs.version;
     hash = "sha256-MrAfYXvLenj5ntJro+vEktZbOB2MnwLQyRGyU+RmYXM=";
   };
 
@@ -41,16 +41,6 @@ buildPythonPackage rec {
     mashumaro
   ];
 
-  nativeCheckInputs = [
-    pytest-asyncio
-    pytest-freezer
-    pytest-mock
-    pytest-socket
-    pytest-xdist
-    pytestCheckHook
-    voluptuous
-  ];
-
   optional-dependencies = {
     shell = [
       ptpython
@@ -62,6 +52,17 @@ buildPythonPackage rec {
     ];
   };
 
+  nativeCheckInputs = [
+    pytest-asyncio
+    pytest-freezer
+    pytest-mock
+    pytest-socket
+    pytest-xdist
+    pytestCheckHook
+    voluptuous
+  ]
+  ++ lib.flatten (builtins.attrValues finalAttrs.passthru.optional-dependencies);
+
   pytestFlags = [ "--asyncio-mode=auto" ];
 
   disabledTestPaths = [
@@ -76,9 +77,9 @@ buildPythonPackage rec {
   meta = {
     description = "Python API for TP-Link Kasa Smarthome products";
     homepage = "https://python-kasa.readthedocs.io/";
-    changelog = "https://github.com/python-kasa/python-kasa/blob/${src.tag}/CHANGELOG.md";
+    changelog = "https://github.com/python-kasa/python-kasa/blob/${finalAttrs.src.tag}/CHANGELOG.md";
     license = lib.licenses.gpl3Plus;
     maintainers = with lib.maintainers; [ fab ];
     mainProgram = "kasa";
   };
-}
+})
