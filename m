From: "MrTipson" <mr@tipson.xyz>
To: nixpkgs@nixlore.dev
Subject: [PATCH 04/14] python3Packages.django-rest-framework: init at 3.16.1
Date: Tue, 17 Feb 2026 11:57:06 +0000
Message-ID: <491371.patch.bc0e2daab418@nixpkgs.nixlore.dev>
In-Reply-To: <491371@nixpkgs.nixlore.dev>
References: <491371@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/491371/commits/bc0e2daab4189dedcb5c81f76b70d04c25ef0296
X-GitHub-Login: MrTipson
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 .../django-rest-framework/default.nix         | 48 +++++++++++++++++++
 pkgs/top-level/python-packages.nix            |  2 +
 2 files changed, 50 insertions(+)
 create mode 100644 pkgs/development/python-modules/django-rest-framework/default.nix

diff --git a/pkgs/development/python-modules/django-rest-framework/default.nix b/pkgs/development/python-modules/django-rest-framework/default.nix
new file mode 100644
index 000000000000..128bea551e8d
--- /dev/null
+++ b/pkgs/development/python-modules/django-rest-framework/default.nix
@@ -0,0 +1,48 @@
+{
+  buildPythonPackage,
+  django,
+  fetchFromGitHub,
+  importlib-metadata,
+  lib,
+  nix-update-script,
+  pytestCheckHook,
+  pytest-cov,
+  pytest-django,
+  pytest-flake8,
+  pytz,
+  setuptools,
+}:
+
+buildPythonPackage rec {
+  pname = "django-rest-framework";
+  version = "3.16.1";
+  pyproject = true;
+
+  src = fetchFromGitHub {
+    owner = "encode";
+    repo = "django-rest-framework";
+    tag = version;
+    hash = "sha256-kjviZFuGt/x0RSc7wwl/+SeYQ5AGuv0e7HMhAmu4IgY=";
+  };
+
+  build-system = [ setuptools ];
+
+  nativeCheckInputs = [
+    django
+    pytest-cov
+    pytest-flake8
+    importlib-metadata
+    pytestCheckHook
+    pytest-django
+    pytz
+  ];
+
+  passthru.updateScript = nix-update-script { };
+
+  meta = {
+    description = "Django REST framework is a powerful and flexible toolkit for building Web APIs";
+    homepage = "https://github.com/encode/django-rest-framework";
+    maintainers = with lib.maintainers; [ mrtipson ];
+    changelog = "https://github.com/encode/django-rest-framework/releases/tag/${src.tag}";
+  };
+}
diff --git a/pkgs/top-level/python-packages.nix b/pkgs/top-level/python-packages.nix
index e0296ed0cc1b..d4e970471bb3 100644
--- a/pkgs/top-level/python-packages.nix
+++ b/pkgs/top-level/python-packages.nix
@@ -4305,6 +4305,8 @@ self: super: with self; {
 
   django-rest-auth = callPackage ../development/python-modules/django-rest-auth { };
 
+  django-rest-framework = callPackage ../development/python-modules/django-rest-framework { };
+
   django-rest-polymorphic = callPackage ../development/python-modules/django-rest-polymorphic { };
 
   django-rest-registration = callPackage ../development/python-modules/django-rest-registration { };
