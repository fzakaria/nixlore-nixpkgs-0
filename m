From: "Sigmanificient" <edhyjox@gmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 018/100] python3Packages.cftime: migrate to pyproject
Date: Wed, 19 Aug 2026 10:13:32 +0000
Message-ID: <554240.patch.8322822f7422@nixpkgs.nixlore.dev>
In-Reply-To: <554240@nixpkgs.nixlore.dev>
References: <554240@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/554240/commits/8322822f742292b74c1e8c7146f672efe8f1599e
X-GitHub-Login: MaxwellDupre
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
