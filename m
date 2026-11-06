From: "phanirithvij" <phanirithvij2000@gmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 01/12] python3Packages.django-dirtyfields: init at 1.9.9
Date: Fri, 06 Nov 2026 12:36:00 +0000
Message-ID: <583995.patch.e9a8add54ce9@nixpkgs.nixlore.dev>
In-Reply-To: <583995@nixpkgs.nixlore.dev>
References: <583995@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/583995/commits/e9a8add54ce97d3a1c51faa7c54fa9e199dcf598
X-GitHub-Login: phanirithvij
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Signed-off-by: phanirithvij <phanirithvij2000@gmail.com>
---
 .../django-dirtyfields/default.nix            | 61 +++++++++++++++++++
 pkgs/top-level/python-packages.nix            |  2 +
 2 files changed, 63 insertions(+)
 create mode 100644 pkgs/development/python-modules/django-dirtyfields/default.nix

diff --git a/pkgs/development/python-modules/django-dirtyfields/default.nix b/pkgs/development/python-modules/django-dirtyfields/default.nix
new file mode 100644
index 000000000000..11d7fba2597b
--- /dev/null
+++ b/pkgs/development/python-modules/django-dirtyfields/default.nix
@@ -0,0 +1,61 @@
+{
+  lib,
+  buildPythonPackage,
+  fetchFromGitHub,
+
+  setuptools,
+  django,
+
+  pytest-django,
+  pytestCheckHook,
+}:
+
+buildPythonPackage (finalAttrs: {
+  pname = "django-dirtyfields";
+  version = "1.9.9";
+  pyproject = true;
+
+  src = fetchFromGitHub {
+    owner = "romgar";
+    repo = "django-dirtyfields";
+    tag = finalAttrs.version;
+    hash = "sha256-+UX/SKzZ/B2oJ+HHGUgh6DNxeQZMGHQm+zJ5bsSpf38=";
+  };
+
+  build-system = [
+    setuptools
+  ];
+
+  postPatch = ''
+    # relax setuptools constraint and avoid using setuptools_80
+    substituteInPlace pyproject.toml \
+      --replace-fail "setuptools >= 80.9.0, < 81" "setuptools"
+
+    # https://github.com/adamchainz/django-jsonfield is merged into django core
+    substituteInPlace tests/models.py \
+    --replace-fail "from jsonfield import JSONField" "from django.db.models import JSONField"
+  '';
+
+  dependencies = [
+    django
+  ];
+
+  pythonImportsCheck = [
+    "dirtyfields"
+  ];
+
+  nativeCheckInputs = [
+    pytest-django
+    pytestCheckHook
+  ];
+
+  meta = {
+    description = "Tracking dirty fields on a Django model";
+    homepage = "https://github.com/romgar/django-dirtyfields";
+    changelog = "https://github.com/romgar/django-dirtyfields/blob/${finalAttrs.src.rev}/ChangeLog.rst";
+    license = lib.licenses.bsd3;
+    maintainers = with lib.maintainers; [ phanirithvij ];
+    # dependency for Karrot https://nlnet.nl/project/Karrot-UX/
+    teams = with lib.teams; [ ngi ];
+  };
+})
diff --git a/pkgs/top-level/python-packages.nix b/pkgs/top-level/python-packages.nix
index b7121237a7df..caa2c05ceb64 100644
--- a/pkgs/top-level/python-packages.nix
+++ b/pkgs/top-level/python-packages.nix
@@ -4731,6 +4731,8 @@ self: super: with self; {
 
   django-debug-toolbar = callPackage ../development/python-modules/django-debug-toolbar { };
 
+  django-dirtyfields = callPackage ../development/python-modules/django-dirtyfields { };
+
   django-dynamic-preferences =
     callPackage ../development/python-modules/django-dynamic-preferences
       { };
