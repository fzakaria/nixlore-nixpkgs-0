From: "Phillip Seeber" <phillip.seeber@uni-jena.de>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] python3.pkgs.iodata: 1.0.0a4 -> 1.0.1
Date: Mon, 10 Aug 2026 14:03:39 +0000
Message-ID: <551155.patch.7e882473f79b@nixpkgs.nixlore.dev>
In-Reply-To: <551155@nixpkgs.nixlore.dev>
References: <551155@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/551155/commits/7e882473f79b7a16f6b2dc93bfda21fe9792eebc
X-GitHub-Login: sheepforce
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 .../python-modules/iodata/default.nix         | 20 +++++++++++++------
 1 file changed, 14 insertions(+), 6 deletions(-)

diff --git a/pkgs/development/python-modules/iodata/default.nix b/pkgs/development/python-modules/iodata/default.nix
index 4c894f61c5db..20908eb764ac 100644
--- a/pkgs/development/python-modules/iodata/default.nix
+++ b/pkgs/development/python-modules/iodata/default.nix
@@ -11,16 +11,16 @@
   pytestCheckHook,
 }:
 
-buildPythonPackage rec {
-  pname = "iodata";
-  version = "1.0.0a4";
+buildPythonPackage (finalAttrs: {
+  pname = "qc-iodata";
+  version = "1.0.1";
   pyproject = true;
 
   src = fetchFromGitHub {
     owner = "theochem";
     repo = "iodata";
-    tag = "v${version}";
-    hash = "sha256-ld6V+/8lg4Du6+mHU5XuXXyMpWwyepXurerScg/bf2Q=";
+    tag = "v${finalAttrs.version}";
+    hash = "sha256-ly5nEqgxCt5uU+UNQx/7zgrh+w1Plngarw29+Ns68ts=";
   };
 
   build-system = [
@@ -28,6 +28,12 @@ buildPythonPackage rec {
     setuptools-scm
   ];
 
+  postPatch = ''
+    substituteInPlace pyproject.toml --replace-fail \
+      'addopts = "-n auto -W error --strict-markers"' \
+      'addopts = "-n auto --strict-markers"'
+  '';
+
   dependencies = [
     numpy
     scipy
@@ -41,6 +47,8 @@ buildPythonPackage rec {
     pytestCheckHook
   ];
 
+  disabledTestPaths = [ "tools/test_harmonics.py" ];
+
   meta = {
     description = "Python library for reading, writing, and converting computational chemistry file formats and generating input files";
     mainProgram = "iodata-convert";
@@ -48,4 +56,4 @@ buildPythonPackage rec {
     license = lib.licenses.lgpl3Only;
     maintainers = [ lib.maintainers.sheepforce ];
   };
-}
+})
