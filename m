From: "kurogeek" <kurogeek@lmvhaus.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] python3Packages.django-sslserver: init at 0.15
Date: Fri, 27 Mar 2026 10:26:26 +0000
Message-ID: <504012.patch.dd7d4256625e@nixpkgs.nixlore.dev>
In-Reply-To: <504012@nixpkgs.nixlore.dev>
References: <504012@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/504012/commits/dd7d4256625e045380aba36d7715e7801d6e4bdc
X-GitHub-Login: kurogeek
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Co-authored-by: dotlambda <github@dotlambda.de>
---
 .../django-sslserver/default.nix              | 39 +++++++++++++++++++
 pkgs/top-level/python-packages.nix            |  2 +
 2 files changed, 41 insertions(+)
 create mode 100644 pkgs/development/python-modules/django-sslserver/default.nix

diff --git a/pkgs/development/python-modules/django-sslserver/default.nix b/pkgs/development/python-modules/django-sslserver/default.nix
new file mode 100644
index 000000000000..426571678182
--- /dev/null
+++ b/pkgs/development/python-modules/django-sslserver/default.nix
@@ -0,0 +1,39 @@
+{
+  buildPythonPackage,
+  django,
+  lib,
+  setuptools-scm,
+  fetchFromGitHub,
+}:
+buildPythonPackage (finalAttrs: {
+  pname = "django-sslserver";
+  version = "0.15";
+
+  pyproject = true;
+
+  src = fetchFromGitHub {
+    owner = "teddziuba";
+    repo = "django-sslserver";
+    tag = "v${finalAttrs.version}";
+    hash = "sha256-RIhqvwJQ7fYZT1SAkbcBNl2jX7j7UZND8e5Vra+ibHA=";
+  };
+
+  build-system = [ setuptools-scm ];
+
+  dependencies = [
+    django
+  ];
+
+  # No tests on upstream
+  doCheck = false;
+
+  pythonImportsCheck = [ "sslserver" ];
+
+  meta = {
+    description = "SSL-enabled development server for Django";
+    homepage = "https://github.com/teddziuba/django-sslserver";
+    changelog = "https://github.com/teddziuba/django-sslserver/releases/tag/${finalAttrs.src.tag}";
+    license = lib.licenses.mit;
+    maintainers = with lib.maintainers; [ kurogeek ];
+  };
+})
diff --git a/pkgs/top-level/python-packages.nix b/pkgs/top-level/python-packages.nix
index e4ecc61a632d..d9caa94eb194 100644
--- a/pkgs/top-level/python-packages.nix
+++ b/pkgs/top-level/python-packages.nix
@@ -4378,6 +4378,8 @@ self: super: with self; {
 
   django-sql-utils = callPackage ../development/python-modules/django-sql-utils { };
 
+  django-sslserver = callPackage ../development/python-modules/django-sslserver { };
+
   django-statici18n = callPackage ../development/python-modules/django-statici18n { };
 
   django-storages = callPackage ../development/python-modules/django-storages { };
