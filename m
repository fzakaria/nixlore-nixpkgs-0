From: "Sigmanificient" <edhyjox@gmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/3] python3Packages.cftime: migrate to pyproject
Date: Tue, 02 Jun 2026 23:19:02 +0000
Message-ID: <527329.patch.1993a792e1d5@nixpkgs.nixlore.dev>
In-Reply-To: <527329@nixpkgs.nixlore.dev>
References: <527329@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/527329/commits/1993a792e1d557852fe0d457afd1777a805c69a3
X-GitHub-Login: Sigmanificient
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/development/python-modules/cftime/default.nix | 9 +++++----
 1 file changed, 5 insertions(+), 4 deletions(-)

diff --git a/pkgs/development/python-modules/cftime/default.nix b/pkgs/development/python-modules/cftime/default.nix
index c585dbff2afc..de88edb6b4a8 100644
--- a/pkgs/development/python-modules/cftime/default.nix
+++ b/pkgs/development/python-modules/cftime/default.nix
@@ -4,6 +4,7 @@
   cython,
   fetchPypi,
   numpy,
+  setuptools,
   pytest-cov-stub,
   pytestCheckHook,
 }:
@@ -11,19 +12,19 @@
 buildPythonPackage rec {
   pname = "cftime";
   version = "1.6.5";
-  format = "setuptools";
+  pyproject = true;
 
   src = fetchPypi {
     inherit pname version;
     hash = "sha256-giX+1rm0P7h2g+urUhMEUPwXMAERUNMJIJapDlTR6B4=";
   };
 
-  nativeBuildInputs = [
+  build-system = [
+    setuptools
     cython
-    numpy
   ];
 
-  propagatedBuildInputs = [ numpy ];
+  dependencies = [ numpy ];
 
   nativeCheckInputs = [
     pytest-cov-stub
