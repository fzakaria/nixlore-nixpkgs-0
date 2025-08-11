From: "Jamie Magee" <jamie.magee@gmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/2] python3Packages.pymochad: init at 0.3.0
Date: Mon, 11 Aug 2025 03:41:22 +0000
Message-ID: <432688.patch.3d69b45f894e@nixpkgs.nixlore.dev>
In-Reply-To: <432688@nixpkgs.nixlore.dev>
References: <432688@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/432688/commits/3d69b45f894e1e1fc2e32dff36fb93d19adf6d90
X-GitHub-Login: JamieMagee
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 .../python-modules/pymochad/default.nix       | 54 +++++++++++++++++++
 pkgs/top-level/python-packages.nix            |  2 +
 2 files changed, 56 insertions(+)
 create mode 100644 pkgs/development/python-modules/pymochad/default.nix

diff --git a/pkgs/development/python-modules/pymochad/default.nix b/pkgs/development/python-modules/pymochad/default.nix
new file mode 100644
index 000000000000..0ac6ba8931de
--- /dev/null
+++ b/pkgs/development/python-modules/pymochad/default.nix
@@ -0,0 +1,54 @@
+{
+  lib,
+  buildPythonPackage,
+  fetchFromGitHub,
+  pbr,
+  setuptools,
+  six,
+  pytestCheckHook,
+  mock,
+  fixtures,
+  testtools,
+}:
+
+buildPythonPackage rec {
+  pname = "pymochad";
+  version = "0.3.0";
+  pyproject = true;
+
+  src = fetchFromGitHub {
+    owner = "mtreinish";
+    repo = "pymochad";
+    tag = version;
+    hash = "sha256-nwh97sbYkt4F/u02zTDemWEztSco27oJCemd6kTnCMk=";
+  };
+
+  env.PBR_VERSION = version;
+
+  build-system = [
+    pbr
+    setuptools
+  ];
+
+  dependencies = [
+    six
+  ];
+
+  nativeCheckInputs = [
+    pytestCheckHook
+    mock
+    fixtures
+    testtools
+  ];
+
+  pythonImportsCheck = [
+    "pymochad"
+  ];
+
+  meta = {
+    description = "Python library for sending commands to the mochad TCP gateway daemon for the X10 CMA15A controller";
+    homepage = "https://github.com/mtreinish/pymochad";
+    license = lib.licenses.gpl3Only;
+    maintainers = [ lib.maintainers.jamiemagee ];
+  };
+}
diff --git a/pkgs/top-level/python-packages.nix b/pkgs/top-level/python-packages.nix
index 39a62538ad78..26e1c75675ae 100644
--- a/pkgs/top-level/python-packages.nix
+++ b/pkgs/top-level/python-packages.nix
@@ -13296,6 +13296,8 @@ self: super: with self; {
 
   pymitv = callPackage ../development/python-modules/pymitv { };
 
+  pymochad = callPackage ../development/python-modules/pymochad { };
+
   pymodbus = callPackage ../development/python-modules/pymodbus { };
 
   pymodbus-repl = callPackage ../development/python-modules/pymodbus-repl { };
