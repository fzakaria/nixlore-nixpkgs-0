From: "dish" <pyrox@pyrox.dev>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] python3Packages.django-celery-results: format to pyproject, enable tests
Date: Mon, 10 Aug 2026 02:46:33 +0000
Message-ID: <550987.patch.2db7aecbe620@nixpkgs.nixlore.dev>
In-Reply-To: <550987@nixpkgs.nixlore.dev>
References: <550987@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/550987/commits/2db7aecbe6207e55290b747ce30acd842ef7708e
X-GitHub-Login: pyrox0
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Part of https://github.com/NixOS/nixpkgs/issues/515974

Enables tests using `postgresqlTestHook`, needs a patch to fix errors,
and disable benchmarks
---
 .../django-celery-results/default.nix         | 47 +++++++++++++++++--
 1 file changed, 43 insertions(+), 4 deletions(-)

diff --git a/pkgs/development/python-modules/django-celery-results/default.nix b/pkgs/development/python-modules/django-celery-results/default.nix
index c2f19d4afcdd..a336b88a77c1 100644
--- a/pkgs/development/python-modules/django-celery-results/default.nix
+++ b/pkgs/development/python-modules/django-celery-results/default.nix
@@ -1,15 +1,25 @@
 {
   lib,
+  stdenv,
   fetchPypi,
+  fetchpatch,
   buildPythonPackage,
+  setuptools,
   celery,
   django,
+  postgresqlTestHook,
+  postgresql,
+  pytestCheckHook,
+  pytest-django,
+  pytz,
+  psycopg,
+  psycopg2cffi,
 }:
 
 buildPythonPackage rec {
   pname = "django-celery-results";
   version = "2.6.0";
-  format = "setuptools";
+  pyproject = true;
 
   src = fetchPypi {
     pname = "django_celery_results";
@@ -17,18 +27,47 @@ buildPythonPackage rec {
     hash = "sha256-mrzYNq5rYQY3eSRNiIeoj+gLv6uhQ98208sHA0ZxJ3w=";
   };
 
+  patches = [
+    # Needed to fix some `AttributeError`s during tests
+    (fetchpatch {
+      name = "fix-attribute-error.patch";
+      url = "https://github.com/celery/django-celery-results/commit/067dfc9a857344c833e269f679047d48b938e60d.patch?full_index=1";
+      hash = "sha256-IHwzd91rAsgjJblnQ8lLMRVH3GZfPuK8phDAGYj6HUY=";
+    })
+  ];
+
   postPatch = ''
     # Drop malformatted tests_require specification
     sed -i '/tests_require=/d' setup.py
   '';
 
-  propagatedBuildInputs = [
+  build-system = [ setuptools ];
+
+  dependencies = [
     celery
     django
   ];
 
-  # Tests need access to a database.
-  doCheck = false;
+  nativeCheckInputs = [
+    pytestCheckHook
+    pytest-django
+    pytz
+    psycopg
+    psycopg2cffi
+    postgresqlTestHook
+    postgresql
+  ];
+
+  disabledTestPaths = [
+    # Only benchmarks, which we don't care about
+    "t/integration"
+  ];
+
+  # Can't connect to the test db with a unix socket for some reason, so use TCP instead
+  postgresqlEnableTCP = true;
+
+  # postgresqlTestHook doesn't work on darwin.
+  doCheck = lib.meta.availableOn stdenv.buildPlatform postgresqlTestHook;
 
   meta = {
     description = "Celery result back end with django";
