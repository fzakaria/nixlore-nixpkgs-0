From: "Hythera" <87016780+Hythera@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 2/2] python3Packages.opernfermion: init at 1.7.1
Date: Mon, 13 Apr 2026 17:06:38 +0000
Message-ID: <509629.patch.6d16b04e49db@nixpkgs.nixlore.dev>
In-Reply-To: <509629@nixpkgs.nixlore.dev>
References: <509629@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/509629/commits/6d16b04e49db9f78d07aa4de9d9ab21587f3d8ca
X-GitHub-Login: Hythera
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 .../python-modules/openfermion/default.nix    | 84 +++++++++++++++++++
 pkgs/top-level/python-packages.nix            |  2 +
 2 files changed, 86 insertions(+)
 create mode 100644 pkgs/development/python-modules/openfermion/default.nix

diff --git a/pkgs/development/python-modules/openfermion/default.nix b/pkgs/development/python-modules/openfermion/default.nix
new file mode 100644
index 000000000000..8a556af64dec
--- /dev/null
+++ b/pkgs/development/python-modules/openfermion/default.nix
@@ -0,0 +1,84 @@
+{
+  buildPythonPackage,
+  cirq-core,
+  deprecation,
+  fetchFromGitHub,
+  h5py,
+  lib,
+  nbformat,
+  networkx,
+  numpy,
+  pubchempy,
+  pytestCheckHook,
+  requests,
+  setuptools,
+  scipy,
+  sympy,
+}:
+
+buildPythonPackage (finalAttrs: {
+  pname = "openfermion";
+  version = "1.7.1";
+  pyproject = true;
+
+  src = fetchFromGitHub {
+    owner = "quantumlib";
+    repo = "OpenFermion";
+    tag = "v${finalAttrs.version}";
+    hash = "sha256-rUTAvijAXPD3kTj44Ban4h9gYkr4TtiGOEk/Ft/PT0g=";
+  };
+
+  postPatch = ''
+    # Required for pytest markers to work
+    cp dev_tools/conf/pytest.ini pytest.ini
+  '';
+
+  build-system = [ setuptools ];
+
+  dependencies = [
+    cirq-core
+    deprecation
+    h5py
+    networkx
+    numpy
+    pubchempy
+    requests
+    scipy
+    sympy
+  ];
+
+  nativeCheckInputs = [
+    nbformat
+    pytestCheckHook
+  ];
+
+  disabledTests = [
+    # Require Network
+    "test_helium"
+    "test_none"
+    "test_water"
+    "test_water_2d"
+    # ValueError
+    "test_dissolve"
+    "test_transform"
+    "test_bravyi_kitaev"
+    "test_checksum_code"
+    "test_interleaved_code"
+    "test_jordan_wigner"
+    "test_parity_code"
+    "test_tranform_function"
+    "test_weight_one_binary_addressing_code"
+    "test_weight_one_segment_code"
+    "test_weight_two_segment_code"
+  ];
+
+  pythonImportsCheck = [ "openfermion" ];
+
+  meta = {
+    changelog = "https://github.com/quantumlib/OpenFermion/releases/tag/v${finalAttrs.version}";
+    description = "Python package for compiling and analyzing quantum algorithms to simulate electronic structures";
+    homepage = "https://quantumai.google/openfermion";
+    license = lib.licenses.apsl20;
+    maintainers = with lib.maintainers; [ hythera ];
+  };
+})
diff --git a/pkgs/top-level/python-packages.nix b/pkgs/top-level/python-packages.nix
index 20e3101c67bd..1fd700670218 100644
--- a/pkgs/top-level/python-packages.nix
+++ b/pkgs/top-level/python-packages.nix
@@ -11584,6 +11584,8 @@ self: super: with self; {
 
   openevsewifi = callPackage ../development/python-modules/openevsewifi { };
 
+  openfermion = callPackage ../development/python-modules/openfermion { };
+
   openfga-sdk = callPackage ../development/python-modules/openfga-sdk { };
 
   openhomedevice = callPackage ../development/python-modules/openhomedevice { };
