From: "eljamm" <fedi.jamoussi@protonmail.ch>
To: nixpkgs@nixlore.dev
Subject: [PATCH 04/20] python3Packages.django-avatar: init at 8.0.1
Date: Fri, 19 Jun 2026 10:45:17 +0000
Message-ID: <533259.patch.7dade6335092@nixpkgs.nixlore.dev>
In-Reply-To: <533259@nixpkgs.nixlore.dev>
References: <533259@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/533259/commits/7dade6335092bee9d8c264d2fb8033c0912bae6d
X-GitHub-Login: eljamm
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Assisted-by: nix-init
---
 .../python-modules/django-avatar/default.nix  | 73 +++++++++++++++++++
 pkgs/top-level/python-packages.nix            |  2 +
 2 files changed, 75 insertions(+)
 create mode 100644 pkgs/development/python-modules/django-avatar/default.nix

diff --git a/pkgs/development/python-modules/django-avatar/default.nix b/pkgs/development/python-modules/django-avatar/default.nix
new file mode 100644
index 000000000000..52813be48543
--- /dev/null
+++ b/pkgs/development/python-modules/django-avatar/default.nix
@@ -0,0 +1,73 @@
+{
+  lib,
+  buildPythonPackage,
+  fetchFromGitHub,
+
+  # build-system
+  setuptools,
+  wheel,
+
+  # dependencies
+  django-appconf,
+  dnspython,
+  pillow,
+
+  # tests
+  pytestCheckHook,
+  django,
+  coverage,
+  python-magic,
+}:
+
+buildPythonPackage (finalAttrs: {
+  pname = "django-avatar";
+  version = "8.0.1";
+  pyproject = true;
+  __structuredAttrs = true;
+
+  src = fetchFromGitHub {
+    owner = "jazzband";
+    repo = "django-avatar";
+    tag = "v${finalAttrs.version}";
+    hash = "sha256-g4H3Q1eMWMDskG0FdbnaYAolXKpewncD91xmzV7AJ9s=";
+  };
+
+  build-system = [
+    setuptools
+    wheel
+  ];
+
+  dependencies = [
+    django-appconf
+    dnspython
+    pillow
+  ];
+
+  pythonImportsCheck = [
+    "avatar"
+  ];
+
+  nativeCheckInputs = [
+    coverage
+    django
+    pytestCheckHook
+    python-magic
+  ];
+
+  checkPhase = ''
+    runHook preCheck
+
+    export DJANGO_SETTINGS_MODULE=tests.settings
+    python -m coverage run --source=avatar -m django test tests
+
+    runHook postCheck
+  '';
+
+  meta = {
+    description = "Django app for handling user avatars";
+    homepage = "https://github.com/jazzband/django-avatar";
+    changelog = "https://github.com/jazzband/django-avatar/blob/${finalAttrs.src.rev}/CHANGELOG.rst";
+    license = lib.licenses.bsd3;
+    maintainers = with lib.maintainers; [ eljamm ];
+  };
+})
diff --git a/pkgs/top-level/python-packages.nix b/pkgs/top-level/python-packages.nix
index 7c80948f75b2..312f90ae970f 100644
--- a/pkgs/top-level/python-packages.nix
+++ b/pkgs/top-level/python-packages.nix
@@ -4148,6 +4148,8 @@ self: super: with self; {
 
   django-autoslug = callPackage ../development/python-modules/django-autoslug { };
 
+  django-avatar = callPackage ../development/python-modules/django-avatar { };
+
   django-axes = callPackage ../development/python-modules/django-axes { };
 
   django-bootstrap3 = callPackage ../development/python-modules/django-bootstrap3 { };
