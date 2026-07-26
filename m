From: "Timo Gottszky" <timogottszky+git@gmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] python3Packages.pyexiv2: init at 2.16.0
Date: Sun, 26 Jul 2026 18:34:30 +0000
Message-ID: <546026.patch.4c8b30e2ecdf@nixpkgs.nixlore.dev>
In-Reply-To: <546026@nixpkgs.nixlore.dev>
References: <546026@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/546026/commits/4c8b30e2ecdf940b303de76a4c1e7f2d22e0ae6c
X-GitHub-Login: Ambossmann
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 .../python-modules/pyexiv2/default.nix        | 66 +++++++++++++++++++
 pkgs/top-level/python-packages.nix            |  2 +
 2 files changed, 68 insertions(+)
 create mode 100644 pkgs/development/python-modules/pyexiv2/default.nix

diff --git a/pkgs/development/python-modules/pyexiv2/default.nix b/pkgs/development/python-modules/pyexiv2/default.nix
new file mode 100644
index 000000000000..07a20eb33c29
--- /dev/null
+++ b/pkgs/development/python-modules/pyexiv2/default.nix
@@ -0,0 +1,66 @@
+{
+  lib,
+  stdenv,
+  buildPythonPackage,
+  fetchFromGitHub,
+  pytestCheckHook,
+  setuptools,
+  pybind11,
+  psutil,
+  pkgs,
+}:
+
+buildPythonPackage (finalAttrs: {
+  pname = "pyexiv2";
+  version = "2.16.0";
+  pyproject = true;
+  __structuredAttrs = true;
+
+  src = fetchFromGitHub {
+    owner = "LeoHsiao1";
+    repo = "pyexiv2";
+    tag = "v${finalAttrs.version}";
+    hash = "sha256-FH5nbbh0vaErJzBl6L2HPh0SQXkQ558abTBml7nSLU8=";
+  };
+
+  build-system = [
+    setuptools
+  ];
+
+  buildInputs = [
+    pybind11
+    pkgs.exiv2
+  ];
+
+  preBuild = ''
+    ln -s ${lib.getLib pkgs.exiv2}/lib/libexiv2${stdenv.hostPlatform.extensions.sharedLibrary} pyexiv2/lib/libexiv2${stdenv.hostPlatform.extensions.sharedLibrary}
+  '';
+
+  nativeCheckInputs = [
+    pytestCheckHook
+    psutil
+  ];
+
+  # Remove source to prevent it trying to import from it instead of the built package
+  preCheck = ''
+    shopt -s extglob
+    rm -r pyexiv2/!(tests)
+  '';
+
+  disabledTests = [
+    # Asserts a specific exiv2 version
+    "test_version"
+  ];
+
+  pythonImportsCheck = [
+    "pyexiv2"
+  ];
+
+  meta = {
+    description = "Python library for reading and writing image metadata, including EXIF, IPTC, XMP, ICC Profile";
+    homepage = "https://github.com/LeoHsiao1/pyexiv2";
+    changelog = "https://github.com/LeoHsiao1/pyexiv2/releases/tag/v${finalAttrs.version}";
+    license = lib.licenses.gpl3Only;
+    maintainers = with lib.maintainers; [ ambossmann ];
+  };
+})
diff --git a/pkgs/top-level/python-packages.nix b/pkgs/top-level/python-packages.nix
index 2b5a87b09493..d4a5bf87c82b 100644
--- a/pkgs/top-level/python-packages.nix
+++ b/pkgs/top-level/python-packages.nix
@@ -14523,6 +14523,8 @@ self: super: with self; {
 
   pyexiftool = callPackage ../development/python-modules/pyexiftool { };
 
+  pyexiv2 = callPackage ../development/python-modules/pyexiv2 { };
+
   pyexpect = callPackage ../development/python-modules/pyexpect { };
 
   pyexploitdb = callPackage ../development/python-modules/pyexploitdb { };
