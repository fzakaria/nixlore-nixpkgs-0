From: =?utf-8?q?Robert_Sch=C3=BCtz?= <nix@dotlambda.de>
To: nixpkgs@nixlore.dev
Subject: [PATCH 05/20] python3Packages.django-ical: drop
Date: Mon, 16 Mar 2026 04:12:12 +0000
Message-ID: <500291.patch.03a66bad3008@nixpkgs.nixlore.dev>
In-Reply-To: <500291@nixpkgs.nixlore.dev>
References: <500291@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/500291/commits/03a66bad30083a8d106943a34cf7859c6a02d20e
X-GitHub-Login: dotlambda
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 .../python-modules/django-ical/default.nix    | 61 -------------------
 pkgs/top-level/python-packages.nix            |  2 -
 2 files changed, 63 deletions(-)
 delete mode 100644 pkgs/development/python-modules/django-ical/default.nix

diff --git a/pkgs/development/python-modules/django-ical/default.nix b/pkgs/development/python-modules/django-ical/default.nix
deleted file mode 100644
index 78a74319752d..000000000000
--- a/pkgs/development/python-modules/django-ical/default.nix
+++ /dev/null
@@ -1,61 +0,0 @@
-{
-  buildPythonPackage,
-  django,
-  fetchFromGitHub,
-  lib,
-  pytest-django,
-  pytestCheckHook,
-  setuptools-scm,
-  icalendar,
-  django-recurrence,
-  pythonOlder,
-}:
-buildPythonPackage rec {
-  pname = "django-ical";
-  version = "1.9.2";
-  pyproject = true;
-
-  src = fetchFromGitHub {
-    owner = "jazzband";
-    repo = "django-ical";
-    tag = version;
-    hash = "sha256-DUe0loayGcUS7MTyLn+g0KBxbIY7VsaoQNHGSMbMI3U=";
-  };
-
-  disabled = pythonOlder "3.7";
-
-  dependencies = [
-    django
-    django-recurrence
-    # Latest version didn't pass the test
-    (icalendar.overrideAttrs (old: rec {
-      version = "6.0.0";
-      src = old.src.override {
-        tag = "v${version}";
-        hash = "sha256-eWFDY/pNVfcUk3PfB0vXqh9swuSGtflUw44IMDJI+yI=";
-      };
-    }))
-  ];
-
-  build-system = [ setuptools-scm ];
-  doCheck = true;
-  preCheck = ''
-    export DJANGO_SETTINGS_MODULE=test_settings
-  '';
-  pythonImportsCheck = [
-    "icalendar"
-    "django_ical"
-  ];
-  nativeCheckInputs = [
-    pytest-django
-    pytestCheckHook
-  ];
-
-  meta = with lib; {
-    description = "iCal feeds for Django based on Django's syndication feed framework.";
-    homepage = "https://github.com/jazzband/django-ical";
-    changelog = "https://github.com/jazzband/django-ical/releases/tag/${version}";
-    license = licenses.mit;
-    maintainers = with maintainers; [ kurogeek ];
-  };
-}
diff --git a/pkgs/top-level/python-packages.nix b/pkgs/top-level/python-packages.nix
index 230e3cf6ec68..7b98674ff23f 100644
--- a/pkgs/top-level/python-packages.nix
+++ b/pkgs/top-level/python-packages.nix
@@ -4216,8 +4216,6 @@ self: super: with self; {
 
   django-i18nfield = callPackage ../development/python-modules/django-i18nfield { };
 
-  django-ical = callPackage ../development/python-modules/django-ical { };
-
   django-import-export = callPackage ../development/python-modules/django-import-export { };
 
   django-ipware = callPackage ../development/python-modules/django-ipware { };
