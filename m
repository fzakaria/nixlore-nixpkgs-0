From: "kurogeek" <kurogeek@lmvhaus.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] python3Packages.django-dbbackup: init at 5.2.0
Date: Tue, 17 Mar 2026 05:04:30 +0000
Message-ID: <500634.patch.93f0956ac297@nixpkgs.nixlore.dev>
In-Reply-To: <500634@nixpkgs.nixlore.dev>
References: <500634@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/500634/commits/93f0956ac2978d65a338639a630ed4c3a55c9211
X-GitHub-Login: kurogeek
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Co-authored-by: dotlambda <github@dotlambda.de>
---
 .../django-dbbackup/default.nix               | 56 +++++++++++++++++++
 pkgs/top-level/python-packages.nix            |  2 +
 2 files changed, 58 insertions(+)
 create mode 100644 pkgs/development/python-modules/django-dbbackup/default.nix

diff --git a/pkgs/development/python-modules/django-dbbackup/default.nix b/pkgs/development/python-modules/django-dbbackup/default.nix
new file mode 100644
index 000000000000..323bd5b93f02
--- /dev/null
+++ b/pkgs/development/python-modules/django-dbbackup/default.nix
@@ -0,0 +1,56 @@
+{
+  buildPythonPackage,
+  django,
+  fetchFromGitHub,
+  gnupg,
+  lib,
+  psycopg2,
+  pytestCheckHook,
+  python-dotenv,
+  python-gnupg,
+  testfixtures,
+  writableTmpDirAsHomeHook,
+  hatchling,
+}:
+buildPythonPackage (finalAttrs: {
+  pname = "django-dbbackup";
+  version = "5.2.0";
+  pyproject = true;
+
+  src = fetchFromGitHub {
+    owner = "Archmonger";
+    repo = "django-dbbackup";
+    tag = finalAttrs.version;
+    hash = "sha256-fl4ezDLHO6KwLfX5KMK9uMonONJCCDLyZUj9KMRZsGc=";
+  };
+
+  build-system = [ hatchling ];
+
+  dependencies = [
+    django
+  ];
+
+  preCheck = ''
+    export DJANGO_SETTINGS_MODULE=tests.settings
+  '';
+
+  pythonImportsCheck = [ "dbbackup" ];
+
+  nativeCheckInputs = [
+    gnupg
+    python-gnupg
+    psycopg2
+    pytestCheckHook
+    python-dotenv
+    testfixtures
+    writableTmpDirAsHomeHook
+  ];
+
+  meta = {
+    description = "Management commands to help backup and restore your project database and media files";
+    homepage = "https://github.com/Archmonger/django-dbbackup";
+    changelog = "https://github.com/Archmonger/django-dbbackup/blob/${finalAttrs.src.tag}/CHANGELOG.md";
+    license = lib.licenses.bsd3;
+    maintainers = with lib.maintainers; [ kurogeek ];
+  };
+})
diff --git a/pkgs/top-level/python-packages.nix b/pkgs/top-level/python-packages.nix
index cd681c56e654..12a2b8e30007 100644
--- a/pkgs/top-level/python-packages.nix
+++ b/pkgs/top-level/python-packages.nix
@@ -4160,6 +4160,8 @@ self: super: with self; {
 
   django-currentuser = callPackage ../development/python-modules/django-currentuser { };
 
+  django-dbbackup = callPackage ../development/python-modules/django-dbbackup { };
+
   django-debug-toolbar = callPackage ../development/python-modules/django-debug-toolbar { };
 
   django-dynamic-preferences =
