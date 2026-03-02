From: "Martin Weinelt" <hexa@darmstadt.ccc.de>
To: nixpkgs@nixlore.dev
Subject: [PATCH 3/4] python3Packages.modelsearch: rename from django-modelsearch
Date: Mon, 02 Mar 2026 13:59:27 +0000
Message-ID: <495843.patch.9e592427c392@nixpkgs.nixlore.dev>
In-Reply-To: <495843@nixpkgs.nixlore.dev>
References: <495843@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/495843/commits/9e592427c39251c95360bf3694632a5de31e24e6
X-GitHub-Login: mweinelt
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 .../django-modelsearch/default.nix            | 66 -------------------
 .../python-modules/modelsearch/default.nix    | 66 +++++++++++++++++++
 .../python-modules/wagtail/default.nix        |  4 +-
 pkgs/top-level/python-aliases.nix             |  1 +
 pkgs/top-level/python-packages.nix            |  4 +-
 5 files changed, 71 insertions(+), 70 deletions(-)
 delete mode 100644 pkgs/development/python-modules/django-modelsearch/default.nix
 create mode 100644 pkgs/development/python-modules/modelsearch/default.nix

diff --git a/pkgs/development/python-modules/django-modelsearch/default.nix b/pkgs/development/python-modules/django-modelsearch/default.nix
deleted file mode 100644
index 142199c417d3..000000000000
--- a/pkgs/development/python-modules/django-modelsearch/default.nix
+++ /dev/null
@@ -1,66 +0,0 @@
-{
-  lib,
-  buildPythonPackage,
-  fetchFromGitHub,
-
-  # build-system
-  setuptools,
-
-  # dependencies
-  django,
-  django-tasks,
-
-  # tests
-  django-modelcluster,
-  django-taggit,
-  dj-database-url,
-  psycopg,
-  pytestCheckHook,
-  pytest-django,
-}:
-
-buildPythonPackage (finalAttrs: {
-  pname = "modelsearch";
-  version = "1.2.0";
-  pyproject = true;
-
-  src = fetchFromGitHub {
-    owner = "wagtail";
-    repo = "django-modelsearch";
-    tag = "v${finalAttrs.version}";
-    hash = "sha256-zmurjjiJO6A/9XuGsGQcBWRX4NW9xVCFkCVRUk0Ziro=";
-  };
-
-  build-system = [
-    setuptools
-  ];
-
-  dependencies = [
-    django
-    django-tasks
-  ];
-
-  pythonImportsCheck = [ "modelsearch" ];
-
-  nativeCheckInputs = [
-    dj-database-url
-    psycopg
-    django-modelcluster
-    django-taggit
-    pytest-django
-    pytestCheckHook
-  ];
-
-  preCheck = ''
-    export DJANGO_SETTINGS_MODULE=modelsearch.test.settings
-    export SEARCH_BACKEND=db
-  '';
-
-  meta = {
-    description = "Index Django Models with Elasticsearch or OpenSearch and query them with the ORM";
-    homepage = "https://github.com/wagtail/django-modelsearch";
-    changelog = "https://github.com/wagtail/django-modelsearch/releases/tag/${finalAttrs.src.tag}";
-    license = lib.licenses.bsd3;
-    maintainers = with lib.maintainers; [ GaetanLepage ];
-  };
-})
diff --git a/pkgs/development/python-modules/modelsearch/default.nix b/pkgs/development/python-modules/modelsearch/default.nix
new file mode 100644
index 000000000000..142199c417d3
--- /dev/null
+++ b/pkgs/development/python-modules/modelsearch/default.nix
@@ -0,0 +1,66 @@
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
+  django-modelcluster,
+  django-taggit,
+  dj-database-url,
+  psycopg,
+  pytestCheckHook,
+  pytest-django,
+}:
+
+buildPythonPackage (finalAttrs: {
+  pname = "modelsearch";
+  version = "1.2.0";
+  pyproject = true;
+
+  src = fetchFromGitHub {
+    owner = "wagtail";
+    repo = "django-modelsearch";
+    tag = "v${finalAttrs.version}";
+    hash = "sha256-zmurjjiJO6A/9XuGsGQcBWRX4NW9xVCFkCVRUk0Ziro=";
+  };
+
+  build-system = [
+    setuptools
+  ];
+
+  dependencies = [
+    django
+    django-tasks
+  ];
+
+  pythonImportsCheck = [ "modelsearch" ];
+
+  nativeCheckInputs = [
+    dj-database-url
+    psycopg
+    django-modelcluster
+    django-taggit
+    pytest-django
+    pytestCheckHook
+  ];
+
+  preCheck = ''
+    export DJANGO_SETTINGS_MODULE=modelsearch.test.settings
+    export SEARCH_BACKEND=db
+  '';
+
+  meta = {
+    description = "Index Django Models with Elasticsearch or OpenSearch and query them with the ORM";
+    homepage = "https://github.com/wagtail/django-modelsearch";
+    changelog = "https://github.com/wagtail/django-modelsearch/releases/tag/${finalAttrs.src.tag}";
+    license = lib.licenses.bsd3;
+    maintainers = with lib.maintainers; [ GaetanLepage ];
+  };
+})
diff --git a/pkgs/development/python-modules/wagtail/default.nix b/pkgs/development/python-modules/wagtail/default.nix
index d8ff1eb6e4c6..4fdbdcc0c803 100644
--- a/pkgs/development/python-modules/wagtail/default.nix
+++ b/pkgs/development/python-modules/wagtail/default.nix
@@ -17,13 +17,13 @@
   django,
   django-filter,
   django-modelcluster,
-  django-modelsearch,
   django-taggit,
   django-tasks,
   django-treebeard,
   djangorestframework,
   draftjs-exporter,
   laces,
+  modelsearch,
   openpyxl,
   permissionedforms,
   pillow,
@@ -78,13 +78,13 @@ buildPythonPackage (finalAttrs: {
     django
     django-filter
     django-modelcluster
-    django-modelsearch
     django-taggit
     django-tasks
     django-treebeard
     djangorestframework
     draftjs-exporter
     laces
+    modelsearch
     openpyxl
     permissionedforms
     pillow
diff --git a/pkgs/top-level/python-aliases.nix b/pkgs/top-level/python-aliases.nix
index 808e04e22d49..6f66261976e6 100644
--- a/pkgs/top-level/python-aliases.nix
+++ b/pkgs/top-level/python-aliases.nix
@@ -146,6 +146,7 @@ mapAliases {
   django-crispy-bootstrap3 = crispy-bootstrap3; # added 2025-06-11
   django-crispy-bootstrap4 = crispy-bootstrap4; # added 2025-06-11
   django-crispy-bootstrap5 = crispy-bootstrap5; # added 2025-06-11
+  django-modelsearch = modelsearch; # added 2026-03-02
   django_3 = throw "Django 3 has reached it's EOL in 2024-04 and has therefore been removed."; # added 2025-01-25
   django_5_1 = throw "Django 5.1 has reached it's EOL in 2025-12 and has therefore been removed."; # added 2025-11-30"
   django_5_2 = django_5; # added 2026-01-18
diff --git a/pkgs/top-level/python-packages.nix b/pkgs/top-level/python-packages.nix
index 8e27fb27d8d6..00c9ebb71edb 100644
--- a/pkgs/top-level/python-packages.nix
+++ b/pkgs/top-level/python-packages.nix
@@ -4256,8 +4256,6 @@ self: super: with self; {
 
   django-modelcluster = callPackage ../development/python-modules/django-modelcluster { };
 
-  django-modelsearch = callPackage ../development/python-modules/django-modelsearch { };
-
   django-modeltranslation = callPackage ../development/python-modules/django-modeltranslation { };
 
   django-mptt = callPackage ../development/python-modules/django-mptt { };
@@ -10068,6 +10066,8 @@ self: super: with self; {
 
   modelscope = callPackage ../development/python-modules/modelscope { };
 
+  modelsearch = callPackage ../development/python-modules/modelsearch { };
+
   modern-colorthief = callPackage ../development/python-modules/modern-colorthief { };
 
   moderngl = callPackage ../development/python-modules/moderngl { };
