From: "Ben Darwin" <bcdarwin@gmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/3] python313Packages.pyjpegls: init at 1.5.1
Date: Sat, 16 Aug 2025 15:28:43 +0000
Message-ID: <434259.patch.6ab2bd99d9fc@nixpkgs.nixlore.dev>
In-Reply-To: <434259@nixpkgs.nixlore.dev>
References: <434259@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/434259/commits/6ab2bd99d9fc333a87dd3e48f9057821a1888476
X-GitHub-Login: bcdarwin
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 .../python-modules/pyjpegls/default.nix       | 55 +++++++++++++++++++
 pkgs/top-level/python-packages.nix            |  2 +
 2 files changed, 57 insertions(+)
 create mode 100644 pkgs/development/python-modules/pyjpegls/default.nix

diff --git a/pkgs/development/python-modules/pyjpegls/default.nix b/pkgs/development/python-modules/pyjpegls/default.nix
new file mode 100644
index 000000000000..8e36ceffa59c
--- /dev/null
+++ b/pkgs/development/python-modules/pyjpegls/default.nix
@@ -0,0 +1,55 @@
+{
+  lib,
+  buildPythonPackage,
+  fetchFromGitHub,
+  charls,
+  cython,
+  numpy,
+  pillow,
+  setuptools,
+  pytestCheckHook,
+}:
+
+buildPythonPackage rec {
+  pname = "pyjpegls";
+  version = "1.5.1";
+  pyproject = true;
+
+  src = fetchFromGitHub {
+    owner = "pydicom";
+    repo = "pyjpegls";
+    tag = "v${version}";
+    hash = "sha256-ha/nYvfzgoZDpVolMKMG9ZXqojy6x/2oPcvbWDvdKk4=";
+  };
+
+  # replace vendored 'charls' submodule with Nixpkgs's:
+  postPatch = ''
+    rmdir lib/charls
+    cp -ar ${charls.src} lib/charls
+  '';
+
+  pythonRelaxDeps = [ "numpy" ];
+
+  build-system = [
+    cython
+    numpy
+    setuptools
+  ];
+
+  dependencies = [
+    numpy
+    pillow
+  ];
+
+  pythonImportsCheck = [ "jpeg_ls" ];
+
+  nativeCheckInputs = [ pytestCheckHook ];
+
+  meta = {
+    description = "JPEG-LS for Python via CharLS C++ Library";
+    homepage = "https://github.com/pydicom/pyjpegls";
+    changelog = "https://github.com/pydicom/pyjpegls/releases/tag/v${src.tag}";
+    license = lib.licenses.mit;
+    maintainers = with lib.maintainers; [ bcdarwin ];
+  };
+}
diff --git a/pkgs/top-level/python-packages.nix b/pkgs/top-level/python-packages.nix
index 736a0186fa96..b4c2b0819ff0 100644
--- a/pkgs/top-level/python-packages.nix
+++ b/pkgs/top-level/python-packages.nix
@@ -13102,6 +13102,8 @@ self: super: with self; {
 
   pyjnius = callPackage ../development/python-modules/pyjnius { };
 
+  pyjpegls = callPackage ../development/python-modules/pyjpegls { };
+
   pyjson5 = callPackage ../development/python-modules/pyjson5 { };
 
   pyjsparser = callPackage ../development/python-modules/pyjsparser { };
