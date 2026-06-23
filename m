From: =?utf-8?q?Sandro_J=C3=A4ckel?= <sandro.jaeckel@gmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 4/7] python3Packages.django-htmlmin: init at 0.11.0
Date: Tue, 23 Jun 2026 17:16:49 +0000
Message-ID: <534671.patch.7023d383688e@nixpkgs.nixlore.dev>
In-Reply-To: <534671@nixpkgs.nixlore.dev>
References: <534671@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/534671/commits/7023d383688e36270454247786fbb0e792371557
X-GitHub-Login: SuperSandro2000
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 .../python-modules/django-htmlmin/default.nix | 63 +++++++++++++++++++
 pkgs/top-level/python-packages.nix            |  2 +
 2 files changed, 65 insertions(+)
 create mode 100644 pkgs/development/python-modules/django-htmlmin/default.nix

diff --git a/pkgs/development/python-modules/django-htmlmin/default.nix b/pkgs/development/python-modules/django-htmlmin/default.nix
new file mode 100644
index 000000000000..0e47505fe2cd
--- /dev/null
+++ b/pkgs/development/python-modules/django-htmlmin/default.nix
@@ -0,0 +1,63 @@
+{
+  lib,
+  argparse,
+  beautifulsoup4,
+  buildPythonPackage,
+  django,
+  fetchFromGitHub,
+  html5lib,
+  pytest-django,
+  pytestCheckHook,
+  setuptools,
+  six,
+}:
+
+buildPythonPackage rec {
+  pname = "django-htmlmin";
+  version = "0.11.0";
+  pyproject = true;
+
+  src = fetchFromGitHub {
+    owner = "cobrateam";
+    repo = "django-htmlmin";
+    tag = version;
+    hash = "sha256-1HtTIvB3UKFW/w5fomcRbOwLFAYVKe8Bpfjhqkbdx6M=";
+  };
+
+  postPatch = ''
+    substituteInPlace htmlmin/tests/pico_django.py \
+      --replace-fail "from django.conf.urls import url" "from django.urls import re_path as url"
+
+    substituteInPlace htmlmin/tests/test_decorator.py \
+      --replace-fail "assertEquals" "assertEqual"
+  '';
+
+  build-system = [ setuptools ];
+
+  dependencies = [
+    argparse
+    django
+    beautifulsoup4
+    html5lib
+    six
+  ];
+
+  nativeCheckInputs = [
+    pytest-django
+    pytestCheckHook
+  ];
+
+  env = {
+    DJANGO_SETTINGS_MODULE = "htmlmin.tests.mock_settings";
+  };
+
+  pythonImportsCheck = [ "htmlmin" ];
+
+  meta = {
+    description = "HTML minifier for Python frameworks";
+    homepage = "https://github.com/cobrateam/django-htmlmin/";
+    changelog = "https://github.com/cobrateam/django-htmlmin/tag/${src.tag}";
+    license = lib.licenses.bsd2;
+    maintainers = with lib.maintainers; [ SuperSandro2000 ];
+  };
+}
diff --git a/pkgs/top-level/python-packages.nix b/pkgs/top-level/python-packages.nix
index ee34bb10072e..0222435d31fe 100644
--- a/pkgs/top-level/python-packages.nix
+++ b/pkgs/top-level/python-packages.nix
@@ -4270,6 +4270,8 @@ self: super: with self; {
 
   django-hijack = callPackage ../development/python-modules/django-hijack { };
 
+  django-htmlmin = callPackage ../development/python-modules/django-htmlmin { };
+
   django-htmx = callPackage ../development/python-modules/django-htmx { };
 
   django-i18nfield = callPackage ../development/python-modules/django-i18nfield { };
