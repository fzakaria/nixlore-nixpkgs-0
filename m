From: "dish" <pyrox@pyrox.dev>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] python3Packages.django-compression-middleware: format to pyproject
Date: Mon, 10 Aug 2026 02:54:39 +0000
Message-ID: <550991.patch.77452ddd423d@nixpkgs.nixlore.dev>
In-Reply-To: <550991@nixpkgs.nixlore.dev>
References: <550991@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/550991/commits/77452ddd423d3d7ce1bc61c4f7754982a974346f
X-GitHub-Login: pyrox0
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Also enable tests since they're easy to enable

Part of https://github.com/NixOS/nixpkgs/issues/515974
---
 .../django-compression-middleware/default.nix      | 14 ++++++++++++--
 1 file changed, 12 insertions(+), 2 deletions(-)

diff --git a/pkgs/development/python-modules/django-compression-middleware/default.nix b/pkgs/development/python-modules/django-compression-middleware/default.nix
index 6a10d8e1074e..b2be4689899b 100644
--- a/pkgs/development/python-modules/django-compression-middleware/default.nix
+++ b/pkgs/development/python-modules/django-compression-middleware/default.nix
@@ -2,27 +2,37 @@
   lib,
   fetchPypi,
   buildPythonPackage,
+  setuptools,
   django,
   zstandard,
   brotli,
+  pytestCheckHook,
+  pytest-django,
 }:
 
 buildPythonPackage rec {
   pname = "django-compression-middleware";
   version = "0.5.0";
-  format = "setuptools";
+  pyproject = true;
 
   src = fetchPypi {
     inherit pname version;
     hash = "sha256-DfUPEtd0ZZq8i7yI5MeU8nhajxHzC1uyZ8MUuF2UG3M=";
   };
 
-  propagatedBuildInputs = [
+  build-system = [ setuptools ];
+
+  dependencies = [
     django
     zstandard
     brotli
   ];
 
+  nativeCheckInputs = [
+    pytestCheckHook
+    pytest-django
+  ];
+
   meta = {
     description = "Django middleware to compress responses using several algorithms";
     homepage = "https://github.com/friedelwolff/django-compression-middleware";
