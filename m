From: "dish" <pyrox@pyrox.dev>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] python3Packages.django-contrib-comments: format to pyproject
Date: Mon, 10 Aug 2026 17:16:21 +0000
Message-ID: <551197.patch.149fd233b4ad@nixpkgs.nixlore.dev>
In-Reply-To: <551197@nixpkgs.nixlore.dev>
References: <551197@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/551197/commits/149fd233b4adf4daa1af0018e4671a531005605b
X-GitHub-Login: pyrox0
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Enable tests as well

Part of https://github.com/NixOS/nixpkgs/issues/515974
---
 .../django-contrib-comments/default.nix       | 23 ++++++++++++++++---
 1 file changed, 20 insertions(+), 3 deletions(-)

diff --git a/pkgs/development/python-modules/django-contrib-comments/default.nix b/pkgs/development/python-modules/django-contrib-comments/default.nix
index 9c3174e0d132..111bc7ffa6eb 100644
--- a/pkgs/development/python-modules/django-contrib-comments/default.nix
+++ b/pkgs/development/python-modules/django-contrib-comments/default.nix
@@ -2,24 +2,41 @@
   lib,
   buildPythonPackage,
   fetchPypi,
+  fetchpatch,
+  setuptools,
   django,
+  python,
 }:
 
 buildPythonPackage rec {
   pname = "django-contrib-comments";
   version = "2.2.0";
-  format = "setuptools";
+  pyproject = true;
 
   src = fetchPypi {
     inherit pname version;
     hash = "sha256-SN4A8VZ34BaiFq7/IF1uAOQ5HJpXAhNsZBGcRytzVto=";
   };
 
-  propagatedBuildInputs = [ django ];
+  patches = [
+    (fetchpatch {
+      name = "fix-django-issues.patch";
+      url = "https://github.com/django/django-contrib-comments/commit/36bd49060c58eb96e12e42eb098eb63ccaae848e.patch?full_index=1";
+      hash = "sha256-Rs1Vzv+/SLiptrezfYYmCdWLbFVh4s5rsgKJBgq+WHk=";
+    })
+  ];
+
+  build-system = [ setuptools ];
+
+  dependencies = [ django ];
+
+  checkPhase = ''
+    ${python.interpreter} tests/runtests.py
+  '';
 
   meta = {
     homepage = "https://github.com/django/django-contrib-comments";
     description = "Code formerly known as django.contrib.comments";
-    license = lib.licenses.bsd0;
+    license = lib.licenses.bsd3;
   };
 }
