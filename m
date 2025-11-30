From: "Martin Weinelt" <hexa@darmstadt.ccc.de>
To: nixpkgs@nixlore.dev
Subject: [PATCH 5/5] python3Packages.django_5_1: remove
Date: Sun, 30 Nov 2025 21:36:20 +0000
Message-ID: <466668.patch.c035f2767b3a@nixpkgs.nixlore.dev>
In-Reply-To: <466668@nixpkgs.nixlore.dev>
References: <466668@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/466668/commits/c035f2767b3a8d21b265517cb4d5668caa35f4c8
X-GitHub-Login: mweinelt
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

EOL in 2025-12 so not supportable throughout the 25.11 release cycle.

Closes: #448536

(cherry picked from commit f07e9f675377365b1c07ec185f3c717b407649b2)
---
 .../development/python-modules/django/5_1.nix | 151 ------------------
 pkgs/top-level/python-aliases.nix             |   3 +-
 pkgs/top-level/python-packages.nix            |   2 -
 3 files changed, 2 insertions(+), 154 deletions(-)
 delete mode 100644 pkgs/development/python-modules/django/5_1.nix

diff --git a/pkgs/development/python-modules/django/5_1.nix b/pkgs/development/python-modules/django/5_1.nix
deleted file mode 100644
index 39f2df19b603..000000000000
--- a/pkgs/development/python-modules/django/5_1.nix
+++ /dev/null
@@ -1,151 +0,0 @@
-{
-  lib,
-  stdenv,
-  buildPythonPackage,
-  fetchFromGitHub,
-  fetchpatch,
-  pythonAtLeast,
-  pythonOlder,
-  replaceVars,
-
-  # build-system
-  setuptools,
-
-  # patched in
-  geos,
-  gdal,
-  withGdal ? false,
-
-  # dependencies
-  asgiref,
-  sqlparse,
-
-  # optional-dependencies
-  argon2-cffi,
-  bcrypt,
-
-  # tests
-  aiosmtpd,
-  docutils,
-  geoip2,
-  jinja2,
-  numpy,
-  pillow,
-  pylibmc,
-  pymemcache,
-  python,
-  pyyaml,
-  pytz,
-  redis,
-  selenium,
-  tblib,
-  tzdata,
-}:
-
-buildPythonPackage rec {
-  pname = "django";
-  version = "5.1.14";
-  pyproject = true;
-
-  disabled = pythonOlder "3.10";
-
-  src = fetchFromGitHub {
-    owner = "django";
-    repo = "django";
-    rev = "refs/tags/${version}";
-    hash = "sha256-zRyI1aSRTyOjRogRj2Kgtr1jMPUTvoGHKypK2vQumhw=";
-  };
-
-  patches = [
-    (replaceVars ./django_5_set_zoneinfo_dir.patch {
-      zoneinfo = tzdata + "/share/zoneinfo";
-    })
-    # prevent tests from messing with our pythonpath
-    ./django_5_tests_pythonpath.patch
-    # disable test that expects timezone issues
-    ./django_5_disable_failing_tests.patch
-
-    # fix filename length limit tests on bcachefs
-    # FIXME: remove in 5.2
-    (fetchpatch {
-      url = "https://github.com/django/django/commit/12f4f95405c7857cbf2f4bf4d0261154aac31676.patch";
-      hash = "sha256-+K20/V8sh036Ox9U7CSPgfxue7f28Sdhr3MsB7erVOk=";
-    })
-  ]
-  ++ lib.optionals withGdal [
-    (replaceVars ./django_5_set_geos_gdal_lib.patch {
-      geos = geos;
-      gdal = gdal;
-      extension = stdenv.hostPlatform.extensions.sharedLibrary;
-    })
-  ];
-
-  postPatch = ''
-    substituteInPlace tests/utils_tests/test_autoreload.py \
-      --replace-fail "/usr/bin/python" "${python.interpreter}"
-  '';
-
-  build-system = [ setuptools ];
-
-  dependencies = [
-    asgiref
-    sqlparse
-  ];
-
-  optional-dependencies = {
-    argon2 = [ argon2-cffi ];
-    bcrypt = [ bcrypt ];
-  };
-
-  nativeCheckInputs = [
-    # tests/requirements/py3.txt
-    aiosmtpd
-    docutils
-    geoip2
-    jinja2
-    numpy
-    pillow
-    pylibmc
-    pymemcache
-    pyyaml
-    pytz
-    redis
-    selenium
-    tblib
-    tzdata
-  ]
-  ++ lib.flatten (lib.attrValues optional-dependencies);
-
-  preCheck = ''
-    # make sure the installed library gets imported
-    rm -rf django
-
-    # fails to import github_links from docs/_ext/github_links.py
-    rm tests/sphinx/test_github_links.py
-
-    # provide timezone data, works only on linux
-    export TZDIR=${tzdata}/${python.sitePackages}/tzdata/zoneinfo
-
-    export PYTHONPATH=$PWD/docs/_ext:$PYTHONPATH
-  '';
-
-  checkPhase = ''
-    runHook preCheck
-
-    pushd tests
-    ${python.interpreter} runtests.py --settings=test_sqlite
-    popd
-
-    runHook postCheck
-  '';
-
-  __darwinAllowLocalNetworking = true;
-
-  meta = with lib; {
-    changelog = "https://docs.djangoproject.com/en/${lib.versions.majorMinor version}/releases/${version}/";
-    description = "High-level Python Web framework that encourages rapid development and clean, pragmatic design";
-    homepage = "https://www.djangoproject.com";
-    license = licenses.bsd3;
-    maintainers = with maintainers; [ hexa ];
-  };
-}
diff --git a/pkgs/top-level/python-aliases.nix b/pkgs/top-level/python-aliases.nix
index 7ac719349803..64583a87d4f2 100644
--- a/pkgs/top-level/python-aliases.nix
+++ b/pkgs/top-level/python-aliases.nix
@@ -114,7 +114,8 @@ mapAliases {
   django-crispy-bootstrap3 = crispy-bootstrap3; # added 2025-06-11
   django-crispy-bootstrap4 = crispy-bootstrap4; # added 2025-06-11
   django-crispy-bootstrap5 = crispy-bootstrap5; # added 2025-06-11
-  django_3 = throw "Django 3 has reached it#s EOL in 2024-04 and has therefore been removed."; # added 2025-01-25
+  django_3 = throw "Django 3 has reached it's EOL in 2024-04 and has therefore been removed."; # added 2025-01-25
+  django_5_1 = throw "Django 5.1 has reached it's EOL in 2025-12 and has therefore been removed."; # added 2025-11-30"
   django_appconf = throw "'django_appconf' has been renamed to/replaced by 'django-appconf'"; # Converted to throw 2025-10-29
   django_classytags = throw "'django_classytags' has been renamed to/replaced by 'django-classy-tags'"; # Converted to throw 2025-10-29
   django_colorful = throw "'django_colorful' has been renamed to/replaced by 'django-colorful'"; # Converted to throw 2025-10-29
diff --git a/pkgs/top-level/python-packages.nix b/pkgs/top-level/python-packages.nix
index 987076f59e07..50012730c120 100644
--- a/pkgs/top-level/python-packages.nix
+++ b/pkgs/top-level/python-packages.nix
@@ -4278,8 +4278,6 @@ self: super: with self; {
 
   django_5 = self.django_5_2;
 
-  django_5_1 = callPackage ../development/python-modules/django/5_1.nix { };
-
   django_5_2 = callPackage ../development/python-modules/django/5_2.nix { };
 
   djangocms-admin-style = callPackage ../development/python-modules/djangocms-admin-style { };
