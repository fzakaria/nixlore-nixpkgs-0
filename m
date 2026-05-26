From: "Pol Dellaiera" <pol.dellaiera@protonmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 2/5] luigi: 3.6.0 -> 3.8.1
Date: Tue, 26 May 2026 21:28:03 +0000
Message-ID: <524599.patch.9c6d9a7c6c88@nixpkgs.nixlore.dev>
In-Reply-To: <524599@nixpkgs.nixlore.dev>
References: <524599@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/524599/commits/9c6d9a7c6c8877c470ed45b87a3fb3e3aa751c2f
X-GitHub-Login: r-ryantm
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/by-name/lu/luigi/package.nix | 19 ++++++++++++-------
 1 file changed, 12 insertions(+), 7 deletions(-)

diff --git a/pkgs/by-name/lu/luigi/package.nix b/pkgs/by-name/lu/luigi/package.nix
index 893173e7515f..ff1ba281badb 100644
--- a/pkgs/by-name/lu/luigi/package.nix
+++ b/pkgs/by-name/lu/luigi/package.nix
@@ -1,28 +1,33 @@
 {
   lib,
-  python3,
+  python3Packages,
   fetchPypi,
 }:
 
-python3.pkgs.buildPythonApplication (finalAttrs: {
+python3Packages.python.pkgs.buildPythonApplication (finalAttrs: {
   pname = "luigi";
-  version = "3.6.0";
+  version = "3.8.1";
   pyproject = true;
 
   src = fetchPypi {
-    inherit (finalAttrs) pname version;
-    hash = "sha256-QbFIUCI8YZ2QBrMKzacz51a4g/x+YIFCBVdmRxkMluM=";
+    pname = "luigi";
+    inherit (finalAttrs) version;
+    hash = "sha256-L6XrXTR05JXeCb2WT1ApNsCPix624PPKPIppEWw40MM=";
   };
 
-  build-system = [ python3.pkgs.setuptools ];
+  build-system = with python3Packages; [
+    hatchling
+    hatch-fancy-pypi-readme
+  ];
 
   pythonRelaxDeps = [ "tenacity" ];
 
-  dependencies = with python3.pkgs; [
+  dependencies = with python3Packages; [
     python-dateutil
     tornado
     python-daemon
     tenacity
+    typing-extensions
   ];
 
   pythonImportsCheck = [ "luigi" ];
