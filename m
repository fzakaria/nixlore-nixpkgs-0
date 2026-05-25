From: =?utf-8?q?=F0=9D=91=B7=F0=9D=92=89=F0=9D=92=8A=F0=9D=92=8D=F0=9D=92=90?= =?utf-8?q?=F0=9D=92=84=F0=9D=92=82=F0=9D=92=8D=F0=9D=92=9A=F0=9D=92=94?= =?utf-8?q?=F0=9D=92=95?= <regime_skylark.0y@icloud.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 5/8] python3Packages.django-{settings-holder,signal-webhooks}: init
Date: Mon, 25 May 2026 02:49:23 +0000
Message-ID: <523852.patch.e5c18b12f770@nixpkgs.nixlore.dev>
In-Reply-To: <523852@nixpkgs.nixlore.dev>
References: <523852@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/523852/commits/e5c18b12f77019b8b27861d01bc3c42e73475517
X-GitHub-Login: philocalyst
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Co-authored-by: Pyrox <pyrox@pyrox.dev>
---
 .../django-settings-holder/default.nix        | 44 +++++++++++++
 .../django-signal-webhooks/default.nix        | 66 +++++++++++++++++++
 pkgs/top-level/python-packages.nix            |  4 ++
 3 files changed, 114 insertions(+)
 create mode 100644 pkgs/development/python-modules/django-settings-holder/default.nix
 create mode 100644 pkgs/development/python-modules/django-signal-webhooks/default.nix

diff --git a/pkgs/development/python-modules/django-settings-holder/default.nix b/pkgs/development/python-modules/django-settings-holder/default.nix
new file mode 100644
index 000000000000..b2574bf204fc
--- /dev/null
+++ b/pkgs/development/python-modules/django-settings-holder/default.nix
@@ -0,0 +1,44 @@
+{
+  lib,
+  buildPythonPackage,
+  fetchFromGitHub,
+  poetry-core,
+  django,
+  pytestCheckHook,
+  pytest-django,
+  freezegun,
+}:
+
+buildPythonPackage (finalAttrs: {
+  pname = "django-settings-holder";
+  version = "0.3.0";
+  pyproject = true;
+
+  src = fetchFromGitHub {
+    owner = "MrThearMan";
+    repo = "django-settings-holder";
+    tag = "v${finalAttrs.version}";
+    hash = "sha256-tB9V7kVIO7YeaXFfjaUF3YpTRLs/co+lsU/Q9W33v8o=";
+  };
+
+  build-system = [
+    poetry-core
+  ];
+
+  nativeCheckInputs = [
+    pytestCheckHook
+    django
+    pytest-django
+    freezegun
+  ];
+
+  pythonImportsCheck = [ "settings_holder" ];
+
+  meta = {
+    changelog = "https://github.com/MrThearMan/django-settings-holder/releases/tag/v${finalAttrs.version}";
+    description = "Object that allows settings to be accessed with attributes";
+    homepage = "https://github.com/MrThearMan/django-settings-holder";
+    license = lib.licenses.mit;
+    maintainers = with lib.maintainers; [ philocalyst ];
+  };
+})
diff --git a/pkgs/development/python-modules/django-signal-webhooks/default.nix b/pkgs/development/python-modules/django-signal-webhooks/default.nix
new file mode 100644
index 000000000000..214ad3614ea3
--- /dev/null
+++ b/pkgs/development/python-modules/django-signal-webhooks/default.nix
@@ -0,0 +1,66 @@
+{
+  lib,
+  buildPythonPackage,
+  fetchFromGitHub,
+  poetry-core,
+  django,
+  asgiref,
+  httpx,
+  cryptography,
+  django-settings-holder,
+  pytestCheckHook,
+  pytest-django,
+  freezegun,
+  djangorestframework,
+}:
+
+buildPythonPackage (finalAttrs: {
+  pname = "django-signal-webhooks";
+  version = "0.3.1";
+  pyproject = true;
+
+  src = fetchFromGitHub {
+    owner = "MrThearMan";
+    repo = "django-signal-webhooks";
+    tag = "v${finalAttrs.version}";
+    hash = "sha256-hCp9ELv6xbbolOjMu1l45dtUzFl3PEbcHvVV6eGylRI=";
+  };
+
+  build-system = [
+    poetry-core
+  ];
+
+  dependencies = [
+    asgiref
+    cryptography
+    django
+    django-settings-holder
+    httpx
+  ];
+
+  nativeCheckInputs = [
+    pytestCheckHook
+    pytest-django
+    freezegun
+    djangorestframework
+  ];
+
+  disabledTests = [
+    # These tests require a live network endpoint to succeed
+    "test_webhook__single_webhook__sending_timeout"
+    "test_webhook__multiple_webhooks__sending_timeout"
+    "test_webhook_e2e__single_webhook__timeout"
+    "test_webhook_e2e__single_webhook__ngrok"
+    "test_webhook_api__exists"
+    # TypeError: 'str' object is not callable
+    "test_webhook__custom_setup"
+  ];
+
+  meta = {
+    changelog = "https://github.com/MrThearMan/django-signal-webhooks/releases/tag/v${finalAttrs.version}";
+    description = "Add webhooks to Django using signals";
+    homepage = "https://github.com/MrThearMan/django-signal-webhooks";
+    license = lib.licenses.mit;
+    maintainers = with lib.maintainers; [ philocalyst ];
+  };
+})
diff --git a/pkgs/top-level/python-packages.nix b/pkgs/top-level/python-packages.nix
index 2d88a95b8368..34865296f4e5 100644
--- a/pkgs/top-level/python-packages.nix
+++ b/pkgs/top-level/python-packages.nix
@@ -4991,8 +4991,12 @@ self: super: with self; {
 
   django-sesame = callPackage ../development/python-modules/django-sesame { };
 
+  django-settings-holder = callPackage ../development/python-modules/django-settings-holder { };
+
   django-shortuuidfield = callPackage ../development/python-modules/django-shortuuidfield { };
 
+  django-signal-webhooks = callPackage ../development/python-modules/django-signal-webhooks { };
+
   django-silk = callPackage ../development/python-modules/django-silk { };
 
   django-simple-captcha = callPackage ../development/python-modules/django-simple-captcha { };
