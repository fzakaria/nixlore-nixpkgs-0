From: "phanirithvij" <phanirithvij2000@gmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 10/12] python3Packages.enforced-permissions: init at 0-unstable-2025-08-28
Date: Wed, 11 Nov 2026 18:15:41 +0000
Message-ID: <586836.patch.129f53cae2dc@nixpkgs.nixlore.dev>
In-Reply-To: <586836@nixpkgs.nixlore.dev>
References: <586836@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/586836/commits/129f53cae2dc26144daa2702cb0a7b5407d29c04
X-GitHub-Login: phanirithvij
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 .../enforced-permissions/default.nix          | 41 +++++++++++++++++++
 pkgs/top-level/python-packages.nix            |  2 +
 2 files changed, 43 insertions(+)
 create mode 100644 pkgs/development/python-modules/enforced-permissions/default.nix

diff --git a/pkgs/development/python-modules/enforced-permissions/default.nix b/pkgs/development/python-modules/enforced-permissions/default.nix
new file mode 100644
index 000000000000..6bb709ed449b
--- /dev/null
+++ b/pkgs/development/python-modules/enforced-permissions/default.nix
@@ -0,0 +1,41 @@
+{
+  lib,
+  buildPythonPackage,
+  fetchFromGitHub,
+  setuptools,
+  django,
+}:
+
+buildPythonPackage {
+  pname = "enforced-permissions";
+  version = "0-unstable-2025-08-28";
+  pyproject = true;
+
+  src = fetchFromGitHub {
+    owner = "Ixxy-Open-Source";
+    repo = "django-enforced-permissions";
+    rev = "f1f821e39c67f198fb84632ad3ab91bac9c537e8";
+    hash = "sha256-wkqsA/gonTQRrGPcpGk4Lekcfe8vn8cr54wAxCvcwiA=";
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
+    "enforced_permissions"
+  ];
+
+  doCheck = false; # no tests upstream
+
+  meta = {
+    description = "Enforce permissions in django settings";
+    homepage = "https://github.com/Ixxy-Open-Source/django-enforced-permissions";
+    license = lib.licenses.bsd3;
+    teams = with lib.teams; [ ngi ];
+  };
+}
diff --git a/pkgs/top-level/python-packages.nix b/pkgs/top-level/python-packages.nix
index 6efdeab77a55..03e48c8041f3 100644
--- a/pkgs/top-level/python-packages.nix
+++ b/pkgs/top-level/python-packages.nix
@@ -5661,6 +5661,8 @@ self: super: with self; {
 
   energyzero = callPackage ../development/python-modules/energyzero { };
 
+  enforced-permissions = callPackage ../development/python-modules/enforced-permissions { };
+
   enlighten = callPackage ../development/python-modules/enlighten { };
 
   enocean-async = callPackage ../development/python-modules/enocean-async { };
