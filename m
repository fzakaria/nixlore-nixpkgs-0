From: "soyouzpanda" <soyouzpanda@soyouzpanda.fr>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/6] python3Packages.django-fernet-encrypted-fields: init at 0.4.0
Date: Sat, 03 Oct 2026 09:52:39 +0000
Message-ID: <569727.patch.988e18cb5495@nixpkgs.nixlore.dev>
In-Reply-To: <569727@nixpkgs.nixlore.dev>
References: <569727@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/569727/commits/988e18cb5495b3a9c26f2486783d8e3ee9ae7943
X-GitHub-Login: soyouzpanda
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 .../default.nix                               | 45 +++++++++++++++++++
 pkgs/top-level/python-packages.nix            |  4 ++
 2 files changed, 49 insertions(+)
 create mode 100644 pkgs/development/python-modules/django-fernet-encrypted-fields/default.nix

diff --git a/pkgs/development/python-modules/django-fernet-encrypted-fields/default.nix b/pkgs/development/python-modules/django-fernet-encrypted-fields/default.nix
new file mode 100644
index 000000000000..486a3aa275c8
--- /dev/null
+++ b/pkgs/development/python-modules/django-fernet-encrypted-fields/default.nix
@@ -0,0 +1,45 @@
+{
+  lib,
+  buildPythonPackage,
+  fetchFromGitHub,
+  setuptools,
+  cryptography,
+  django,
+  nix-update-script,
+}:
+
+buildPythonPackage (finalAttrs: {
+  pname = "django-fernet-encrypted-fields";
+  version = "0.4.0";
+  pyproject = true;
+  __structuredAttrs = true;
+
+  src = fetchFromGitHub {
+    owner = "jazzband";
+    repo = "django-fernet-encrypted-fields";
+    tag = "v${finalAttrs.version}";
+    hash = "sha256-5/JT1qX9MJIvuxvg6VySuivj8gYWHIJGDDYdYrxpJ70=";
+  };
+
+  build-system = [
+    setuptools
+  ];
+
+  dependencies = [
+    cryptography
+    django
+  ];
+
+  pythonImportsCheck = [
+    "encrypted_fields"
+  ];
+
+  passthru.updateScript = nix-update-script { };
+
+  meta = {
+    description = "Symmetrically encrypted model fields for Django";
+    homepage = "https://github.com/jazzband/django-fernet-encrypted-fields";
+    license = lib.licenses.mit;
+    maintainers = with lib.maintainers; [ soyouzpanda ];
+  };
+})
diff --git a/pkgs/top-level/python-packages.nix b/pkgs/top-level/python-packages.nix
index ef18a7b2f4d5..027271760367 100644
--- a/pkgs/top-level/python-packages.nix
+++ b/pkgs/top-level/python-packages.nix
@@ -4669,6 +4669,10 @@ self: super: with self; {
 
   django-extensions = callPackage ../development/python-modules/django-extensions { };
 
+  django-fernet-encrypted-fields =
+    callPackage ../development/python-modules/django-fernet-encrypted-fields
+      { };
+
   django-filer = callPackage ../development/python-modules/django-filer { };
 
   django-filingcabinet = callPackage ../development/python-modules/django-filingcabinet { };
