From: "Martin Weinelt" <hexa@darmstadt.ccc.de>
To: nixpkgs@nixlore.dev
Subject: [PATCH 025/100] python3Packages.zc-lockfile: 3.0.post1 -> 4.0
Date: Mon, 15 Sep 2025 03:52:23 +0000
Message-ID: <443053.patch.1c10ef525faa@nixpkgs.nixlore.dev>
In-Reply-To: <443053@nixpkgs.nixlore.dev>
References: <443053@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/443053/commits/1c10ef525faa055704af5403a2e3c4142a128aca
X-GitHub-Login: dmadisetti
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

https://github.com/zopefoundation/zc.lockfile/blob/4.0/CHANGES.rst

This commit was automatically generated using update-python-libraries.
---
 .../python-modules/zc-lockfile/default.nix    | 20 ++++++++++++-------
 1 file changed, 13 insertions(+), 7 deletions(-)

diff --git a/pkgs/development/python-modules/zc-lockfile/default.nix b/pkgs/development/python-modules/zc-lockfile/default.nix
index e4c4066fc25d..aec617d98153 100644
--- a/pkgs/development/python-modules/zc-lockfile/default.nix
+++ b/pkgs/development/python-modules/zc-lockfile/default.nix
@@ -1,7 +1,7 @@
 {
   lib,
   buildPythonPackage,
-  fetchPypi,
+  fetchFromGitHub,
   setuptools,
   pytestCheckHook,
   zope-testing,
@@ -9,15 +9,21 @@
 
 buildPythonPackage rec {
   pname = "zc-lockfile";
-  version = "3.0.post1";
+  version = "4.0";
   pyproject = true;
 
-  src = fetchPypi {
-    pname = "zc.lockfile";
-    inherit version;
-    hash = "sha256-rbLubZ5qIzPJEXjcssm5aldEx47bdxLceEp9dWSOgew=";
+  src = fetchFromGitHub {
+    owner = "zopefoundation";
+    repo = "zc.lockfile";
+    tag = version;
+    hash = "sha256-74FE2KEf4RpE8Kum1zW3M7f5/pZujaZFGo6TJjqfMyw=";
   };
 
+  postPatch = ''
+    substituteInPlace pyproject.toml \
+      --replace-fail "setuptools ==" "setuptools >="
+  '';
+
   build-system = [ setuptools ];
 
   pythonImportsCheck = [ "zc.lockfile" ];
@@ -33,7 +39,7 @@ buildPythonPackage rec {
 
   meta = {
     description = "Inter-process locks";
-    homepage = "https://www.python.org/pypi/zc.lockfile";
+    homepage = "https://github.com/zopefoundation/zc.lockfile";
     changelog = "https://github.com/zopefoundation/zc.lockfile/blob/${version}/CHANGES.rst";
     license = lib.licenses.zpl21;
     maintainers = [ ];
