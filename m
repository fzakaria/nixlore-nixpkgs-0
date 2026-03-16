From: =?utf-8?q?Robert_Sch=C3=BCtz?= <nix@dotlambda.de>
To: nixpkgs@nixlore.dev
Subject: [PATCH 06/20] python3Packages.django-mailbox: drop
Date: Mon, 16 Mar 2026 04:12:13 +0000
Message-ID: <500291.patch.e2f0b38c1b97@nixpkgs.nixlore.dev>
In-Reply-To: <500291@nixpkgs.nixlore.dev>
References: <500291@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/500291/commits/e2f0b38c1b9722a5587333db6df4c382808ad1ba
X-GitHub-Login: dotlambda
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 .../python-modules/django-mailbox/default.nix | 50 -------------------
 pkgs/top-level/python-packages.nix            |  2 -
 2 files changed, 52 deletions(-)
 delete mode 100644 pkgs/development/python-modules/django-mailbox/default.nix

diff --git a/pkgs/development/python-modules/django-mailbox/default.nix b/pkgs/development/python-modules/django-mailbox/default.nix
deleted file mode 100644
index a6f397145474..000000000000
--- a/pkgs/development/python-modules/django-mailbox/default.nix
+++ /dev/null
@@ -1,50 +0,0 @@
-{
-  buildPythonPackage,
-  django,
-  fetchFromGitHub,
-  lib,
-  pytest-django,
-  pytestCheckHook,
-  setuptools,
-  six,
-  pythonOlder,
-}:
-buildPythonPackage rec {
-  pname = "django-mailbox";
-  version = "4.10.1";
-  pyproject = true;
-
-  src = fetchFromGitHub {
-    owner = "coddingtonbear";
-    repo = "django-mailbox";
-    tag = version;
-    hash = "sha256-7CBUnqveTSfdc+8x8sZUqvwYW3vKjZKfOPVWFSo4es0=";
-  };
-
-  disabled = pythonOlder "3.8";
-
-  dependencies = [
-    django
-    six
-  ];
-
-  build-system = [ setuptools ];
-  doCheck = true;
-  preCheck = ''
-    substituteInPlace setup.cfg --replace-fail "pytest" "tool:pytest"
-    export DJANGO_SETTINGS_MODULE=django_mailbox.tests.settings
-  '';
-  pythonImportsCheck = [ "django_mailbox" ];
-  nativeCheckInputs = [
-    pytest-django
-    pytestCheckHook
-  ];
-
-  meta = with lib; {
-    description = "Import mail from POP3, IMAP, local email mailboxes or directly from Postfix or Exim4 into your Django application automatically.";
-    homepage = "https://github.com/coddingtonbear/django-mailbox";
-    changelog = "https://github.com/coddingtonbear/django-mailbox/releases/tag/${version}";
-    license = licenses.mit;
-    maintainers = with maintainers; [ kurogeek ];
-  };
-}
diff --git a/pkgs/top-level/python-packages.nix b/pkgs/top-level/python-packages.nix
index 7b98674ff23f..023e3bc066a8 100644
--- a/pkgs/top-level/python-packages.nix
+++ b/pkgs/top-level/python-packages.nix
@@ -4244,8 +4244,6 @@ self: super: with self; {
     callPackage ../development/python-modules/django-login-required-middleware
       { };
 
-  django-mailbox = callPackage ../development/python-modules/django-mailbox { };
-
   django-mailman3 = callPackage ../development/python-modules/django-mailman3 { };
 
   django-maintenance-mode = callPackage ../development/python-modules/django-maintenance-mode { };
