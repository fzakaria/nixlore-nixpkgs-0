From: "David Wolff" <nixpkgs@dav.dev>
To: nixpkgs@nixlore.dev
Subject: [PATCH 2/5] python3Packages.django-select2: init at 8.6.1
Date: Wed, 18 Mar 2026 15:08:34 +0000
Message-ID: <501051.patch.4721e7ea1b5f@nixpkgs.nixlore.dev>
In-Reply-To: <501051@nixpkgs.nixlore.dev>
References: <501051@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/501051/commits/4721e7ea1b5fbbf3023e69023320442d08786fba
X-GitHub-Login: dav-wolff
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 .../python-modules/django-select2/default.nix | 59 +++++++++++++++++++
 pkgs/top-level/python-packages.nix            |  2 +
 2 files changed, 61 insertions(+)
 create mode 100644 pkgs/development/python-modules/django-select2/default.nix

diff --git a/pkgs/development/python-modules/django-select2/default.nix b/pkgs/development/python-modules/django-select2/default.nix
new file mode 100644
index 000000000000..0bbb19a28e31
--- /dev/null
+++ b/pkgs/development/python-modules/django-select2/default.nix
@@ -0,0 +1,59 @@
+{
+  lib,
+  buildPythonPackage,
+  fetchFromGitHub,
+  flit-scm,
+  django,
+  django-appconf,
+  pytestCheckHook,
+  pytest-cov-stub,
+  pytest-django,
+  selenium,
+}:
+buildPythonPackage (finalAttrs: {
+  pname = "django-select2";
+  version = "8.6.1";
+  pyproject = true;
+
+  src = fetchFromGitHub {
+    owner = "codingjoe";
+    repo = "django-select2";
+    tag = finalAttrs.version;
+    hash = "sha256-7TzYcUTsZsXqvYeywwFUBmc/So3/rBVfS6QLRwxK938=";
+  };
+
+  build-system = [ flit-scm ];
+
+  dependencies = [
+    django
+    django-appconf
+  ];
+
+  nativeCheckInputs = [
+    pytestCheckHook
+    pytest-cov-stub
+    pytest-django
+    selenium
+  ];
+
+  preInstallCheck = ''
+    export PYTHONPATH=$PWD:$PYTHONPATH
+    export DJANGO_SETTINGS_MODULE=tests.testapp.settings
+  '';
+
+  pythonImportsCheck = [
+    "django_select2"
+    "django_select2.conf"
+    "django_select2.forms"
+    "django_select2.views"
+    "django_select2.urls"
+  ];
+
+  meta = {
+    description = "Custom autocomplete fields for Django";
+    homepage = "https://github.com/codingjoe/django-select2";
+    changelog = "https://github.com/codingjoe/django-select2/releases/tag/${finalAttrs.src.tag}";
+    license = lib.licenses.mit;
+    maintainers = with lib.maintainers; [ dav-wolff ];
+  };
+})
diff --git a/pkgs/top-level/python-packages.nix b/pkgs/top-level/python-packages.nix
index c82aac46d804..40948e4a0b46 100644
--- a/pkgs/top-level/python-packages.nix
+++ b/pkgs/top-level/python-packages.nix
@@ -4933,6 +4933,8 @@ self: super: with self; {
 
   django-sekizai = callPackage ../development/python-modules/django-sekizai { };
 
+  django-select2 = callPackage ../development/python-modules/django-select2 { };
+
   django-sesame = callPackage ../development/python-modules/django-sesame { };
 
   django-shortuuidfield = callPackage ../development/python-modules/django-shortuuidfield { };
