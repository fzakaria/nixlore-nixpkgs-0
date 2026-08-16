From: "Fabian Affolter" <mail@fabian-affolter.ch>
To: nixpkgs@nixlore.dev
Subject: [PATCH 04/11] python3Packages.pyduktape2: init at 0.5.0
Date: Sun, 16 Aug 2026 22:53:46 +0000
Message-ID: <553463.patch.665f0935818e@nixpkgs.nixlore.dev>
In-Reply-To: <553463@nixpkgs.nixlore.dev>
References: <553463@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/553463/commits/665f0935818ec2c4dfbec8a88dcb9a09b7aae36c
X-GitHub-Login: fabaff
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Embed the Duktape JS interpreter in Python

https://github.com/phith0n/pyduktape2
---
 .../python-modules/pyduktape2/default.nix     | 43 +++++++++++++++++++
 pkgs/top-level/python-packages.nix            |  2 +
 2 files changed, 45 insertions(+)
 create mode 100644 pkgs/development/python-modules/pyduktape2/default.nix

diff --git a/pkgs/development/python-modules/pyduktape2/default.nix b/pkgs/development/python-modules/pyduktape2/default.nix
new file mode 100644
index 000000000000..c9541401af15
--- /dev/null
+++ b/pkgs/development/python-modules/pyduktape2/default.nix
@@ -0,0 +1,43 @@
+{
+  lib,
+  buildPythonPackage,
+  cython,
+  fetchFromGitHub,
+  nix-update-script,
+  pytestCheckHook,
+  setuptools,
+}:
+
+buildPythonPackage (finalAttrs: {
+  pname = "pyduktape2";
+  version = "0.5.0";
+  pyproject = true;
+
+  __structuredAttrs = true;
+
+  src = fetchFromGitHub {
+    owner = "phith0n";
+    repo = "pyduktape2";
+    tag = finalAttrs.version;
+    hash = "sha256-bRslal156vxCP0vyDK/FdqY/Bx9++4aoXXieIGI3x14=";
+  };
+
+  build-system = [
+    cython
+    setuptools
+  ];
+
+  nativeCheckInputs = [ pytestCheckHook ];
+
+  pythonImportsCheck = [ "pyduktape2" ];
+
+  passthru.updateScript = nix-update-script { };
+
+  meta = {
+    description = "Embed the Duktape JS interpreter in Python";
+    homepage = "https://github.com/phith0n/pyduktape2";
+    changelog = "https://github.com/phith0n/pyduktape2/releases/tag/${finalAttrs.src.tag}";
+    license = lib.licenses.gpl2Only;
+    maintainers = with lib.maintainers; [ fab ];
+  };
+})
diff --git a/pkgs/top-level/python-packages.nix b/pkgs/top-level/python-packages.nix
index 47a3be6e45d9..60c9c878bfc2 100644
--- a/pkgs/top-level/python-packages.nix
+++ b/pkgs/top-level/python-packages.nix
@@ -14750,6 +14750,8 @@ self: super: with self; {
 
   pyduke-energy = callPackage ../development/python-modules/pyduke-energy { };
 
+  pyduktape2 = callPackage ../development/python-modules/pyduktape2 { };
+
   pyduotecno = callPackage ../development/python-modules/pyduotecno { };
 
   pydy = callPackage ../development/python-modules/pydy { };
