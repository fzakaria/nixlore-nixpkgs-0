From: "kurogeek" <kurogeek@lmvhaus.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 14/20] python3Packages.django-sslserver: init at 0.22
Date: Thu, 08 Jan 2026 09:39:49 +0000
Message-ID: <478011.patch.ae83c5510bb6@nixpkgs.nixlore.dev>
In-Reply-To: <478011@nixpkgs.nixlore.dev>
References: <478011@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/478011/commits/ae83c5510bb68c0736dbee16e33f322738db78e5
X-GitHub-Login: kurogeek
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 .../django-sslserver/default.nix              | 34 +++++++++++++++++++
 pkgs/top-level/python-packages.nix            |  2 ++
 2 files changed, 36 insertions(+)
 create mode 100644 pkgs/development/python-modules/django-sslserver/default.nix

diff --git a/pkgs/development/python-modules/django-sslserver/default.nix b/pkgs/development/python-modules/django-sslserver/default.nix
new file mode 100644
index 000000000000..0077fafee8ab
--- /dev/null
+++ b/pkgs/development/python-modules/django-sslserver/default.nix
@@ -0,0 +1,34 @@
+{
+  buildPythonPackage,
+  django,
+  lib,
+  fetchurl,
+  setuptools-scm,
+  pythonOlder,
+}:
+buildPythonPackage {
+  pname = "django-sslserver";
+  version = "0.22";
+  format = "wheel";
+
+  src = fetchurl {
+    url = "https://files.pythonhosted.org/packages/6f/97/e4011f3944f83a7d2aaaf893c3689ad70e8d2ae46fb6e14fd0e3b0c6ce0b/django_sslserver-0.22-py3-none-any.whl";
+    hash = "sha256-xZijY9LM3CQhwI3bPYsJc/gOjkejpbdOSiiW8hwpR8U=";
+  };
+
+  disabled = pythonOlder "3.4";
+
+  dependencies = [
+    django
+  ];
+
+  build-system = [ setuptools-scm ];
+  doCheck = true;
+
+  meta = with lib; {
+    description = "A SSL-enabled development server for Django";
+    homepage = "https://github.com/teddziuba/django-sslserver";
+    license = licenses.mit;
+    maintainers = with maintainers; [ kurogeek ];
+  };
+}
diff --git a/pkgs/top-level/python-packages.nix b/pkgs/top-level/python-packages.nix
index 40d82ef21860..91c430760cf5 100644
--- a/pkgs/top-level/python-packages.nix
+++ b/pkgs/top-level/python-packages.nix
@@ -4380,6 +4380,8 @@ self: super: with self; {
 
   django-sql-utils = callPackage ../development/python-modules/django-sql-utils { };
 
+  django-sslserver = callPackage ../development/python-modules/django-sslserver { };
+
   django-statici18n = callPackage ../development/python-modules/django-statici18n { };
 
   django-storages = callPackage ../development/python-modules/django-storages { };
