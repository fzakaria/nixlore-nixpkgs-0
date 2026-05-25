From: =?utf-8?q?=F0=9D=91=B7=F0=9D=92=89=F0=9D=92=8A=F0=9D=92=8D=F0=9D=92=90?= =?utf-8?q?=F0=9D=92=84=F0=9D=92=82=F0=9D=92=8D=F0=9D=92=9A=F0=9D=92=94?= =?utf-8?q?=F0=9D=92=95?= <regime_skylark.0y@icloud.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 4/8] python3Packages.django-object-actions: init at 5.1.1
Date: Mon, 25 May 2026 02:49:22 +0000
Message-ID: <523852.patch.5f91629ef1da@nixpkgs.nixlore.dev>
In-Reply-To: <523852@nixpkgs.nixlore.dev>
References: <523852@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/523852/commits/5f91629ef1da8a7b09009ae3f6a4222708977f76
X-GitHub-Login: philocalyst
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Co-authored-by: Pyrox <pyrox@pyrox.dev>
---
 .../django-object-actions/default.nix         | 54 +++++++++++++++++++
 pkgs/top-level/python-packages.nix            |  2 +
 2 files changed, 56 insertions(+)
 create mode 100644 pkgs/development/python-modules/django-object-actions/default.nix

diff --git a/pkgs/development/python-modules/django-object-actions/default.nix b/pkgs/development/python-modules/django-object-actions/default.nix
new file mode 100644
index 000000000000..05dd112a2bc8
--- /dev/null
+++ b/pkgs/development/python-modules/django-object-actions/default.nix
@@ -0,0 +1,54 @@
+{
+  lib,
+  buildPythonPackage,
+  fetchFromGitHub,
+  setuptools,
+  pytestCheckHook,
+  django-extensions,
+  factory-boy,
+  dj-database-url,
+  pytest-django,
+}:
+
+buildPythonPackage (finalAttrs: {
+  pname = "django-object-actions";
+  version = "5.1.1";
+  pyproject = true;
+
+  src = fetchFromGitHub {
+    owner = "crccheck";
+    repo = "django-object-actions";
+    tag = "v${finalAttrs.version}";
+    hash = "sha256-13GUnJPtezFFsMhMUCpFjmMRLE6xEa4r1snJVUddJPk=";
+  };
+
+  build-system = [
+    setuptools
+  ];
+
+  nativeCheckInputs = [
+    pytestCheckHook
+    django-extensions
+    pytest-django
+    factory-boy
+    dj-database-url
+  ];
+
+  env.DJANGO_SETTINGS_MODULE = "example_project.settings";
+
+  disabledTests = [
+    # These tests use string-keyed PKs which differ from the default integer PK setup
+    "test_action_on_a_model_with_arbitrary_pk_works"
+    "test_action_on_a_model_with_slash_in_pk_works"
+  ];
+
+  pythonImportsCheck = [ "django_object_actions" ];
+
+  meta = {
+    changelog = "https://github.com/crccheck/django-object-actions/blob/v${finalAttrs.version}/CHANGELOG.md";
+    description = "Django app for easily adding object tools in the Django admin";
+    homepage = "https://github.com/crccheck/django-object-actions";
+    license = lib.licenses.asl20;
+    maintainers = with lib.maintainers; [ philocalyst ];
+  };
+})
diff --git a/pkgs/top-level/python-packages.nix b/pkgs/top-level/python-packages.nix
index bb5c68410b5a..2d88a95b8368 100644
--- a/pkgs/top-level/python-packages.nix
+++ b/pkgs/top-level/python-packages.nix
@@ -4897,6 +4897,8 @@ self: super: with self; {
 
   django-oauth-toolkit_2 = callPackage ../development/python-modules/django-oauth-toolkit/2.nix { };
 
+  django-object-actions = callPackage ../development/python-modules/django-object-actions { };
+
   django-organizations = callPackage ../development/python-modules/django-organizations { };
 
   django-otp = callPackage ../development/python-modules/django-otp { };
