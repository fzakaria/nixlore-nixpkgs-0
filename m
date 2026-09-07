From: "Harinn" <prinn.dev@pm.me>
To: nixpkgs@nixlore.dev
Subject: [PATCH 3/3] python3Packages.django-pglocks: reorder attributes
Date: Mon, 07 Sep 2026 11:50:10 +0000
Message-ID: <560857.patch.fc1e7e3ce169@nixpkgs.nixlore.dev>
In-Reply-To: <560857@nixpkgs.nixlore.dev>
References: <560857@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/560857/commits/fc1e7e3ce1695d11d3257306bf6cb88c526a685c
X-GitHub-Login: MiniHarinn
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 .../python-modules/django-pglocks/default.nix       | 13 +++++++------
 1 file changed, 7 insertions(+), 6 deletions(-)

diff --git a/pkgs/development/python-modules/django-pglocks/default.nix b/pkgs/development/python-modules/django-pglocks/default.nix
index 230b3449b57c..7a672fd965a1 100644
--- a/pkgs/development/python-modules/django-pglocks/default.nix
+++ b/pkgs/development/python-modules/django-pglocks/default.nix
@@ -14,12 +14,6 @@ buildPythonPackage (finalAttrs: {
 
   __structuredAttrs = true;
 
-  meta = {
-    description = "PostgreSQL locking context managers and functions for Django";
-    homepage = "https://github.com/Xof/django-pglocks";
-    license = lib.licenses.mit;
-  };
-
   src = fetchPypi {
     inherit (finalAttrs) pname version;
     hash = "sha256-PEfGb7+9Jo70YmlnOgUWoDlTmwlyuO0uyc/uRMS2VSM=";
@@ -28,6 +22,7 @@ buildPythonPackage (finalAttrs: {
   build-system = [ setuptools ];
 
   buildInputs = [ django ];
+
   dependencies = [
     django
     six
@@ -37,4 +32,10 @@ buildPythonPackage (finalAttrs: {
   doCheck = false;
 
   pythonImportsCheck = [ "django_pglocks" ];
+
+  meta = {
+    description = "PostgreSQL locking context managers and functions for Django";
+    homepage = "https://github.com/Xof/django-pglocks";
+    license = lib.licenses.mit;
+  };
 })
