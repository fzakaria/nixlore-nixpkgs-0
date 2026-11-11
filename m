From: "phanirithvij" <phanirithvij2000@gmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 05/12] python3Packages.django-constance: init at 4.5.0
Date: Wed, 11 Nov 2026 18:15:36 +0000
Message-ID: <586836.patch.6f895b73ddbc@nixpkgs.nixlore.dev>
In-Reply-To: <586836@nixpkgs.nixlore.dev>
References: <586836@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/586836/commits/6f895b73ddbc4e1a7b31ded73cacf9a53cea6c6c
X-GitHub-Login: phanirithvij
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 .../django-constance/default.nix              | 58 +++++++++++++++++++
 pkgs/top-level/python-packages.nix            |  2 +
 2 files changed, 60 insertions(+)
 create mode 100644 pkgs/development/python-modules/django-constance/default.nix

diff --git a/pkgs/development/python-modules/django-constance/default.nix b/pkgs/development/python-modules/django-constance/default.nix
new file mode 100644
index 000000000000..9a72bb1ade84
--- /dev/null
+++ b/pkgs/development/python-modules/django-constance/default.nix
@@ -0,0 +1,58 @@
+{
+  lib,
+  buildPythonPackage,
+  fetchFromGitHub,
+  django,
+  pytest-django,
+  pytestCheckHook,
+  redis,
+  setuptools,
+  setuptools-scm,
+}:
+
+buildPythonPackage (finalAttrs: {
+  pname = "django-constance";
+  version = "4.5.0";
+  pyproject = true;
+
+  src = fetchFromGitHub {
+    owner = "jazzband";
+    repo = "django-constance";
+    tag = finalAttrs.version;
+    hash = "sha256-y8Z1cMUhfFxRU5dgDlaTzOS5nP2DOjhrwmCTsV7blyo=";
+  };
+
+  build-system = [
+    setuptools
+    setuptools-scm
+  ];
+
+  dependencies = [
+    django
+  ];
+
+  optional-dependencies = {
+    redis = [
+      redis
+    ];
+  };
+
+  nativeCheckInputs = [
+    pytestCheckHook
+    pytest-django
+    redis
+  ];
+
+  env.DJANGO_SETTINGS_MODULE = "tests.settings";
+
+  pythonImportsCheck = [
+    "constance"
+  ];
+
+  meta = {
+    description = "Dynamic Django settings";
+    homepage = "https://github.com/jazzband/django-constance";
+    license = lib.licenses.bsd3;
+    teams = with lib.teams; [ ngi ];
+  };
+})
diff --git a/pkgs/top-level/python-packages.nix b/pkgs/top-level/python-packages.nix
index 070893f6ec9f..6e1fd57777a0 100644
--- a/pkgs/top-level/python-packages.nix
+++ b/pkgs/top-level/python-packages.nix
@@ -4693,6 +4693,8 @@ self: super: with self; {
 
   django-configurations = callPackage ../development/python-modules/django-configurations { };
 
+  django-constance = callPackage ../development/python-modules/django-constance { };
+
   django-context-decorator = callPackage ../development/python-modules/django-context-decorator { };
 
   django-contrib-comments = callPackage ../development/python-modules/django-contrib-comments { };
