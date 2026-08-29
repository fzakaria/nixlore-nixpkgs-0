From: "Michael Daniels" <mdaniels5757@gmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/3] python3Packages.py-build-cmake: init at 0.5.1
Date: Sat, 29 Aug 2026 23:08:05 +0000
Message-ID: <557844.patch.2db6bcd16665@nixpkgs.nixlore.dev>
In-Reply-To: <557844@nixpkgs.nixlore.dev>
References: <557844@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/557844/commits/2db6bcd16665551d10a0ca7fbc46b5e5234612c5
X-GitHub-Login: mdaniels5757
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 .../python-modules/py-build-cmake/default.nix | 70 +++++++++++++++++++
 pkgs/top-level/python-packages.nix            |  2 +
 2 files changed, 72 insertions(+)
 create mode 100644 pkgs/development/python-modules/py-build-cmake/default.nix

diff --git a/pkgs/development/python-modules/py-build-cmake/default.nix b/pkgs/development/python-modules/py-build-cmake/default.nix
new file mode 100644
index 000000000000..cf83288f211f
--- /dev/null
+++ b/pkgs/development/python-modules/py-build-cmake/default.nix
@@ -0,0 +1,70 @@
+{
+  buildPythonPackage,
+  click,
+  distlib,
+  fetchFromGitHub,
+  jinja2,
+  lark,
+  lib,
+  nox,
+  packaging,
+  pkgsHostTarget,
+  pyproject-metadata,
+  pytestCheckHook,
+  versionCheckHook,
+}:
+
+buildPythonPackage (finalAttrs: {
+  pname = "py-build-cmake";
+  version = "0.5.1";
+  pyproject = true;
+
+  src = fetchFromGitHub {
+    owner = "tttapa";
+    repo = "py-build-cmake";
+    tag = finalAttrs.version;
+    hash = "sha256-Dhrj0REtZJKXA6dufgXyuGReMyhd5sU9ExKCZbZavrE=";
+  };
+
+  postPatch = ''
+    substituteInPlace pyproject.toml --replace-fail 'pyproject-metadata~=0.9.1' 'pyproject-metadata'
+
+    # Don't expect cmake to be on the PATH
+    substituteInPlace src/py_build_cmake/{build.py,commands/cmake.py} \
+      --replace-fail 'Path("cmake")' 'Path("${lib.getExe pkgsHostTarget.cmake}")'
+    substituteInPlace src/py_build_cmake/commands/try_run.py \
+      --replace-fail 'check_program_version("cmake"' 'check_program_version("${lib.getExe pkgsHostTarget.cmake}"'
+  '';
+
+  build-system = [
+    distlib
+    lark
+    packaging
+    pyproject-metadata
+  ];
+
+  dependencies = [
+    click
+    distlib
+    lark
+    packaging
+    pyproject-metadata
+  ];
+
+  nativeCheckInputs = [
+    jinja2
+    nox
+    pytestCheckHook
+    versionCheckHook
+  ];
+
+  pythonImportsCheck = [ "py_build_cmake" ];
+
+  meta = {
+    description = "PEP 517 build backend for Python packages with extensions built with CMake";
+    homepage = "https://github.com/tttapa/py-build-cmake";
+    mainProgram = "py-build-cmake";
+    maintainers = with lib.maintainers; [ mdaniels5757 ];
+    license = lib.licenses.mit;
+  };
+})
diff --git a/pkgs/top-level/python-packages.nix b/pkgs/top-level/python-packages.nix
index 560585ddbb5c..b87064661c59 100644
--- a/pkgs/top-level/python-packages.nix
+++ b/pkgs/top-level/python-packages.nix
@@ -14174,6 +14174,8 @@ self: super: with self; {
 
   py-bip39-bindings = callPackage ../development/python-modules/py-bip39-bindings { };
 
+  py-build-cmake = callPackage ../development/python-modules/py-build-cmake { };
+
   py-canary = callPackage ../development/python-modules/py-canary { };
 
   py-ccm15 = callPackage ../development/python-modules/py-ccm15 { };
