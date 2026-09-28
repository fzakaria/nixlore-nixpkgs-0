From: "iridiae" <264424593+iridiae@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 5/9] python3Packages.cypari2: 2.2.4 -> 2.2.9
Date: Mon, 28 Sep 2026 21:46:16 +0000
Message-ID: <568034.patch.e07977565537@nixpkgs.nixlore.dev>
In-Reply-To: <568034@nixpkgs.nixlore.dev>
References: <568034@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/568034/commits/e079775655378f6c146c837b1331532e88c2d2f6
X-GitHub-Login: iridiae
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 .../python-modules/cypari2/default.nix           | 16 ++++++++--------
 1 file changed, 8 insertions(+), 8 deletions(-)

diff --git a/pkgs/development/python-modules/cypari2/default.nix b/pkgs/development/python-modules/cypari2/default.nix
index 4df06cbcde6c..a377486ed9ff 100644
--- a/pkgs/development/python-modules/cypari2/default.nix
+++ b/pkgs/development/python-modules/cypari2/default.nix
@@ -9,6 +9,7 @@
   meson-python,
   cython,
   cysignals,
+  pytest,
 
   # Reverse dependency
   sage,
@@ -17,19 +18,14 @@
 buildPythonPackage rec {
   pname = "cypari2";
   # upgrade may break sage, please test the sage build or ping the sage team on upgrade
-  version = "2.2.4";
+  version = "2.2.9";
   pyproject = true;
 
   src = fetchPypi {
     inherit pname version;
-    hash = "sha256-+fDplKmgsGRhkyBBHh2cMDFYhH4FW1gILv2t5ayX9hM=";
+    hash = "sha256-kvWvcR/AcP7IT96KQlFnAFqD4OoHaGw2xNKsjK/gic8=";
   };
 
-  preConfigure = ''
-    substituteInPlace cypari2/meson.build \
-       --replace-fail "'cypari2.py'" "'cypari2.pc'"
-  '';
-
   build-system = [
     meson-python
     cython
@@ -41,6 +37,10 @@ buildPythonPackage rec {
     pkg-config
   ];
 
+  nativeCheckInputs = [
+    pytest
+  ];
+
   buildInputs = [
     gmp
     pari
@@ -59,6 +59,6 @@ buildPythonPackage rec {
     description = "Cython bindings for PARI";
     license = lib.licenses.gpl2Plus;
     teams = [ lib.teams.sage ];
-    homepage = "https://github.com/defeo/cypari2";
+    homepage = "https://github.com/sagemath/cypari2";
   };
 }
