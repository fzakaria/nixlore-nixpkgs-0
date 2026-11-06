From: "phanirithvij" <phanirithvij2000@gmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 06/12] python3Packages.django-watchfiles: init at 1.4.0
Date: Fri, 06 Nov 2026 12:36:05 +0000
Message-ID: <583995.patch.e735aa417e6b@nixpkgs.nixlore.dev>
In-Reply-To: <583995@nixpkgs.nixlore.dev>
References: <583995@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/583995/commits/e735aa417e6b324ec825adcb3c52fcd7585c2f34
X-GitHub-Login: phanirithvij
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Signed-off-by: phanirithvij <phanirithvij2000@gmail.com>
---
 .../django-watchfiles/default.nix             | 53 +++++++++++++++++++
 pkgs/top-level/python-packages.nix            |  2 +
 2 files changed, 55 insertions(+)
 create mode 100644 pkgs/development/python-modules/django-watchfiles/default.nix

diff --git a/pkgs/development/python-modules/django-watchfiles/default.nix b/pkgs/development/python-modules/django-watchfiles/default.nix
new file mode 100644
index 000000000000..28a98a851d1d
--- /dev/null
+++ b/pkgs/development/python-modules/django-watchfiles/default.nix
@@ -0,0 +1,53 @@
+{
+  lib,
+  buildPythonPackage,
+  fetchFromGitHub,
+
+  setuptools,
+  django,
+  watchfiles,
+
+  pytestCheckHook,
+  pytest-django,
+}:
+
+buildPythonPackage (finalAttrs: {
+  pname = "django-watchfiles";
+  version = "1.4.0";
+  pyproject = true;
+
+  src = fetchFromGitHub {
+    owner = "adamchainz";
+    repo = "django-watchfiles";
+    tag = finalAttrs.version;
+    hash = "sha256-Yu3Y5Dx1xMO4f0616gdINezipXf2VJVbbjjOLM/unA4=";
+  };
+
+  build-system = [
+    setuptools
+  ];
+
+  dependencies = [
+    django
+    watchfiles
+  ];
+
+  pythonImportsCheck = [
+    "django_watchfiles"
+  ];
+
+  nativeCheckInputs = [
+    pytestCheckHook
+    pytest-django
+  ];
+
+  meta = {
+    description = "Make Django's autoreloader more efficient by watching for changes with watchfiles";
+    homepage = "https://github.com/adamchainz/django-watchfiles";
+    changelog = "https://github.com/adamchainz/django-watchfiles/blob/${finalAttrs.src.rev}/CHANGELOG.rst";
+    license = lib.licenses.mit;
+    maintainers = with lib.maintainers; [ phanirithvij ];
+    # dependency for Karrot https://nlnet.nl/project/Karrot-UX/
+    teams = with lib.teams; [ ngi ];
+  };
+})
diff --git a/pkgs/top-level/python-packages.nix b/pkgs/top-level/python-packages.nix
index c923e5b7dca9..1d1e32c0a28d 100644
--- a/pkgs/top-level/python-packages.nix
+++ b/pkgs/top-level/python-packages.nix
@@ -5041,6 +5041,8 @@ self: super: with self; {
 
   django-waffle = callPackage ../development/python-modules/django-waffle { };
 
+  django-watchfiles = callPackage ../development/python-modules/django-watchfiles { };
+
   django-weasyprint = callPackage ../development/python-modules/django-weasyprint { };
 
   django-webpack-loader = callPackage ../development/python-modules/django-webpack-loader { };
