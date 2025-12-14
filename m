From: "Justin Restivo" <justin@restivo.me>
To: nixpkgs@nixlore.dev
Subject: [PATCH 08/29] python3Packages.keyutils: switch to pypi, disable tests
Date: Sun, 14 Dec 2025 16:01:00 +0000
Message-ID: <470777.patch.d63698f4e277@nixpkgs.nixlore.dev>
In-Reply-To: <470777@nixpkgs.nixlore.dev>
References: <470777@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/470777/commits/d63698f4e277f8c9084c849606f7382fc5c9ccae
X-GitHub-Login: DieracDelta
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 .../python-modules/keyutils/default.nix           | 15 +++++++++------
 1 file changed, 9 insertions(+), 6 deletions(-)

diff --git a/pkgs/development/python-modules/keyutils/default.nix b/pkgs/development/python-modules/keyutils/default.nix
index a2829d8613ef..a990f2ac4048 100644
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
@@ -13,13 +13,16 @@ buildPythonPackage rec {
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
+    inherit pname version;
+    hash = "sha256-qc+6zDOlraFlUx/y1uEkHsk6nwyrxjIF1v9z+O/zN1I=";
   };
 
+  doCheck = false;
+  pythonImportsCheck = [ "keyutils" ];
+
   postPatch = ''
     substituteInPlace setup.py --replace '"pytest-runner"' ""
   '';
