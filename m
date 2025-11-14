From: "Gaetan Lepage" <gaetan@glepage.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 2/5] python3Packages.django-modelsearch: init at 1.1.1
Date: Fri, 14 Nov 2025 09:32:09 +0000
Message-ID: <461519.patch.92ea220f1747@nixpkgs.nixlore.dev>
In-Reply-To: <461519@nixpkgs.nixlore.dev>
References: <461519@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/461519/commits/92ea220f1747c23729bcaf3c0def42094a0a4e8d
X-GitHub-Login: GaetanLepage
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 .../django-modelsearch/default.nix            | 54 +++++++++++++++++++
 pkgs/top-level/python-packages.nix            |  2 +
 2 files changed, 56 insertions(+)
 create mode 100644 pkgs/development/python-modules/django-modelsearch/default.nix

diff --git a/pkgs/development/python-modules/django-modelsearch/default.nix b/pkgs/development/python-modules/django-modelsearch/default.nix
new file mode 100644
index 000000000000..73fd60e8d7be
--- /dev/null
+++ b/pkgs/development/python-modules/django-modelsearch/default.nix
@@ -0,0 +1,54 @@
+{
+  lib,
+  buildPythonPackage,
+  fetchFromGitHub,
+
+  # build-system
+  setuptools,
+
+  # dependencies
+  django,
+  django-tasks,
+
+  # tests
+  pytest-django,
+  pytestCheckHook,
+  django-modelcluster,
+}:
+
+buildPythonPackage rec {
+  pname = "modelsearch";
+  version = "1.1.1";
+  pyproject = true;
+
+  src = fetchFromGitHub {
+    owner = "wagtail";
+    repo = "django-modelsearch";
+    tag = "v${version}";
+    hash = "sha256-tjwVepI9mdrMbTtxfe6yNUrSHWKndGxv2lJ8AfyNcr0=";
+  };
+
+  build-system = [
+    setuptools
+  ];
+
+  dependencies = [
+    django
+    django-modelcluster
+    django-tasks
+  ];
+
+  pythonImportsCheck = [ "modelsearch" ];
+
+  # django.core.exceptions.ImproperlyConfigured: Requested setting INSTALLED_APPS, but settings are not configured.
+  # You must either define the environment variable DJANGO_SETTINGS_MODULE or call settings.configure() before accessing settings.
+  doCheck = false;
+
+  meta = {
+    description = "Index Django Models with Elasticsearch or OpenSearch and query them with the ORM";
+    homepage = "https://github.com/wagtail/django-modelsearch";
+    changelog = "https://github.com/wagtail/django-modelsearch/releases/tag/${src.tag}";
+    license = lib.licenses.bsd3;
+    maintainers = with lib.maintainers; [ GaetanLepage ];
+  };
+}
diff --git a/pkgs/top-level/python-packages.nix b/pkgs/top-level/python-packages.nix
index eb82560f6b42..87861798cafb 100644
--- a/pkgs/top-level/python-packages.nix
+++ b/pkgs/top-level/python-packages.nix
@@ -4083,6 +4083,8 @@ self: super: with self; {
 
   django-modelcluster = callPackage ../development/python-modules/django-modelcluster { };
 
+  django-modelsearch = callPackage ../development/python-modules/django-modelsearch { };
+
   django-modeltranslation = callPackage ../development/python-modules/django-modeltranslation { };
 
   django-mptt = callPackage ../development/python-modules/django-mptt { };
