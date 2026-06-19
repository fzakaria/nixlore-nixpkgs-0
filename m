From: "eljamm" <fedi.jamoussi@protonmail.ch>
To: nixpkgs@nixlore.dev
Subject: [PATCH 07/20] python3Packages.django-loginas: init at 0.3.14
Date: Fri, 19 Jun 2026 10:45:20 +0000
Message-ID: <533259.patch.60e19c8c4c07@nixpkgs.nixlore.dev>
In-Reply-To: <533259@nixpkgs.nixlore.dev>
References: <533259@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/533259/commits/60e19c8c4c07bd365294ed14da0dc8533177f4e0
X-GitHub-Login: eljamm
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 .../python-modules/django-loginas/default.nix | 53 +++++++++++++++++++
 pkgs/top-level/python-packages.nix            |  2 +
 2 files changed, 55 insertions(+)
 create mode 100644 pkgs/development/python-modules/django-loginas/default.nix

diff --git a/pkgs/development/python-modules/django-loginas/default.nix b/pkgs/development/python-modules/django-loginas/default.nix
new file mode 100644
index 000000000000..793400611963
--- /dev/null
+++ b/pkgs/development/python-modules/django-loginas/default.nix
@@ -0,0 +1,53 @@
+{
+  lib,
+  buildPythonPackage,
+  fetchFromGitHub,
+
+  # build-system
+  setuptools,
+
+  # tests
+  django,
+}:
+
+buildPythonPackage (finalAttrs: {
+  pname = "django-loginas";
+  version = "0.3.14";
+  pyproject = true;
+  __structuredAttrs = true;
+
+  src = fetchFromGitHub {
+    owner = "skorokithakis";
+    repo = "django-loginas";
+    tag = "v${finalAttrs.version}";
+    hash = "sha256-Fwb9d7Ejsg2/OzCQJxqhrbjfJIaKUg4rJIR1a3dNgUA=";
+  };
+
+  build-system = [
+    setuptools
+  ];
+
+  pythonImportsCheck = [
+    "loginas"
+  ];
+
+  nativeCheckInputs = [
+    django
+  ];
+
+  checkPhase = ''
+    runHook preCheck
+
+    python loginas/tests/manage.py test tests --verbosity=2
+
+    runHook postCheck
+  '';
+
+  meta = {
+    description = "'Log in as user' for the Django admin";
+    homepage = "https://github.com/skorokithakis/django-loginas";
+    changelog = "https://github.com/skorokithakis/django-loginas/blob/${finalAttrs.src.rev}/CHANGELOG.md";
+    license = lib.licenses.bsd3;
+    maintainers = with lib.maintainers; [ eljamm ];
+  };
+})
diff --git a/pkgs/top-level/python-packages.nix b/pkgs/top-level/python-packages.nix
index 73d0aa1b1a27..314dfb4b5999 100644
--- a/pkgs/top-level/python-packages.nix
+++ b/pkgs/top-level/python-packages.nix
@@ -4304,6 +4304,8 @@ self: super: with self; {
     callPackage ../development/python-modules/django-login-required-middleware
       { };
 
+  django-loginas = callPackage ../development/python-modules/django-loginas { };
+
   django-ltree = callPackage ../development/python-modules/django-ltree { };
 
   django-mailbox = callPackage ../development/python-modules/django-mailbox { };
