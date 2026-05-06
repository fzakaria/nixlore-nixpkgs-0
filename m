From: "soyouzpanda" <soyouzpanda@soyouzpanda.fr>
To: nixpkgs@nixlore.dev
Subject: [PATCH 2/5] python3Packages.django-fernet-encrypted-fields: init at 0.4.0
Date: Wed, 06 May 2026 11:14:08 +0000
Message-ID: <517277.patch.5264d2342529@nixpkgs.nixlore.dev>
In-Reply-To: <517277@nixpkgs.nixlore.dev>
References: <517277@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/517277/commits/5264d2342529bef0bae50b2f27aa54684190f539
X-GitHub-Login: soyouzpanda
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 .../default.nix                               | 38 +++++++++++++++++++
 pkgs/top-level/python-packages.nix            |  4 ++
 2 files changed, 42 insertions(+)
 create mode 100644 pkgs/development/python-modules/django-fernet-encrypted-fields/default.nix

diff --git a/pkgs/development/python-modules/django-fernet-encrypted-fields/default.nix b/pkgs/development/python-modules/django-fernet-encrypted-fields/default.nix
new file mode 100644
index 000000000000..c4e13844f510
--- /dev/null
+++ b/pkgs/development/python-modules/django-fernet-encrypted-fields/default.nix
@@ -0,0 +1,38 @@
+{
+  lib,
+  fetchFromGitHub,
+  buildPythonPackage,
+  setuptools,
+  cryptography,
+  django,
+}:
+
+buildPythonPackage rec {
+  pname = "django-fernet-encrypted-fields";
+  version = "0.4.0";
+  pyproject = true;
+  __structuredAttrs = true;
+
+  src = fetchFromGitHub {
+    owner = "jazzband";
+    repo = "django-fernet-encrypted-fields";
+    tag = "v${version}";
+    hash = "sha256-5/JT1qX9MJIvuxvg6VySuivj8gYWHIJGDDYdYrxpJ70=";
+  };
+
+  build-system = [ setuptools ];
+
+  dependencies = [
+    cryptography
+    django
+  ];
+
+  pythonImportsCheck = [ "encrypted_fields" ];
+
+  meta = {
+    description = "Symmetrically encrypted model fields for Django";
+    homepage = "https://github.com/jazzband/django-fernet-encrypted-fields";
+    license = lib.licenses.mit;
+    maintainers = with lib.maintainers; [ soyouzpanda ];
+  };
+}
diff --git a/pkgs/top-level/python-packages.nix b/pkgs/top-level/python-packages.nix
index 56d53c9563bf..2f7e9ccb09e0 100644
--- a/pkgs/top-level/python-packages.nix
+++ b/pkgs/top-level/python-packages.nix
@@ -4178,6 +4178,10 @@ self: super: with self; {
 
   django-extensions = callPackage ../development/python-modules/django-extensions { };
 
+  django-fernet-encrypted-fields =
+    callPackage ../development/python-modules/django-fernet-encrypted-fields
+      { };
+
   django-filer = callPackage ../development/python-modules/django-filer { };
 
   django-filingcabinet = callPackage ../development/python-modules/django-filingcabinet { };
