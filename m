From: "Jamie Magee" <jamie.magee@gmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/2] python3Packages.numato-gpio: init at 0.14.0
Date: Wed, 20 Aug 2025 06:31:39 +0000
Message-ID: <435189.patch.e5a5b0de7dad@nixpkgs.nixlore.dev>
In-Reply-To: <435189@nixpkgs.nixlore.dev>
References: <435189@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/435189/commits/e5a5b0de7dad339f23e30a061551d545a7340c93
X-GitHub-Login: JamieMagee
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 .../python-modules/numato-gpio/default.nix    | 52 +++++++++++++++++++
 pkgs/top-level/python-packages.nix            |  2 +
 2 files changed, 54 insertions(+)
 create mode 100644 pkgs/development/python-modules/numato-gpio/default.nix

diff --git a/pkgs/development/python-modules/numato-gpio/default.nix b/pkgs/development/python-modules/numato-gpio/default.nix
new file mode 100644
index 000000000000..126e3993635d
--- /dev/null
+++ b/pkgs/development/python-modules/numato-gpio/default.nix
@@ -0,0 +1,52 @@
+{
+  lib,
+  buildPythonPackage,
+  fetchFromGitHub,
+  hatchling,
+  pyserial,
+  rich,
+  pytestCheckHook,
+}:
+
+buildPythonPackage rec {
+  pname = "numato-gpio";
+  version = "0.14.0";
+  pyproject = true;
+
+  src = fetchFromGitHub {
+    owner = "clssn";
+    repo = "numato-gpio";
+    tag = "v${version}";
+    hash = "sha256-9kbPEtJOQhCxYh8cjyCAufV63mV7ZF1x7CdUyJLfqII=";
+  };
+
+  build-system = [
+    hatchling
+  ];
+
+  dependencies = [
+    pyserial
+    rich
+  ];
+
+  nativeCheckInputs = [
+    pytestCheckHook
+  ];
+
+  disabledTests = [
+    # Exclude system tests that require hardware
+    "sys_tests"
+  ];
+
+  pythonImportsCheck = [
+    "numato_gpio"
+  ];
+
+  meta = {
+    description = "Python API for Numato GPIO Expanders";
+    homepage = "https://github.com/clssn/numato-gpio";
+    changelog = "https://github.com/clssn/numato-gpio/releases/tag/${src.tag}";
+    license = lib.licenses.mit;
+    maintainers = [ lib.maintainers.jamiemagee ];
+  };
+}
diff --git a/pkgs/top-level/python-packages.nix b/pkgs/top-level/python-packages.nix
index c2df3ddcf44b..9882a2f5d200 100644
--- a/pkgs/top-level/python-packages.nix
+++ b/pkgs/top-level/python-packages.nix
@@ -10577,6 +10577,8 @@ self: super: with self; {
 
   num2words = callPackage ../development/python-modules/num2words { };
 
+  numato-gpio = callPackage ../development/python-modules/numato-gpio { };
+
   numba = callPackage ../development/python-modules/numba { inherit (pkgs.config) cudaSupport; };
 
   numba-scipy = callPackage ../development/python-modules/numba-scipy { };
