From: "Kerstin Humm" <kerstin@erictapen.name>
To: nixpkgs@nixlore.dev
Subject: [PATCH 08/13] python3Packages.wtforms: introduce separate package for 3.3.x
Date: Sat, 31 Oct 2026 18:52:23 +0000
Message-ID: <581494.patch.51b3d54c6637@nixpkgs.nixlore.dev>
In-Reply-To: <581494@nixpkgs.nixlore.dev>
References: <581494@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/581494/commits/51b3d54c6637f2c5224bf2fa4b8a46e7f46e7562
X-GitHub-Login: erictapen
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

https://github.com/NixOS/nixpkgs/pull/578423 shows that wtforms 3.3
introduces a lot of breakage, but also canaille and its dependencies need it.
---
 .../python-modules/wtforms/3_3.nix            | 58 +++++++++++++++++++
 pkgs/top-level/python-packages.nix            |  2 +
 2 files changed, 60 insertions(+)
 create mode 100644 pkgs/development/python-modules/wtforms/3_3.nix

diff --git a/pkgs/development/python-modules/wtforms/3_3.nix b/pkgs/development/python-modules/wtforms/3_3.nix
new file mode 100644
index 000000000000..b73bad7f1a9e
--- /dev/null
+++ b/pkgs/development/python-modules/wtforms/3_3.nix
@@ -0,0 +1,58 @@
+{
+  lib,
+  buildPythonPackage,
+  fetchFromGitHub,
+
+  # build-system
+  babel,
+  hatchling,
+  setuptools,
+
+  # dependencies
+  markupsafe,
+
+  # optional-dependencies
+  email-validator,
+
+  # tests
+  pytestCheckHook,
+}:
+
+buildPythonPackage (finalAttrs: {
+  pname = "wtforms";
+  version = "3.3.1";
+  pyproject = true;
+
+  src = fetchFromGitHub {
+    owner = "wtforms";
+    repo = "wtforms";
+    tag = finalAttrs.version;
+    hash = "sha256-4UmvzAcEt+dsXLGfAHgG/uN4QEh9uQvMgrjWJn65wIE=";
+  };
+
+  build-system = [
+    babel
+    hatchling
+    setuptools
+  ];
+
+  dependencies = [ markupsafe ];
+
+  optional-dependencies = {
+    email = [ email-validator ];
+  };
+
+  nativeCheckInputs = [
+    pytestCheckHook
+  ]
+  ++ lib.concatAttrValues finalAttrs.passthru.optional-dependencies;
+
+  pythonImportsCheck = [ "wtforms" ];
+
+  meta = {
+    description = "Flexible forms validation and rendering library for Python";
+    homepage = "https://github.com/wtforms/wtforms";
+    changelog = "https://github.com/wtforms/wtforms/blob/${finalAttrs.src.tag}/CHANGES.rst";
+    license = lib.licenses.bsd3;
+  };
+})
diff --git a/pkgs/top-level/python-packages.nix b/pkgs/top-level/python-packages.nix
index 9b8bfb7ab135..6a10200c491a 100644
--- a/pkgs/top-level/python-packages.nix
+++ b/pkgs/top-level/python-packages.nix
@@ -22991,6 +22991,8 @@ self: super: with self; {
 
   wtforms-sqlalchemy = callPackage ../development/python-modules/wtforms-sqlalchemy { };
 
+  wtforms_3_3 = callPackage ../development/python-modules/wtforms/3_3.nix { };
+
   wunsen = callPackage ../development/python-modules/wunsen { };
 
   wurlitzer = callPackage ../development/python-modules/wurlitzer { };
