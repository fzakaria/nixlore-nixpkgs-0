From: "eljamm" <fedi.jamoussi@protonmail.ch>
To: nixpkgs@nixlore.dev
Subject: [PATCH 05/20] python3Package.django-js-error-hook: init at 1.0
Date: Fri, 19 Jun 2026 10:45:18 +0000
Message-ID: <533259.patch.0757d62ef753@nixpkgs.nixlore.dev>
In-Reply-To: <533259@nixpkgs.nixlore.dev>
References: <533259@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/533259/commits/0757d62ef753bf5b03cdc9312fce614f752ea379
X-GitHub-Login: eljamm
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Assisted-by: nix-init
---
 .../django-js-error-hook/default.nix          | 53 +++++++++++++++++++
 pkgs/top-level/python-packages.nix            |  2 +
 2 files changed, 55 insertions(+)
 create mode 100644 pkgs/development/python-modules/django-js-error-hook/default.nix

diff --git a/pkgs/development/python-modules/django-js-error-hook/default.nix b/pkgs/development/python-modules/django-js-error-hook/default.nix
new file mode 100644
index 000000000000..511b61181e83
--- /dev/null
+++ b/pkgs/development/python-modules/django-js-error-hook/default.nix
@@ -0,0 +1,53 @@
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
+}:
+
+buildPythonPackage (finalAttrs: {
+  pname = "django-js-error-hook";
+  version = "1.0";
+  pyproject = true;
+  __structuredAttrs = true;
+
+  src = fetchFromGitHub {
+    owner = "jojax";
+    repo = "django-js-error-hook";
+    tag = finalAttrs.version;
+    hash = "sha256-uUc4UlUmp5czU5awuAK9/eTrNU594T1vXtg0g4g1gDs=";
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
+  pythonImportsCheck = [
+    "django_js_error_hook"
+  ];
+
+  checkPhase = ''
+    runHook preCheck
+
+    python manage.py test --settings=test_settings
+
+    runHook postCheck
+  '';
+
+  meta = {
+    description = "Simple Django app for logging Javascript client side errors";
+    homepage = "https://github.com/jojax/django-js-error-hook";
+    changelog = "https://github.com/jojax/django-js-error-hook/blob/${finalAttrs.src.rev}/CHANGELOG";
+    license = lib.licenses.bsd3;
+    maintainers = with lib.maintainers; [ eljamm ];
+  };
+})
diff --git a/pkgs/top-level/python-packages.nix b/pkgs/top-level/python-packages.nix
index 312f90ae970f..82ded0bdf212 100644
--- a/pkgs/top-level/python-packages.nix
+++ b/pkgs/top-level/python-packages.nix
@@ -4284,6 +4284,8 @@ self: super: with self; {
 
   django-js-asset = callPackage ../development/python-modules/django-js-asset { };
 
+  django-js-error-hook = callPackage ../development/python-modules/django-js-error-hook { };
+
   django-js-reverse = callPackage ../development/python-modules/django-js-reverse { };
 
   django-json-widget = callPackage ../development/python-modules/django-json-widget { };
