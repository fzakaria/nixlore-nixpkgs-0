From: "phanirithvij" <phanirithvij2000@gmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 07/12] python3Packages.django-simple-math-captcha: init at 2.0.1
Date: Wed, 11 Nov 2026 18:15:38 +0000
Message-ID: <586836.patch.38fce6ed764c@nixpkgs.nixlore.dev>
In-Reply-To: <586836@nixpkgs.nixlore.dev>
References: <586836@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/586836/commits/38fce6ed764cb8addad2d5725b46660f212d84cb
X-GitHub-Login: phanirithvij
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 .../django-simple-math-captcha/default.nix    | 61 +++++++++++++++++++
 pkgs/top-level/python-packages.nix            |  4 ++
 2 files changed, 65 insertions(+)
 create mode 100644 pkgs/development/python-modules/django-simple-math-captcha/default.nix

diff --git a/pkgs/development/python-modules/django-simple-math-captcha/default.nix b/pkgs/development/python-modules/django-simple-math-captcha/default.nix
new file mode 100644
index 000000000000..9721e00b3240
--- /dev/null
+++ b/pkgs/development/python-modules/django-simple-math-captcha/default.nix
@@ -0,0 +1,61 @@
+{
+  lib,
+  buildPythonPackage,
+  django,
+  fetchPypi,
+  setuptools,
+}:
+
+buildPythonPackage (finalAttrs: {
+  pname = "django-simple-math-captcha";
+  version = "2.0.1";
+  pyproject = true;
+
+  src = fetchPypi {
+    inherit (finalAttrs) pname version;
+    hash = "sha256-U2OkdU2tRhsiMkZoAy4IQi3Jpe9hHTWVD9Pakqh9GtM=";
+  };
+
+  build-system = [
+    setuptools
+  ];
+
+  dependencies = [
+    django
+  ];
+
+  checkPhase = ''
+    runHook preCheck
+    python -c "
+    import sys
+    from django.conf import settings
+    from django.core.management import execute_from_command_line
+
+    settings.configure(
+        DATABASES={'default': {'ENGINE': 'django.db.backends.sqlite3', 'NAME': ':memory:'}},
+        INSTALLED_APPS=('simplemathcaptcha', 'test_simplemathcaptcha'),
+        SECRET_KEY='foobar',
+    )
+    execute_from_command_line([
+        'manage.py',
+        'test',
+        'test_simplemathcaptcha.utils_tests',
+        'test_simplemathcaptcha.widget_tests',
+        'test_simplemathcaptcha.field_tests',
+        'test_simplemathcaptcha.form_tests.FormTests.test_form_validation',
+    ])
+    "
+    runHook postCheck
+  '';
+
+  pythonImportsCheck = [
+    "simplemathcaptcha"
+  ];
+
+  meta = {
+    description = "Math field/widget captcha for Django forms";
+    homepage = "https://github.com/alsoicode/django-simple-math-captcha";
+    license = lib.licenses.asl20;
+    teams = with lib.teams; [ ngi ];
+  };
+})
diff --git a/pkgs/top-level/python-packages.nix b/pkgs/top-level/python-packages.nix
index 25632a9527e0..d88f8c131c28 100644
--- a/pkgs/top-level/python-packages.nix
+++ b/pkgs/top-level/python-packages.nix
@@ -4957,6 +4957,10 @@ self: super: with self; {
 
   django-simple-history = callPackage ../development/python-modules/django-simple-history { };
 
+  django-simple-math-captcha =
+    callPackage ../development/python-modules/django-simple-math-captcha
+      { };
+
   django-sites = callPackage ../development/python-modules/django-sites { };
 
   django-soft-delete = callPackage ../development/python-modules/django-soft-delete { };
