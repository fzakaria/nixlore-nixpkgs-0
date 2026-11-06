From: "phanirithvij" <phanirithvij2000@gmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 02/12] python3Packages.django-enumfield: init at 3.1
Date: Fri, 06 Nov 2026 12:36:01 +0000
Message-ID: <583995.patch.4779bbfbdf2e@nixpkgs.nixlore.dev>
In-Reply-To: <583995@nixpkgs.nixlore.dev>
References: <583995@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/583995/commits/4779bbfbdf2ee36bfd66b9d49de13b987dd7a5c7
X-GitHub-Login: phanirithvij
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Signed-off-by: phanirithvij <phanirithvij2000@gmail.com>
---
 .../django-enumfield/default.nix              | 55 +++++++++++++++++++
 pkgs/top-level/python-packages.nix            |  2 +
 2 files changed, 57 insertions(+)
 create mode 100644 pkgs/development/python-modules/django-enumfield/default.nix

diff --git a/pkgs/development/python-modules/django-enumfield/default.nix b/pkgs/development/python-modules/django-enumfield/default.nix
new file mode 100644
index 000000000000..ec35c0f52f12
--- /dev/null
+++ b/pkgs/development/python-modules/django-enumfield/default.nix
@@ -0,0 +1,55 @@
+{
+  lib,
+  buildPythonPackage,
+  fetchFromGitHub,
+
+  setuptools,
+  django,
+  djangorestframework,
+}:
+
+buildPythonPackage (finalAttrs: {
+  pname = "django-enumfield";
+  # No tag for 3.1 but a release commit https://github.com/5monkeys/django-enumfield/commit/5d7c958e657b57d21e6f549090dccf71c2e21393
+  # Not worth setting -unstable suffix
+  version = "3.1";
+  pyproject = true;
+
+  src = fetchFromGitHub {
+    owner = "5monkeys";
+    repo = "django-enumfield";
+    rev = "5d7c958e657b57d21e6f549090dccf71c2e21393";
+    hash = "sha256-75TgfsyJTlOseOc/q2hEecM/U5k9wVVDCHJY5A9915o=";
+  };
+
+  build-system = [
+    setuptools
+  ];
+
+  dependencies = [
+    django
+  ];
+
+  pythonImportsCheck = [
+    "django_enumfield"
+  ];
+
+  nativeCheckInputs = [
+    djangorestframework
+  ];
+
+  checkPhase = ''
+    runHook preCheck
+    python run_tests.py
+    runHook postCheck
+  '';
+
+  meta = {
+    description = "Custom Django field for using enums with model fields";
+    homepage = "https://github.com/5monkeys/django-enumfield";
+    license = lib.licenses.mit;
+    maintainers = with lib.maintainers; [ phanirithvij ];
+    # dependency for Karrot https://nlnet.nl/project/Karrot-UX/
+    teams = with lib.teams; [ ngi ];
+  };
+})
diff --git a/pkgs/top-level/python-packages.nix b/pkgs/top-level/python-packages.nix
index caa2c05ceb64..c59df9485296 100644
--- a/pkgs/top-level/python-packages.nix
+++ b/pkgs/top-level/python-packages.nix
@@ -4745,6 +4745,8 @@ self: super: with self; {
     callPackage ../development/python-modules/django-encrypted-model-fields
       { };
 
+  django-enumfield = callPackage ../development/python-modules/django-enumfield { };
+
   django-environ = callPackage ../development/python-modules/django-environ { };
 
   django-error-report-2 = callPackage ../development/python-modules/django-error-report-2 { };
