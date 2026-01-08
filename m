From: "kurogeek" <kurogeek@lmvhaus.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 10/20] python3Packages.django-ical: init at 1.9.2
Date: Thu, 08 Jan 2026 09:39:45 +0000
Message-ID: <478011.patch.bc24e368b201@nixpkgs.nixlore.dev>
In-Reply-To: <478011@nixpkgs.nixlore.dev>
References: <478011@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/478011/commits/bc24e368b201e35d8bd8659e779e9ce33122bce2
X-GitHub-Login: kurogeek
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 .../python-modules/django-ical/default.nix    | 61 +++++++++++++++++++
 pkgs/top-level/python-packages.nix            |  2 +
 2 files changed, 63 insertions(+)
 create mode 100644 pkgs/development/python-modules/django-ical/default.nix

diff --git a/pkgs/development/python-modules/django-ical/default.nix b/pkgs/development/python-modules/django-ical/default.nix
new file mode 100644
index 000000000000..78a74319752d
--- /dev/null
+++ b/pkgs/development/python-modules/django-ical/default.nix
@@ -0,0 +1,61 @@
+{
+  buildPythonPackage,
+  django,
+  fetchFromGitHub,
+  lib,
+  pytest-django,
+  pytestCheckHook,
+  setuptools-scm,
+  icalendar,
+  django-recurrence,
+  pythonOlder,
+}:
+buildPythonPackage rec {
+  pname = "django-ical";
+  version = "1.9.2";
+  pyproject = true;
+
+  src = fetchFromGitHub {
+    owner = "jazzband";
+    repo = "django-ical";
+    tag = version;
+    hash = "sha256-DUe0loayGcUS7MTyLn+g0KBxbIY7VsaoQNHGSMbMI3U=";
+  };
+
+  disabled = pythonOlder "3.7";
+
+  dependencies = [
+    django
+    django-recurrence
+    # Latest version didn't pass the test
+    (icalendar.overrideAttrs (old: rec {
+      version = "6.0.0";
+      src = old.src.override {
+        tag = "v${version}";
+        hash = "sha256-eWFDY/pNVfcUk3PfB0vXqh9swuSGtflUw44IMDJI+yI=";
+      };
+    }))
+  ];
+
+  build-system = [ setuptools-scm ];
+  doCheck = true;
+  preCheck = ''
+    export DJANGO_SETTINGS_MODULE=test_settings
+  '';
+  pythonImportsCheck = [
+    "icalendar"
+    "django_ical"
+  ];
+  nativeCheckInputs = [
+    pytest-django
+    pytestCheckHook
+  ];
+
+  meta = with lib; {
+    description = "iCal feeds for Django based on Django's syndication feed framework.";
+    homepage = "https://github.com/jazzband/django-ical";
+    changelog = "https://github.com/jazzband/django-ical/releases/tag/${version}";
+    license = licenses.mit;
+    maintainers = with maintainers; [ kurogeek ];
+  };
+}
diff --git a/pkgs/top-level/python-packages.nix b/pkgs/top-level/python-packages.nix
index d58d01232417..921e5043e043 100644
--- a/pkgs/top-level/python-packages.nix
+++ b/pkgs/top-level/python-packages.nix
@@ -4210,6 +4210,8 @@ self: super: with self; {
 
   django-i18nfield = callPackage ../development/python-modules/django-i18nfield { };
 
+  django-ical = callPackage ../development/python-modules/django-ical { };
+
   django-import-export = callPackage ../development/python-modules/django-import-export { };
 
   django-ipware = callPackage ../development/python-modules/django-ipware { };
