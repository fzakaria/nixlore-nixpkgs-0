From: "Luflosi" <luflosi@luflosi.de>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] python3Packages.python-redmine: init at 2.5.0
Date: Tue, 08 Dec 2026 14:14:37 +0000
Message-ID: <599324.patch.2170e7070dde@nixpkgs.nixlore.dev>
In-Reply-To: <599324@nixpkgs.nixlore.dev>
References: <599324@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/599324/commits/2170e7070dde9ac592eb9cba2befe5c4516bf86f
X-GitHub-Login: Luflosi
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Assisted-By: nix-init
---
 .../python-modules/python-redmine/default.nix | 50 +++++++++++++++++++
 pkgs/top-level/python-packages.nix            |  2 +
 2 files changed, 52 insertions(+)
 create mode 100644 pkgs/development/python-modules/python-redmine/default.nix

diff --git a/pkgs/development/python-modules/python-redmine/default.nix b/pkgs/development/python-modules/python-redmine/default.nix
new file mode 100644
index 000000000000..3d19a6e3af83
--- /dev/null
+++ b/pkgs/development/python-modules/python-redmine/default.nix
@@ -0,0 +1,50 @@
+{
+  lib,
+  buildPythonPackage,
+  fetchFromGitHub,
+  setuptools,
+  requests,
+  pytest-cov-stub,
+  pytestCheckHook,
+  nix-update-script,
+}:
+
+buildPythonPackage (finalAttrs: {
+  pname = "python-redmine";
+  version = "2.5.0";
+  pyproject = true;
+
+  src = fetchFromGitHub {
+    owner = "maxtepkeev";
+    repo = "python-redmine";
+    tag = "v${finalAttrs.version}";
+    hash = "sha256-VgTiD4iC5FfrTlLaOz6IvQDs4NQM7HDVP5CNBnBP0vk=";
+  };
+
+  build-system = [
+    setuptools
+  ];
+
+  dependencies = [
+    requests
+  ];
+
+  nativeCheckInputs = [
+    pytest-cov-stub
+    pytestCheckHook
+  ];
+
+  pythonImportsCheck = [ "redminelib" ];
+
+  passthru.updateScript = nix-update-script { };
+
+  meta = {
+    description = "Library for communicating with a Redmine project management application";
+    homepage = "https://github.com/maxtepkeev/python-redmine";
+    changelog = "https://github.com/maxtepkeev/python-redmine/blob/${finalAttrs.src.tag}/CHANGELOG.rst";
+    license = lib.licenses.asl20;
+    maintainers = with lib.maintainers; [
+      Luflosi
+    ];
+  };
+})
diff --git a/pkgs/top-level/python-packages.nix b/pkgs/top-level/python-packages.nix
index 0e7fd0811c60..e7def2ffd88d 100644
--- a/pkgs/top-level/python-packages.nix
+++ b/pkgs/top-level/python-packages.nix
@@ -17573,6 +17573,8 @@ self: super: with self; {
 
   python-redis-lock = callPackage ../development/python-modules/python-redis-lock { };
 
+  python-redmine = callPackage ../development/python-modules/python-redmine { };
+
   python-registry = callPackage ../development/python-modules/python-registry { };
 
   python-resize-image = callPackage ../development/python-modules/python-resize-image { };
