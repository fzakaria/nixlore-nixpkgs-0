From: "Martin Weinelt" <hexa@darmstadt.ccc.de>
To: nixpkgs@nixlore.dev
Subject: [PATCH 047/100] python3Packages.strawberry-graphql-django: rename from strawberry-django
Date: Tue, 14 Jul 2026 15:39:17 +0000
Message-ID: <541843.patch.82fcdfd0ed14@nixpkgs.nixlore.dev>
In-Reply-To: <541843@nixpkgs.nixlore.dev>
References: <541843@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/541843/commits/82fcdfd0ed14f2c7dba379876692bb5b59caccac
X-GitHub-Login: vcunat
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/by-name/ne/netbox_4_4/package.nix        |  2 +-
 pkgs/by-name/ne/netbox_4_5/package.nix        |  2 +-
 .../strawberry-django/default.nix             | 96 -------------------
 .../strawberry-graphql-django/default.nix     | 96 +++++++++++++++++++
 .../rocm-modules/release-attrPaths.json       |  2 +-
 pkgs/top-level/python-aliases.nix             |  1 +
 pkgs/top-level/python-packages.nix            |  4 +-
 7 files changed, 102 insertions(+), 101 deletions(-)
 delete mode 100644 pkgs/development/python-modules/strawberry-django/default.nix
 create mode 100644 pkgs/development/python-modules/strawberry-graphql-django/default.nix

diff --git a/pkgs/by-name/ne/netbox_4_4/package.nix b/pkgs/by-name/ne/netbox_4_4/package.nix
index d96ed7cb01d3..8ee3b56beb30 100644
--- a/pkgs/by-name/ne/netbox_4_4/package.nix
+++ b/pkgs/by-name/ne/netbox_4_4/package.nix
@@ -66,7 +66,7 @@ py.pkgs.buildPythonApplication rec {
         social-auth-app-django
         sorl-thumbnail
         strawberry-graphql
-        strawberry-django
+        strawberry-graphql-django
         svgwrite
         tablib
 
diff --git a/pkgs/by-name/ne/netbox_4_5/package.nix b/pkgs/by-name/ne/netbox_4_5/package.nix
index 879603c19e6a..a5d7a52cf350 100644
--- a/pkgs/by-name/ne/netbox_4_5/package.nix
+++ b/pkgs/by-name/ne/netbox_4_5/package.nix
@@ -73,7 +73,7 @@ py.pkgs.buildPythonApplication rec {
         social-auth-app-django
         sorl-thumbnail
         strawberry-graphql
-        strawberry-django
+        strawberry-graphql-django
         svgwrite
         tablib
 
diff --git a/pkgs/development/python-modules/strawberry-django/default.nix b/pkgs/development/python-modules/strawberry-django/default.nix
deleted file mode 100644
index 15fd5d2b9313..000000000000
--- a/pkgs/development/python-modules/strawberry-django/default.nix
+++ /dev/null
@@ -1,96 +0,0 @@
-{
-  lib,
-  buildPythonPackage,
-  fetchFromGitHub,
-
-  # build-system
-  hatchling,
-
-  # dependencies
-  asgiref,
-  django,
-  strawberry-graphql,
-
-  # optional-dependencies
-  django-debug-toolbar,
-  django-choices-field,
-
-  # check inputs
-  pytestCheckHook,
-  django-guardian,
-  django-model-utils,
-  django-mptt,
-  django-polymorphic,
-  django-tree-queries,
-  factory-boy,
-  pillow,
-  psycopg2,
-  pytest-asyncio,
-  pytest-cov-stub,
-  pytest-django,
-  pytest-mock,
-  pytest-snapshot,
-}:
-
-buildPythonPackage rec {
-  pname = "strawberry-django";
-  version = "0.86.0";
-  pyproject = true;
-
-  src = fetchFromGitHub {
-    owner = "strawberry-graphql";
-    repo = "strawberry-django";
-    tag = version;
-    hash = "sha256-pWhYJsfUxfK8FH9jSPWhd2P89AVYM5Z3wA2OlU6XLRo=";
-  };
-
-  postPatch = ''
-    # django.core.exceptions.ImproperlyConfigured: You're using the staticfiles app without having set the required STATIC_URL setting.
-    echo 'STATIC_URL = "static/"' >> tests/django_settings.py
-  '';
-
-  build-system = [
-    hatchling
-  ];
-
-  dependencies = [
-    django
-    asgiref
-    strawberry-graphql
-  ];
-
-  optional-dependencies = {
-    debug-toolbar = [ django-debug-toolbar ];
-    enum = [ django-choices-field ];
-  };
-
-  nativeCheckInputs = [
-    pytestCheckHook
-
-    django-guardian
-    django-model-utils
-    django-mptt
-    django-polymorphic
-    django-tree-queries
-    factory-boy
-    pillow
-    psycopg2
-    pytest-asyncio
-    pytest-cov-stub
-    pytest-django
-    pytest-mock
-    pytest-snapshot
-  ]
-  ++ optional-dependencies.debug-toolbar
-  ++ optional-dependencies.enum;
-
-  pythonImportsCheck = [ "strawberry_django" ];
-
-  meta = {
-    description = "Strawberry GraphQL Django extension";
-    homepage = "https://github.com/strawberry-graphql/strawberry-django";
-    changelog = "https://github.com/strawberry-graphql/strawberry-django/blob/${src.tag}/CHANGELOG.md";
-    license = lib.licenses.mit;
-    maintainers = with lib.maintainers; [ minijackson ];
-  };
-}
diff --git a/pkgs/development/python-modules/strawberry-graphql-django/default.nix b/pkgs/development/python-modules/strawberry-graphql-django/default.nix
new file mode 100644
index 000000000000..04a0776e3108
--- /dev/null
+++ b/pkgs/development/python-modules/strawberry-graphql-django/default.nix
@@ -0,0 +1,96 @@
+{
+  lib,
+  buildPythonPackage,
+  fetchFromGitHub,
+
+  # build-system
+  hatchling,
+
+  # dependencies
+  asgiref,
+  django,
+  strawberry-graphql,
+
+  # optional-dependencies
+  django-debug-toolbar,
+  django-choices-field,
+
+  # check inputs
+  pytestCheckHook,
+  django-guardian,
+  django-model-utils,
+  django-mptt,
+  django-polymorphic,
+  django-tree-queries,
+  factory-boy,
+  pillow,
+  psycopg2,
+  pytest-asyncio,
+  pytest-cov-stub,
+  pytest-django,
+  pytest-mock,
+  pytest-snapshot,
+}:
+
+buildPythonPackage rec {
+  pname = "strawberry-graphql-django";
+  version = "0.86.0";
+  pyproject = true;
+
+  src = fetchFromGitHub {
+    owner = "strawberry-graphql";
+    repo = "strawberry-django";
+    tag = version;
+    hash = "sha256-pWhYJsfUxfK8FH9jSPWhd2P89AVYM5Z3wA2OlU6XLRo=";
+  };
+
+  postPatch = ''
+    # django.core.exceptions.ImproperlyConfigured: You're using the staticfiles app without having set the required STATIC_URL setting.
+    echo 'STATIC_URL = "static/"' >> tests/django_settings.py
+  '';
+
+  build-system = [
+    hatchling
+  ];
+
+  dependencies = [
+    django
+    asgiref
+    strawberry-graphql
+  ];
+
+  optional-dependencies = {
+    debug-toolbar = [ django-debug-toolbar ];
+    enum = [ django-choices-field ];
+  };
+
+  nativeCheckInputs = [
+    pytestCheckHook
+
+    django-guardian
+    django-model-utils
+    django-mptt
+    django-polymorphic
+    django-tree-queries
+    factory-boy
+    pillow
+    psycopg2
+    pytest-asyncio
+    pytest-cov-stub
+    pytest-django
+    pytest-mock
+    pytest-snapshot
+  ]
+  ++ optional-dependencies.debug-toolbar
+  ++ optional-dependencies.enum;
+
+  pythonImportsCheck = [ "strawberry_django" ];
+
+  meta = {
+    description = "Strawberry GraphQL Django extension";
+    homepage = "https://github.com/strawberry-graphql/strawberry-django";
+    changelog = "https://github.com/strawberry-graphql/strawberry-django/blob/${src.tag}/CHANGELOG.md";
+    license = lib.licenses.mit;
+    maintainers = with lib.maintainers; [ minijackson ];
+  };
+}
diff --git a/pkgs/development/rocm-modules/release-attrPaths.json b/pkgs/development/rocm-modules/release-attrPaths.json
index e57aa6df25b8..f86ebf24603d 100644
--- a/pkgs/development/rocm-modules/release-attrPaths.json
+++ b/pkgs/development/rocm-modules/release-attrPaths.json
@@ -519,7 +519,7 @@
     "python3Packages.stable-baselines3",
     "python3Packages.stanza",
     "python3Packages.staticvectors",
-    "python3Packages.strawberry-django",
+    "python3Packages.strawberry-graphql-django",
     "python3Packages.strawberry-graphql",
     "python3Packages.stytra",
     "python3Packages.syne-tune",
diff --git a/pkgs/top-level/python-aliases.nix b/pkgs/top-level/python-aliases.nix
index 64a5f7b50f98..b104bfdb571b 100644
--- a/pkgs/top-level/python-aliases.nix
+++ b/pkgs/top-level/python-aliases.nix
@@ -632,6 +632,7 @@ mapAliases {
   sqlalchemy-views = throw "'sqlalchemy-views' has been removed as it was broken and unmaintained upstream"; # Added 2025-11-09
   sqlalchemy_migrate = throw "'sqlalchemy_migrate' has been renamed to/replaced by 'sqlalchemy-migrate'"; # Converted to throw 2025-10-29
   steamship = throw "'steamship' has been removed because it is broken and unmaintained upstream"; # Added 2026-05-06
+  strawberry-django = strawberry-graphql-django; # Added 2026-07-14
   subunit2sql = throw "subunit2sql has been removed because it has been marked as broken since at least November 2024."; # Added 2025-10-04
   subunit = python-subunit; # added 2026-06-21
   supafunc = throw "'supafunc' has been replaced by 'supabase-functions'"; # Added 2026-03-08
diff --git a/pkgs/top-level/python-packages.nix b/pkgs/top-level/python-packages.nix
index ccd8dd0347f2..8de0ece622aa 100644
--- a/pkgs/top-level/python-packages.nix
+++ b/pkgs/top-level/python-packages.nix
@@ -19575,10 +19575,10 @@ self: super: with self; {
 
   stravaweblib = callPackage ../development/python-modules/stravaweblib { };
 
-  strawberry-django = callPackage ../development/python-modules/strawberry-django { };
-
   strawberry-graphql = callPackage ../development/python-modules/strawberry-graphql { };
 
+  strawberry-graphql-django = callPackage ../development/python-modules/strawberry-graphql-django { };
+
   strct = callPackage ../development/python-modules/strct { };
 
   streamcontroller-plugin-tools =
