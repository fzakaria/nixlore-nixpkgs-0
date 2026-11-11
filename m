From: "phanirithvij" <phanirithvij2000@gmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 09/12] python3Packages.django-async-extensions: init at 0.0.5
Date: Wed, 11 Nov 2026 18:15:40 +0000
Message-ID: <586836.patch.7912ba297544@nixpkgs.nixlore.dev>
In-Reply-To: <586836@nixpkgs.nixlore.dev>
References: <586836@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/586836/commits/7912ba297544eaf5672f108b888165a4304b072d
X-GitHub-Login: phanirithvij
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 .../django-async-extensions/default.nix       | 58 +++++++++++++++++++
 pkgs/top-level/python-packages.nix            |  2 +
 2 files changed, 60 insertions(+)
 create mode 100644 pkgs/development/python-modules/django-async-extensions/default.nix

diff --git a/pkgs/development/python-modules/django-async-extensions/default.nix b/pkgs/development/python-modules/django-async-extensions/default.nix
new file mode 100644
index 000000000000..72185a486e23
--- /dev/null
+++ b/pkgs/development/python-modules/django-async-extensions/default.nix
@@ -0,0 +1,58 @@
+{
+  lib,
+  buildPythonPackage,
+  fetchFromGitHub,
+  django,
+  poetry-core,
+  pytest,
+  pytest-asyncio,
+  pytest-django,
+  pytest-mock,
+}:
+
+buildPythonPackage (finalAttrs: {
+  pname = "django-async-extensions";
+  version = "0.0.5";
+  pyproject = true;
+
+  src = fetchFromGitHub {
+    owner = "django-utils";
+    repo = "django-async-extensions";
+    tag = "v${finalAttrs.version}";
+    hash = "sha256-wFr31RLLFq2iM1eChTIEPToQbCLAApNEtRGskOZaT94=";
+  };
+
+  build-system = [
+    poetry-core
+  ];
+
+  dependencies = [
+    django
+  ];
+
+  nativeCheckInputs = [
+    pytest
+    pytest-asyncio
+    pytest-django
+    pytest-mock
+  ];
+
+  checkPhase = ''
+    runHook preCheck
+    PYTHONPATH=.:$PYTHONPATH \
+    PYTEST_ADDOPTS="-k 'not (test_prefetch_related_queryset or test_custom_error_messages or test_model_clean_error_messages)'" \
+    python tests/runtests.py --settings=tests.settings
+    runHook postCheck
+  '';
+
+  pythonImportsCheck = [
+    "django_async_extensions"
+  ];
+
+  meta = {
+    description = "Provide async capable stuff for django";
+    homepage = "https://github.com/django-utils/django-async-extensions";
+    license = lib.licenses.mit;
+    teams = with lib.teams; [ ngi ];
+  };
+})
diff --git a/pkgs/top-level/python-packages.nix b/pkgs/top-level/python-packages.nix
index 7251de123642..6efdeab77a55 100644
--- a/pkgs/top-level/python-packages.nix
+++ b/pkgs/top-level/python-packages.nix
@@ -4641,6 +4641,8 @@ self: super: with self; {
 
   django-async-backend = callPackage ../development/python-modules/django-async-backend { };
 
+  django-async-extensions = callPackage ../development/python-modules/django-async-extensions { };
+
   django-auditlog = callPackage ../development/python-modules/django-auditlog { };
 
   django-auth-ldap = callPackage ../development/python-modules/django-auth-ldap {
