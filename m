From: "kurogeek" <kurogeek@lmvhaus.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 07/20] python3Packages.django-money: init at 3.5.4
Date: Thu, 08 Jan 2026 09:39:42 +0000
Message-ID: <478011.patch.fb334bd4638c@nixpkgs.nixlore.dev>
In-Reply-To: <478011@nixpkgs.nixlore.dev>
References: <478011@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/478011/commits/fb334bd4638c830998cf2d641846b2157a0b7fd9
X-GitHub-Login: kurogeek
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 .../python-modules/django-money/default.nix   | 55 +++++++++++++++++++
 pkgs/top-level/python-packages.nix            |  2 +
 2 files changed, 57 insertions(+)
 create mode 100644 pkgs/development/python-modules/django-money/default.nix

diff --git a/pkgs/development/python-modules/django-money/default.nix b/pkgs/development/python-modules/django-money/default.nix
new file mode 100644
index 000000000000..0d7492045142
--- /dev/null
+++ b/pkgs/development/python-modules/django-money/default.nix
@@ -0,0 +1,55 @@
+{
+  fetchFromGitHub,
+  buildPythonPackage,
+  setuptools,
+  lib,
+  django,
+  py-moneyed,
+  certifi,
+  pytestCheckHook,
+  pytest-django,
+  pytest-cov,
+  pythonOlder,
+}:
+buildPythonPackage rec {
+  pname = "django-money";
+  version = "3.5.4";
+  pyproject = true;
+
+  src = fetchFromGitHub {
+    owner = "django-money";
+    repo = "django-money";
+    tag = version;
+    hash = "sha256-JqAZaiJ2zCb7Jwvumqi16IrQ6clmcw71WpPzbhE2Fms=";
+  };
+
+  disabled = pythonOlder "3.7";
+
+  dependencies = [
+    django
+    certifi
+    py-moneyed
+  ];
+
+  build-system = [ setuptools ];
+  doCheck = true;
+  nativeCheckInputs = [
+    pytestCheckHook
+    pytest-django
+    pytest-cov
+  ];
+  pythonImportsCheck = [ "djmoney" ];
+
+  # avoid tests which import mixer, an abandoned library
+  disabledTests = [
+    "test_mixer_blend"
+  ];
+
+  meta = with lib; {
+    description = "Money fields for Django forms and models.";
+    homepage = "https://github.com/django-money/django-money";
+    changelog = "https://github.com/django-money/django-money/releases/tag/${version}";
+    license = licenses.bsd3;
+    maintainers = with maintainers; [ kurogeek ];
+  };
+}
diff --git a/pkgs/top-level/python-packages.nix b/pkgs/top-level/python-packages.nix
index 86e420bf73d7..5e3349df144c 100644
--- a/pkgs/top-level/python-packages.nix
+++ b/pkgs/top-level/python-packages.nix
@@ -4256,6 +4256,8 @@ self: super: with self; {
 
   django-modeltranslation = callPackage ../development/python-modules/django-modeltranslation { };
 
+  django-money = callPackage ../development/python-modules/django-money { };
+
   django-mptt = callPackage ../development/python-modules/django-mptt { };
 
   django-multiselectfield = callPackage ../development/python-modules/django-multiselectfield { };
