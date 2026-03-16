From: =?utf-8?q?Robert_Sch=C3=BCtz?= <nix@dotlambda.de>
To: nixpkgs@nixlore.dev
Subject: [PATCH 04/20] python3Packages.django-flags: drop
Date: Mon, 16 Mar 2026 04:12:11 +0000
Message-ID: <500291.patch.45489e1c32f3@nixpkgs.nixlore.dev>
In-Reply-To: <500291@nixpkgs.nixlore.dev>
References: <500291@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/500291/commits/45489e1c32f36744bd4fa6013af822ef38e77391
X-GitHub-Login: dotlambda
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 .../python-modules/django-flags/default.nix   | 60 -------------------
 pkgs/top-level/python-packages.nix            |  2 -
 2 files changed, 62 deletions(-)
 delete mode 100644 pkgs/development/python-modules/django-flags/default.nix

diff --git a/pkgs/development/python-modules/django-flags/default.nix b/pkgs/development/python-modules/django-flags/default.nix
deleted file mode 100644
index a239a4aa7988..000000000000
--- a/pkgs/development/python-modules/django-flags/default.nix
+++ /dev/null
@@ -1,60 +0,0 @@
-{
-  buildPythonPackage,
-  coverage,
-  django,
-  django-debug-toolbar,
-  fetchFromGitHub,
-  jinja2,
-  lib,
-  pytest-django,
-  pytestCheckHook,
-  setuptools-scm,
-  setuptools,
-}:
-buildPythonPackage rec {
-  pname = "django-flags";
-  version = "5.2.0";
-  pyproject = true;
-
-  src = fetchFromGitHub {
-    owner = "cfpb";
-    repo = "django-flags";
-    tag = version;
-    hash = "sha256-4UOueNXfDouTqpLpG391zcGHTTJ8GfznYmEl33YKdv8=";
-  };
-
-  dependencies = [
-    django
-  ];
-
-  build-system = [
-    setuptools
-    setuptools-scm
-  ];
-  doCheck = true;
-  preCheck = ''
-    export DJANGO_SETTINGS_MODULE=flags.tests.settings
-  '';
-  pythonImportsCheck = [ "flags" ];
-  nativeCheckInputs = [
-    coverage
-    (django-debug-toolbar.overrideAttrs (old: rec {
-      version = "5.2.0";
-      src = old.src.override {
-        tag = version;
-        hash = "sha256-/oWirfJaiHVRI1m3N1QveutX2sag8fjYqJYCZ8BnMa0=";
-      };
-    }))
-    jinja2
-    pytest-django
-    pytestCheckHook
-  ];
-
-  meta = with lib; {
-    description = "Feature flags for Django projects";
-    homepage = "https://github.com/cfpb/django-flags";
-    changelog = "https://github.com/cfpb/django-flags/releases/tag/${version}";
-    license = licenses.cc0;
-    maintainers = with maintainers; [ kurogeek ];
-  };
-}
diff --git a/pkgs/top-level/python-packages.nix b/pkgs/top-level/python-packages.nix
index 2943e192c0d8..230e3cf6ec68 100644
--- a/pkgs/top-level/python-packages.nix
+++ b/pkgs/top-level/python-packages.nix
@@ -4182,8 +4182,6 @@ self: super: with self; {
 
   django-filter = callPackage ../development/python-modules/django-filter { };
 
-  django-flags = callPackage ../development/python-modules/django-flags { };
-
   django-formset-js-improved =
     callPackage ../development/python-modules/django-formset-js-improved
       { };
