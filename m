From: "DarshanCode2005" <darshanthakaregsoc2023@gmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 2/2] python3packages/django-rest-knox: init at 5.1.0
Date: Tue, 14 Jul 2026 08:41:25 +0000
Message-ID: <541733.patch.9b9c984417a6@nixpkgs.nixlore.dev>
In-Reply-To: <541733@nixpkgs.nixlore.dev>
References: <541733@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/541733/commits/9b9c984417a6385f75247b646cee145103b7cf2a
X-GitHub-Login: DarshanCode2005
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 .../django-rest-knox/default.nix              | 52 +++++++++++++++++++
 pkgs/top-level/python-packages.nix            |  2 +
 2 files changed, 54 insertions(+)
 create mode 100644 pkgs/development/python-modules/django-rest-knox/default.nix

diff --git a/pkgs/development/python-modules/django-rest-knox/default.nix b/pkgs/development/python-modules/django-rest-knox/default.nix
new file mode 100644
index 000000000000..3c2caa0a1f30
--- /dev/null
+++ b/pkgs/development/python-modules/django-rest-knox/default.nix
@@ -0,0 +1,52 @@
+{
+  lib,
+  buildPythonPackage,
+  fetchFromGitHub,
+  setuptools,
+  django,
+  djangorestframework,
+  freezegun,
+  pytest-django,
+  pytestCheckHook,
+}:
+
+buildPythonPackage (finalAttrs: {
+  pname = "django-rest-knox";
+  version = "5.1.0";
+  pyproject = true;
+  __structuredAttrs = true;
+
+  src = fetchFromGitHub {
+    owner = "jazzband";
+    repo = "django-rest-knox";
+    tag = finalAttrs.version;
+    hash = "sha256-YK2dD2QAnrgDqWy506afRnEbnla4VT8RFV4Rg0BRjEY=";
+  };
+
+  build-system = [ setuptools ];
+
+  dependencies = [
+    django
+    djangorestframework
+  ];
+
+  nativeCheckInputs = [
+    freezegun
+    pytest-django
+    pytestCheckHook
+  ];
+
+  preCheck = ''
+    export DJANGO_SETTINGS_MODULE=knox_project.settings
+  '';
+
+  pythonImportsCheck = [ "knox" ];
+
+  meta = {
+    description = "Authentication module for Django REST Framework";
+    homepage = "https://github.com/jazzband/django-rest-knox";
+    changelog = "https://github.com/jazzband/django-rest-knox/blob/${finalAttrs.version}/CHANGELOG.md";
+    license = lib.licenses.mit;
+    maintainers = with lib.maintainers; [ darshancode2005 ];
+  };
+})
diff --git a/pkgs/top-level/python-packages.nix b/pkgs/top-level/python-packages.nix
index a9226a4d81e9..a1ad7c034301 100644
--- a/pkgs/top-level/python-packages.nix
+++ b/pkgs/top-level/python-packages.nix
@@ -4756,6 +4756,8 @@ self: super: with self; {
 
   django-rest-auth = callPackage ../development/python-modules/django-rest-auth { };
 
+  django-rest-knox = callPackage ../development/python-modules/django-rest-knox { };
+
   django-rest-polymorphic = callPackage ../development/python-modules/django-rest-polymorphic { };
 
   django-rest-registration = callPackage ../development/python-modules/django-rest-registration { };
