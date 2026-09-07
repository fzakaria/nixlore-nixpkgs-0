From: "Harinn" <prinn.dev@pm.me>
To: nixpkgs@nixlore.dev
Subject: [PATCH 2/3] python3Packages.django-pglocks: modernize
Date: Mon, 07 Sep 2026 11:50:09 +0000
Message-ID: <560857.patch.52f968e679ef@nixpkgs.nixlore.dev>
In-Reply-To: <560857@nixpkgs.nixlore.dev>
References: <560857@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/560857/commits/52f968e679efe317a0d1b813d2a038ed1a75c073
X-GitHub-Login: MiniHarinn
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 .../python-modules/django-pglocks/default.nix        | 12 ++++++++----
 1 file changed, 8 insertions(+), 4 deletions(-)

diff --git a/pkgs/development/python-modules/django-pglocks/default.nix b/pkgs/development/python-modules/django-pglocks/default.nix
index 81503551af01..230b3449b57c 100644
--- a/pkgs/development/python-modules/django-pglocks/default.nix
+++ b/pkgs/development/python-modules/django-pglocks/default.nix
@@ -7,11 +7,13 @@
   six,
 }:
 
-buildPythonPackage rec {
+buildPythonPackage (finalAttrs: {
   pname = "django-pglocks";
   version = "1.0.4";
   pyproject = true;
 
+  __structuredAttrs = true;
+
   meta = {
     description = "PostgreSQL locking context managers and functions for Django";
     homepage = "https://github.com/Xof/django-pglocks";
@@ -19,8 +21,8 @@ buildPythonPackage rec {
   };
 
   src = fetchPypi {
-    inherit pname version;
-    sha256 = "3c47c66fbfbd268ef46269673a0516a039539b0972b8ed2ec9cfee44c4b65523";
+    inherit (finalAttrs) pname version;
+    hash = "sha256-PEfGb7+9Jo70YmlnOgUWoDlTmwlyuO0uyc/uRMS2VSM=";
   };
 
   build-system = [ setuptools ];
@@ -33,4 +35,6 @@ buildPythonPackage rec {
 
   # tests need a postgres database
   doCheck = false;
-}
+
+  pythonImportsCheck = [ "django_pglocks" ];
+})
