From: "Martin Weinelt" <hexa@darmstadt.ccc.de>
To: nixpkgs@nixlore.dev
Subject: [PATCH 01/17] python3Packages.django_6: 6.0.8 -> 6.1.1
Date: Sat, 08 Aug 2026 22:40:03 +0000
Message-ID: <550626.patch.3e58a13a9108@nixpkgs.nixlore.dev>
In-Reply-To: <550626@nixpkgs.nixlore.dev>
References: <550626@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/550626/commits/3e58a13a910877703d6b7b043363f32449c92b8b
X-GitHub-Login: mweinelt
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

https://docs.djangoproject.com/en/6.1/releases/6.1/
https://docs.djangoproject.com/en/6.1/releases/6.1.1/
https://www.djangoproject.com/weblog/2026/aug/05/django-61-released/

Splits off 6.0.x as django_6_0 for continued package compatibility.
---
 .../django/6.0/skip-flaky-tests.patch         |  12 ++
 pkgs/development/python-modules/django/6.nix  |   6 +-
 .../django/6.x/skip-flaky-tests.patch         |  10 +-
 .../development/python-modules/django/6_0.nix | 147 ++++++++++++++++++
 pkgs/top-level/python-packages.nix            |   2 +
 5 files changed, 168 insertions(+), 9 deletions(-)
 create mode 100644 pkgs/development/python-modules/django/6.0/skip-flaky-tests.patch
 create mode 100644 pkgs/development/python-modules/django/6_0.nix

diff --git a/pkgs/development/python-modules/django/6.0/skip-flaky-tests.patch b/pkgs/development/python-modules/django/6.0/skip-flaky-tests.patch
new file mode 100644
index 000000000000..e9f3dda965be
--- /dev/null
+++ b/pkgs/development/python-modules/django/6.0/skip-flaky-tests.patch
@@ -0,0 +1,12 @@
+diff --git a/tests/serializers/test_deserialization.py b/tests/serializers/test_deserialization.py
+index a718a99038..8c9296e1a7 100644
+--- a/tests/serializers/test_deserialization.py
++++ b/tests/serializers/test_deserialization.py
+@@ -138,6 +138,7 @@ class TestDeserializer(SimpleTestCase):
+         self.assertEqual(first_item.object, self.jane)
+         self.assertEqual(second_item.object, self.joe)
+ 
++    @unittest.skip("flaky")
+     def test_crafted_xml_performance(self):
+         """The time to process invalid inputs is not quadratic."""
+ 
diff --git a/pkgs/development/python-modules/django/6.nix b/pkgs/development/python-modules/django/6.nix
index bf4f64be7887..1bf6ff170394 100644
--- a/pkgs/development/python-modules/django/6.nix
+++ b/pkgs/development/python-modules/django/6.nix
@@ -42,7 +42,7 @@
 
 buildPythonPackage (finalAttrs: {
   pname = "django";
-  version = "6.0.8";
+  version = "6.1.1";
   pyproject = true;
 
   disabled = pythonOlder "3.12";
@@ -51,7 +51,7 @@ buildPythonPackage (finalAttrs: {
     owner = "django";
     repo = "django";
     tag = finalAttrs.version;
-    hash = "sha256-hQQMKa8YirrTAoCrW1nn3RqRXv0szLgeSOjeKxBfiSo=";
+    hash = "sha256-jOshsS3ceWEJoxOuyUSEJvIPE5LLMrzMXEhVgX6wDPQ=";
   };
 
   patches = [
@@ -62,8 +62,6 @@ buildPythonPackage (finalAttrs: {
     ./6.x/pythonpath.patch
     # test_incorrect_timezone should raise but doesn't
     ./6.x/disable-failing-test.patch
-    # some perf tests are often flaky under pressure
-    ./6.x/skip-flaky-tests.patch
     # https://code.djangoproject.com/ticket/36997
     # https://github.com/django/django/pull/21019
     ./6.x/invalidate-importlib-cache.patch
diff --git a/pkgs/development/python-modules/django/6.x/skip-flaky-tests.patch b/pkgs/development/python-modules/django/6.x/skip-flaky-tests.patch
index e9f3dda965be..7753f904a445 100644
--- a/pkgs/development/python-modules/django/6.x/skip-flaky-tests.patch
+++ b/pkgs/development/python-modules/django/6.x/skip-flaky-tests.patch
@@ -1,12 +1,12 @@
 diff --git a/tests/serializers/test_deserialization.py b/tests/serializers/test_deserialization.py
-index a718a99038..8c9296e1a7 100644
+index f4be93957a..a4556134af 100644
 --- a/tests/serializers/test_deserialization.py
 +++ b/tests/serializers/test_deserialization.py
-@@ -138,6 +138,7 @@ class TestDeserializer(SimpleTestCase):
+@@ -137,6 +137,7 @@ class TestDeserializer(SimpleTestCase):
          self.assertEqual(first_item.object, self.jane)
          self.assertEqual(second_item.object, self.joe)
  
 +    @unittest.skip("flaky")
-     def test_crafted_xml_performance(self):
-         """The time to process invalid inputs is not quadratic."""
- 
+     def test_crafted_xml_rejected(self):
+         depth = 100
+         leaf_text_len = 1000
diff --git a/pkgs/development/python-modules/django/6_0.nix b/pkgs/development/python-modules/django/6_0.nix
new file mode 100644
index 000000000000..9c28d53b96f1
--- /dev/null
+++ b/pkgs/development/python-modules/django/6_0.nix
@@ -0,0 +1,147 @@
+{
+  lib,
+  stdenv,
+  buildPythonPackage,
+  fetchFromGitHub,
+  pythonOlder,
+  replaceVars,
+
+  # build-system
+  setuptools,
+
+  # patched in
+  geos,
+  gdal,
+  withGdal ? false,
+
+  # dependencies
+  asgiref,
+  sqlparse,
+
+  # optional-dependencies
+  argon2-cffi,
+  bcrypt,
+
+  # tests
+  aiosmtpd,
+  docutils,
+  geoip2,
+  jinja2,
+  numpy,
+  pillow,
+  pylibmc,
+  pymemcache,
+  python,
+  pyyaml,
+  pytz,
+  redis,
+  selenium,
+  tblib,
+  tzdata,
+}:
+
+buildPythonPackage (finalAttrs: {
+  pname = "django";
+  version = "6.0.8";
+  pyproject = true;
+
+  disabled = pythonOlder "3.12";
+
+  src = fetchFromGitHub {
+    owner = "django";
+    repo = "django";
+    tag = finalAttrs.version;
+    hash = "sha256-hQQMKa8YirrTAoCrW1nn3RqRXv0szLgeSOjeKxBfiSo=";
+  };
+
+  patches = [
+    (replaceVars ./6.x/zoneinfo.patch {
+      zoneinfo = tzdata + "/share/zoneinfo";
+    })
+    # prevent tests from messing with our pythonpath
+    ./6.x/pythonpath.patch
+    # test_incorrect_timezone should raise but doesn't
+    ./6.x/disable-failing-test.patch
+    # some perf tests are often flaky under pressure
+    ./6.0/skip-flaky-tests.patch
+    # https://code.djangoproject.com/ticket/36997
+    # https://github.com/django/django/pull/21019
+    ./6.x/invalidate-importlib-cache.patch
+  ]
+  ++ lib.optionals withGdal [
+    (replaceVars ./6.x/gdal.patch {
+      geos = geos;
+      gdal = gdal;
+      extension = stdenv.hostPlatform.extensions.sharedLibrary;
+    })
+  ];
+
+  postPatch = ''
+    substituteInPlace tests/utils_tests/test_autoreload.py \
+      --replace-fail "/usr/bin/python" "${python.interpreter}"
+  '';
+
+  build-system = [ setuptools ];
+
+  dependencies = [
+    asgiref
+    sqlparse
+  ];
+
+  optional-dependencies = {
+    argon2 = [ argon2-cffi ];
+    bcrypt = [ bcrypt ];
+  };
+
+  nativeCheckInputs = [
+    # tests/requirements/py3.txt
+    aiosmtpd
+    docutils
+    geoip2
+    jinja2
+    numpy
+    pillow
+    pylibmc
+    pymemcache
+    pyyaml
+    pytz
+    redis
+    selenium
+    tblib
+    tzdata
+  ]
+  ++ lib.concatAttrValues finalAttrs.passthru.optional-dependencies;
+
+  preCheck = ''
+    # make sure the installed library gets imported
+    rm -rf django
+
+    # fails to import github_links from docs/_ext/github_links.py
+    rm tests/sphinx/test_github_links.py
+
+    # provide timezone data, works only on linux
+    export TZDIR=${tzdata}/${python.sitePackages}/tzdata/zoneinfo
+
+    export PYTHONPATH=$PWD/docs/_ext:$PYTHONPATH
+  '';
+
+  checkPhase = ''
+    runHook preCheck
+
+    pushd tests
+    ${python.interpreter} runtests.py --settings=test_sqlite --parallel=$NIX_BUILD_CORES
+    popd
+
+    runHook postCheck
+  '';
+
+  __darwinAllowLocalNetworking = true;
+
+  meta = with lib; {
+    changelog = "https://docs.djangoproject.com/en/${lib.versions.majorMinor finalAttrs.version}/releases/${finalAttrs.version}/";
+    description = "High-level Python Web framework that encourages rapid development and clean, pragmatic design";
+    homepage = "https://www.djangoproject.com";
+    license = licenses.bsd3;
+    maintainers = with maintainers; [ hexa ];
+  };
+})
diff --git a/pkgs/top-level/python-packages.nix b/pkgs/top-level/python-packages.nix
index f26aea5146bf..6ab9d797b1bf 100644
--- a/pkgs/top-level/python-packages.nix
+++ b/pkgs/top-level/python-packages.nix
@@ -4956,6 +4956,8 @@ self: super: with self; {
 
   django_6 = callPackage ../development/python-modules/django/6.nix { };
 
+  django_6_0 = callPackage ../development/python-modules/django/6_0.nix { };
+
   djangocms-admin-style = callPackage ../development/python-modules/djangocms-admin-style { };
 
   djangocms-alias = callPackage ../development/python-modules/djangocms-alias { };
