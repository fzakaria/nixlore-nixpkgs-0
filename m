From: "kurogeek" <kurogeek@lmvhaus.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] python3Packages.django-flags: init at 5.2.0
Date: Wed, 18 Mar 2026 10:11:30 +0000
Message-ID: <500984.patch.5bbf25571d5c@nixpkgs.nixlore.dev>
In-Reply-To: <500984@nixpkgs.nixlore.dev>
References: <500984@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/500984/commits/5bbf25571d5c4189e562ceab7423e37ada066b4e
X-GitHub-Login: kurogeek
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Co-authored-by: R. Ryantm <ryantm-bot@ryantm.com>
---
 .../python-modules/django-flags/default.nix   | 52 +++++++++++++++++++
 pkgs/top-level/python-packages.nix            |  2 +
 2 files changed, 54 insertions(+)
 create mode 100644 pkgs/development/python-modules/django-flags/default.nix

diff --git a/pkgs/development/python-modules/django-flags/default.nix b/pkgs/development/python-modules/django-flags/default.nix
new file mode 100644
index 000000000000..e79dfd43e492
--- /dev/null
+++ b/pkgs/development/python-modules/django-flags/default.nix
@@ -0,0 +1,52 @@
+{
+  buildPythonPackage,
+  django,
+  django-debug-toolbar,
+  fetchFromGitHub,
+  jinja2,
+  lib,
+  pytest-django,
+  pytestCheckHook,
+  setuptools-scm,
+}:
+buildPythonPackage (finalAttrs: {
+  pname = "django-flags";
+  version = "5.2.0";
+  pyproject = true;
+
+  src = fetchFromGitHub {
+    owner = "cfpb";
+    repo = "django-flags";
+    tag = finalAttrs.version;
+    hash = "sha256-4UOueNXfDouTqpLpG391zcGHTTJ8GfznYmEl33YKdv8=";
+  };
+
+  build-system = [
+    setuptools-scm
+  ];
+
+  dependencies = [
+    django
+  ];
+
+  preCheck = ''
+    export DJANGO_SETTINGS_MODULE=flags.tests.settings
+  '';
+
+  pythonImportsCheck = [ "flags" ];
+
+  nativeCheckInputs = [
+    django-debug-toolbar
+    jinja2
+    pytest-django
+    pytestCheckHook
+  ];
+
+  meta = {
+    description = "Feature flags for Django projects";
+    homepage = "https://github.com/cfpb/django-flags";
+    changelog = "https://github.com/cfpb/django-flags/releases/tag/${finalAttrs.src.tag}";
+    license = lib.licenses.cc0;
+    maintainers = with lib.maintainers; [ kurogeek ];
+  };
+})
diff --git a/pkgs/top-level/python-packages.nix b/pkgs/top-level/python-packages.nix
index cd681c56e654..2ab9f891dbbc 100644
--- a/pkgs/top-level/python-packages.nix
+++ b/pkgs/top-level/python-packages.nix
@@ -4182,6 +4182,8 @@ self: super: with self; {
 
   django-filter = callPackage ../development/python-modules/django-filter { };
 
+  django-flags = callPackage ../development/python-modules/django-flags { };
+
   django-formset-js-improved =
     callPackage ../development/python-modules/django-formset-js-improved
       { };
