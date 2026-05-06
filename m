From: "soyouzpanda" <soyouzpanda@soyouzpanda.fr>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/5] python3Packages.django-dramatiq: init at 0.15.0
Date: Wed, 06 May 2026 11:14:07 +0000
Message-ID: <517277.patch.75e023d0d875@nixpkgs.nixlore.dev>
In-Reply-To: <517277@nixpkgs.nixlore.dev>
References: <517277@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/517277/commits/75e023d0d8756efed6ce7f4c41eef7e330b70939
X-GitHub-Login: soyouzpanda
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 .../django-dramatiq/default.nix               | 38 +++++++++++++++++++
 pkgs/top-level/python-packages.nix            |  2 +
 2 files changed, 40 insertions(+)
 create mode 100644 pkgs/development/python-modules/django-dramatiq/default.nix

diff --git a/pkgs/development/python-modules/django-dramatiq/default.nix b/pkgs/development/python-modules/django-dramatiq/default.nix
new file mode 100644
index 000000000000..9a740a2c6d74
--- /dev/null
+++ b/pkgs/development/python-modules/django-dramatiq/default.nix
@@ -0,0 +1,38 @@
+{
+  lib,
+  fetchFromGitHub,
+  buildPythonPackage,
+  setuptools,
+  django,
+  dramatiq,
+}:
+
+buildPythonPackage rec {
+  pname = "django-dramatiq";
+  version = "0.15.0";
+  pyproject = true;
+  __structuredAttrs = true;
+
+  src = fetchFromGitHub {
+    owner = "Bogdanp";
+    repo = "django_dramatiq";
+    tag = "v${version}";
+    hash = "sha256-yiDULHX3zkCPG+usyFkz45xuoITPfRGidvepOJ/hI5g=";
+  };
+
+  build-system = [ setuptools ];
+
+  dependencies = [
+    django
+    dramatiq
+  ];
+
+  pythonImportsCheck = [ "django_dramatiq" ];
+
+  meta = {
+    description = "Django app that integrates with Dramatiq";
+    homepage = "https://github.com/Bogdanp/django_dramatiq";
+    license = lib.licenses.asl20;
+    maintainers = with lib.maintainers; [ soyouzpanda ];
+  };
+}
diff --git a/pkgs/top-level/python-packages.nix b/pkgs/top-level/python-packages.nix
index 8198b154810f..56d53c9563bf 100644
--- a/pkgs/top-level/python-packages.nix
+++ b/pkgs/top-level/python-packages.nix
@@ -4160,6 +4160,8 @@ self: super: with self; {
 
   django-debug-toolbar = callPackage ../development/python-modules/django-debug-toolbar { };
 
+  django-dramatiq = callPackage ../development/python-modules/django-dramatiq { };
+
   django-dynamic-preferences =
     callPackage ../development/python-modules/django-dynamic-preferences
       { };
