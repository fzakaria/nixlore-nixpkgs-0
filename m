From: "kilyanni" <github@nkilian.org>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] python3Packages.django-rich: init at 2.2.0
Date: Wed, 06 May 2026 22:19:26 +0000
Message-ID: <517459.patch.49e2402ad7c1@nixpkgs.nixlore.dev>
In-Reply-To: <517459@nixpkgs.nixlore.dev>
References: <517459@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/517459/commits/49e2402ad7c19237be53be13eee342657b77c439
X-GitHub-Login: kilyanni
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 .../python-modules/django-rich/default.nix    | 53 +++++++++++++++++++
 pkgs/top-level/python-packages.nix            |  2 +
 2 files changed, 55 insertions(+)
 create mode 100644 pkgs/development/python-modules/django-rich/default.nix

diff --git a/pkgs/development/python-modules/django-rich/default.nix b/pkgs/development/python-modules/django-rich/default.nix
new file mode 100644
index 000000000000..5088dcb8c990
--- /dev/null
+++ b/pkgs/development/python-modules/django-rich/default.nix
@@ -0,0 +1,53 @@
+{
+  lib,
+  buildPythonPackage,
+  fetchFromGitHub,
+  setuptools,
+
+  # dependencies
+  django,
+  rich,
+
+  # tests
+  coverage,
+  pytest-django,
+  pytest-randomly,
+  pytestCheckHook,
+}:
+
+buildPythonPackage (finalAttrs: {
+  pname = "django-rich";
+  version = "2.2.0";
+  pyproject = true;
+
+  src = fetchFromGitHub {
+    owner = "adamchainz";
+    repo = "django-rich";
+    tag = finalAttrs.version;
+    hash = "sha256-Nd787s55ozqiSGdU8/2S3xbPF0rJuLTyvGqs8Fhu3n8=";
+  };
+
+  build-system = [ setuptools ];
+
+  dependencies = [
+    django
+    rich
+  ];
+
+  nativeCheckInputs = [
+    coverage
+    pytest-django
+    pytest-randomly
+    pytestCheckHook
+  ];
+
+  pythonImportsCheck = [ "django_rich" ];
+
+  meta = {
+    description = "Extensions for using Rich with Django";
+    homepage = "https://github.com/adamchainz/django-rich";
+    changelog = "https://github.com/adamchainz/django-rich/blob/${finalAttrs.version}/CHANGELOG.rst";
+    license = lib.licenses.mit;
+    maintainers = with lib.maintainers; [ kilyanni ];
+  };
+})
diff --git a/pkgs/top-level/python-packages.nix b/pkgs/top-level/python-packages.nix
index e8558e3a9521..9073e35032df 100644
--- a/pkgs/top-level/python-packages.nix
+++ b/pkgs/top-level/python-packages.nix
@@ -4358,6 +4358,8 @@ self: super: with self; {
 
   django-reversion = callPackage ../development/python-modules/django-reversion { };
 
+  django-rich = callPackage ../development/python-modules/django-rich { };
+
   django-rosetta = callPackage ../development/python-modules/django-rosetta { };
 
   django-rq = callPackage ../development/python-modules/django-rq { };
