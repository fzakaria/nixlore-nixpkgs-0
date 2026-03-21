From: "kurogeek" <kurogeek@lmvhaus.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] python3Packages.django-money: init at 3.6.0
Date: Sat, 21 Mar 2026 05:56:18 +0000
Message-ID: <501852.patch.7661b0c0e3e0@nixpkgs.nixlore.dev>
In-Reply-To: <501852@nixpkgs.nixlore.dev>
References: <501852@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/501852/commits/7661b0c0e3e0e294ada48c2c9c44b169ab1f5a6f
X-GitHub-Login: kurogeek
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Co-authored-by: dotlambda <github@dotlambda.de>
---
 .../python-modules/django-money/default.nix   | 57 +++++++++++++++++++
 pkgs/top-level/python-packages.nix            |  2 +
 2 files changed, 59 insertions(+)
 create mode 100644 pkgs/development/python-modules/django-money/default.nix

diff --git a/pkgs/development/python-modules/django-money/default.nix b/pkgs/development/python-modules/django-money/default.nix
new file mode 100644
index 000000000000..f34d7fc17c14
--- /dev/null
+++ b/pkgs/development/python-modules/django-money/default.nix
@@ -0,0 +1,57 @@
+{
+  fetchFromGitHub,
+  buildPythonPackage,
+  setuptools,
+  lib,
+  py-moneyed,
+  django,
+  certifi,
+  pytestCheckHook,
+  pytest-django,
+  pytest-cov-stub,
+}:
+buildPythonPackage (finalAttrs: {
+  pname = "django-money";
+  version = "3.6.0";
+  pyproject = true;
+
+  src = fetchFromGitHub {
+    owner = "django-money";
+    repo = "django-money";
+    tag = finalAttrs.version;
+    hash = "sha256-VxAKTtrbDMRhiLxqjVYt7pLGl0sy9F1iwswP/hxQ01k=";
+  };
+
+  build-system = [ setuptools ];
+
+  dependencies = [
+    django
+    py-moneyed
+  ];
+
+  optional-dependencies = {
+    exchange = [ certifi ];
+  };
+
+  nativeCheckInputs = [
+    pytestCheckHook
+    pytest-django
+    pytest-cov-stub
+  ]
+  ++ lib.concatAttrValues finalAttrs.passthru.optional-dependencies;
+
+  pythonImportsCheck = [ "djmoney" ];
+
+  disabledTests = [
+    # avoid tests which import mixer, an abandoned library
+    "test_mixer_blend"
+  ];
+
+  meta = {
+    description = "Money fields for Django forms and models";
+    homepage = "https://github.com/django-money/django-money";
+    changelog = "https://github.com/django-money/django-money/releases/tag/${finalAttrs.src.tag}";
+    license = lib.licenses.bsd3;
+    maintainers = with lib.maintainers; [ kurogeek ];
+  };
+})
diff --git a/pkgs/top-level/python-packages.nix b/pkgs/top-level/python-packages.nix
index d63ceadbc1cb..8e6ef4f1b37b 100644
--- a/pkgs/top-level/python-packages.nix
+++ b/pkgs/top-level/python-packages.nix
@@ -4276,6 +4276,8 @@ self: super: with self; {
 
   django-modeltranslation = callPackage ../development/python-modules/django-modeltranslation { };
 
+  django-money = callPackage ../development/python-modules/django-money { };
+
   django-mptt = callPackage ../development/python-modules/django-mptt { };
 
   django-multiselectfield = callPackage ../development/python-modules/django-multiselectfield { };
