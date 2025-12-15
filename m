From: "Justin Restivo" <justin@restivo.me>
To: nixpkgs@nixlore.dev
Subject: [PATCH 3/8] python3Packages.keyutils: switch to pypi, disable tests
Date: Mon, 15 Dec 2025 23:14:09 +0000
Message-ID: <471179.patch.3d33ac8b767e@nixpkgs.nixlore.dev>
In-Reply-To: <471179@nixpkgs.nixlore.dev>
References: <471179@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/471179/commits/3d33ac8b767e82d1dd7fd5ea339d5fc2512adc0d
X-GitHub-Login: DieracDelta
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 .../python-modules/keyutils/default.nix        | 18 +++++++++++-------
 1 file changed, 11 insertions(+), 7 deletions(-)

diff --git a/pkgs/development/python-modules/keyutils/default.nix b/pkgs/development/python-modules/keyutils/default.nix
index a2829d8613ef..b486653d4632 100644
--- a/pkgs/development/python-modules/keyutils/default.nix
+++ b/pkgs/development/python-modules/keyutils/default.nix
@@ -2,7 +2,7 @@
   lib,
   buildPythonPackage,
   cython,
-  fetchFromGitHub,
+  fetchPypi,
   keyutils,
   pytestCheckHook,
 }:
@@ -13,13 +13,17 @@ buildPythonPackage rec {
   format = "setuptools";
 
   # github version comes bundled with tests
-  src = fetchFromGitHub {
-    owner = "sassoftware";
-    repo = "python-keyutils";
-    rev = version;
-    sha256 = "0pfqfr5xqgsqkxzrmj8xl2glyl4nbq0irs0k6ik7iy3gd3mxf5g1";
+  # but github version now 404s
+  # use pypi instead and disable tests (tests are missing)
+  src = fetchPypi {
+    inherit version;
+    pname = "keyutils";
+    hash = "sha256-qc+6zDOlraFlUx/y1uEkHsk6nwyrxjIF1v9z+O/zN1I=";
   };
 
+  doCheck = false;
+  pythonImportsCheck = [ "keyutils" ];
+
   postPatch = ''
     substituteInPlace setup.py --replace '"pytest-runner"' ""
   '';
@@ -38,7 +42,7 @@ buildPythonPackage rec {
 
   meta = {
     description = "Set of python bindings for keyutils";
-    homepage = "https://github.com/sassoftware/python-keyutils";
+    homepage = "https://pypi.org/project/keyutils/";
     license = lib.licenses.asl20;
     maintainers = [ ];
   };
