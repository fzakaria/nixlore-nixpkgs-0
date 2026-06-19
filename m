From: "eljamm" <fedi.jamoussi@protonmail.ch>
To: nixpkgs@nixlore.dev
Subject: [PATCH 06/20] python3Packages.django-npm-mjs: init at 4.1.1
Date: Fri, 19 Jun 2026 10:45:19 +0000
Message-ID: <533259.patch.9a17c97f760b@nixpkgs.nixlore.dev>
In-Reply-To: <533259@nixpkgs.nixlore.dev>
References: <533259@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/533259/commits/9a17c97f760bab7b7288f800d6e5a4f2eca3f9af
X-GitHub-Login: eljamm
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 .../python-modules/django-npm-mjs/default.nix | 57 +++++++++++++++++++
 pkgs/top-level/python-packages.nix            |  2 +
 2 files changed, 59 insertions(+)
 create mode 100644 pkgs/development/python-modules/django-npm-mjs/default.nix

diff --git a/pkgs/development/python-modules/django-npm-mjs/default.nix b/pkgs/development/python-modules/django-npm-mjs/default.nix
new file mode 100644
index 000000000000..6d58ce79b36d
--- /dev/null
+++ b/pkgs/development/python-modules/django-npm-mjs/default.nix
@@ -0,0 +1,57 @@
+{
+  lib,
+  buildPythonPackage,
+  fetchFromGitHub,
+
+  # build-system
+  setuptools,
+
+  # dependencies
+  django,
+
+  # tests
+  pytestCheckHook,
+}:
+
+buildPythonPackage (finalAttrs: {
+  pname = "django-npm-mjs";
+  version = "4.1.1";
+  pyproject = true;
+  __structuredAttrs = true;
+
+  src = fetchFromGitHub {
+    owner = "fiduswriter";
+    repo = "django-npm-mjs";
+    tag = "v${finalAttrs.version}";
+    hash = "sha256-KkJmze/KWALURamfiM2P+sIi7xaz8izEUqxCEf+jONo=";
+  };
+
+  postPatch = ''
+    substituteInPlace pyproject.toml \
+      --replace-fail "setuptools>=82.0.1" "setuptools"
+  '';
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
+    "npm_mjs"
+  ];
+
+  nativeCheckInputs = [
+    pytestCheckHook
+  ];
+
+  meta = {
+    description = "Django package to take care of npm.js ES2016+ dependencies";
+    homepage = "https://github.com/fiduswriter/django-npm-mjs";
+    license = lib.licenses.lgpl3Plus;
+    maintainers = with lib.maintainers; [ eljamm ];
+    teams = with lib.teams; [ ngi ];
+  };
+})
diff --git a/pkgs/top-level/python-packages.nix b/pkgs/top-level/python-packages.nix
index 82ded0bdf212..73d0aa1b1a27 100644
--- a/pkgs/top-level/python-packages.nix
+++ b/pkgs/top-level/python-packages.nix
@@ -4342,6 +4342,8 @@ self: super: with self; {
     callPackage ../development/python-modules/django-ninja-cursor-pagination
       { };
 
+  django-npm-mjs = callPackage ../development/python-modules/django-npm-mjs { };
+
   django-oauth-toolkit = callPackage ../development/python-modules/django-oauth-toolkit { };
 
   django-organizations = callPackage ../development/python-modules/django-organizations { };
