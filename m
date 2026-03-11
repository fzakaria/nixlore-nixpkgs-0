From: "Tristan Ross" <tristan.ross@determinate.systems>
To: nixpkgs@nixlore.dev
Subject: [PATCH 3/5] pythonPackages.django-braces: init 1.17.0
Date: Wed, 11 Mar 2026 22:24:05 +0000
Message-ID: <499057.patch.8c40726c09c7@nixpkgs.nixlore.dev>
In-Reply-To: <499057@nixpkgs.nixlore.dev>
References: <499057@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/499057/commits/8c40726c09c75f8ba5f05b01b56883440fef3056
X-GitHub-Login: RossComputerGuy
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 .../python-modules/django-braces/default.nix  | 34 +++++++++++++++++++
 pkgs/top-level/python-packages.nix            |  2 ++
 2 files changed, 36 insertions(+)
 create mode 100644 pkgs/development/python-modules/django-braces/default.nix

diff --git a/pkgs/development/python-modules/django-braces/default.nix b/pkgs/development/python-modules/django-braces/default.nix
new file mode 100644
index 000000000000..b972853a574a
--- /dev/null
+++ b/pkgs/development/python-modules/django-braces/default.nix
@@ -0,0 +1,34 @@
+{
+  lib,
+  fetchFromGitHub,
+  buildPythonPackage,
+  setuptools,
+  django,
+}:
+buildPythonPackage (finalAttrs: {
+  pname = "django-braces";
+  version = "1.17.0";
+  pyproject = true;
+
+  src = fetchFromGitHub {
+    owner = "brack3t";
+    repo = "django-braces";
+    tag = "v${finalAttrs.version}";
+    hash = "sha256-IWw3jBDosxkHCRqEFppNLCnrBH5qu873y38mPBTG56A=";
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
+  meta = {
+    description = "Reusable, generic mixins for Django";
+    license = lib.licenses.bsd3;
+    homepage = "https://github.com/brack3t/django-braces";
+    maintainers = with lib.maintainers; [ RossComputerGuy ];
+  };
+})
diff --git a/pkgs/top-level/python-packages.nix b/pkgs/top-level/python-packages.nix
index 891cce0e74ab..dd5588afff96 100644
--- a/pkgs/top-level/python-packages.nix
+++ b/pkgs/top-level/python-packages.nix
@@ -4102,6 +4102,8 @@ self: super: with self; {
 
   django-bootstrap5 = callPackage ../development/python-modules/django-bootstrap5 { };
 
+  django-braces = callPackage ../development/python-modules/django-braces { };
+
   django-cachalot = callPackage ../development/python-modules/django-cachalot { };
 
   django-cache-memoize = callPackage ../development/python-modules/django-cache-memoize { };
