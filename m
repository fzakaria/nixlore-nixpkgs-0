From: "David Wolff" <nixpkgs@dav.dev>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/5] python3Packages.django-decorator-include: init at 3.5
Date: Wed, 18 Mar 2026 15:08:33 +0000
Message-ID: <501051.patch.517f5423acf1@nixpkgs.nixlore.dev>
In-Reply-To: <501051@nixpkgs.nixlore.dev>
References: <501051@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/501051/commits/517f5423acf12088aebc29c490979a78670f31ab
X-GitHub-Login: dav-wolff
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 .../django-decorator-include/default.nix      | 45 +++++++++++++++++++
 pkgs/top-level/python-packages.nix            |  2 +
 2 files changed, 47 insertions(+)
 create mode 100644 pkgs/development/python-modules/django-decorator-include/default.nix

diff --git a/pkgs/development/python-modules/django-decorator-include/default.nix b/pkgs/development/python-modules/django-decorator-include/default.nix
new file mode 100644
index 000000000000..3679e8062cba
--- /dev/null
+++ b/pkgs/development/python-modules/django-decorator-include/default.nix
@@ -0,0 +1,45 @@
+{
+  lib,
+  buildPythonPackage,
+  fetchFromGitHub,
+  flit-scm,
+  django,
+  django-appconf,
+}:
+buildPythonPackage (finalAttrs: {
+  pname = "django-decorator-include";
+  version = "3.5";
+  pyproject = true;
+
+  src = fetchFromGitHub {
+    owner = "twidi";
+    repo = "django-decorator-include";
+    tag = finalAttrs.version;
+    hash = "sha256-6YaDDCM2nrOuiMwvR2pQopOejlU2S4Qq8ct7yPP159E=";
+  };
+
+  build-system = [ flit-scm ];
+
+  dependencies = [
+    django
+    django-appconf
+  ];
+
+  checkPhase = ''
+    runHook preCheck
+    ./runtests.sh
+    runHook postCheck
+  '';
+
+  pythonImportsCheck = [
+    "decorator_include"
+  ];
+
+  meta = {
+    description = "Include Django URL patterns with decorators";
+    homepage = "https://github.com/twidi/django-decorator-include";
+    changelog = "https://github.com/twidi/django-decorator-include/blob/${finalAttrs.src.tag}/CHANGELOG.rst";
+    license = lib.licenses.bsd2;
+    maintainers = with lib.maintainers; [ dav-wolff ];
+  };
+})
diff --git a/pkgs/top-level/python-packages.nix b/pkgs/top-level/python-packages.nix
index 6c0fa85bee09..c82aac46d804 100644
--- a/pkgs/top-level/python-packages.nix
+++ b/pkgs/top-level/python-packages.nix
@@ -4703,6 +4703,8 @@ self: super: with self; {
 
   django-debug-toolbar = callPackage ../development/python-modules/django-debug-toolbar { };
 
+  django-decorator-include = callPackage ../development/python-modules/django-decorator-include { };
+
   django-dynamic-preferences =
     callPackage ../development/python-modules/django-dynamic-preferences
       { };
