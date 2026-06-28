From: "George Huebner" <george@feyor.sh>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] pythonPackages.pyadi-iio: init at 0.0.21
Date: Sun, 28 Jun 2026 20:42:33 +0000
Message-ID: <536438.patch.0fa4d8d0c085@nixpkgs.nixlore.dev>
In-Reply-To: <536438@nixpkgs.nixlore.dev>
References: <536438@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/536438/commits/0fa4d8d0c085387620e822c2ce1c79280be3c675
X-GitHub-Login: Feyorsh
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 .../python-modules/pyadi-iio/default.nix      | 87 +++++++++++++++++++
 pkgs/top-level/python-packages.nix            |  2 +
 2 files changed, 89 insertions(+)
 create mode 100644 pkgs/development/python-modules/pyadi-iio/default.nix

diff --git a/pkgs/development/python-modules/pyadi-iio/default.nix b/pkgs/development/python-modules/pyadi-iio/default.nix
new file mode 100644
index 000000000000..11370a0eaa64
--- /dev/null
+++ b/pkgs/development/python-modules/pyadi-iio/default.nix
@@ -0,0 +1,87 @@
+{
+  lib,
+  buildPythonPackage,
+  fetchFromGitHub,
+  setuptools,
+  numpy,
+  libiio,
+  scipy,
+  plotly,
+  pytestCheckHook,
+  pytest-cov-stub,
+  pytest-html,
+  hatchling,
+  pytest,
+  pyyaml,
+  lxml,
+  click,
+  pytest-xdist,
+}:
+
+let
+  pytest-libiio = buildPythonPackage (finalAttrs: {
+    pname = "pytest-libiio";
+    version = "0.2.0";
+    pyproject = true;
+
+    src = fetchFromGitHub {
+      owner = "tfcollins";
+      repo = "pytest-libiio";
+      rev = "v${finalAttrs.version}";
+      hash = "sha256-3bCKDaKJXQIX+tbR5XHXhPAm+jc5UpYK0lZxv50kj5c=";
+    };
+
+    build-system = [ hatchling ];
+
+    dependencies = [
+      pytest
+      libiio
+      pyyaml
+      lxml
+      click
+      pytest-xdist
+    ];
+  });
+in
+
+buildPythonPackage (finalAttrs: {
+  pname = "adi";
+  version = "0.0.21";
+  pyproject = true;
+
+  src = fetchFromGitHub {
+    owner = "analogdevicesinc";
+    repo = "pyadi-iio";
+    rev = "v${finalAttrs.version}";
+    hash = "sha256-xYeCzQExnFvgxqD91L+Ncmo4XfXhK1hRlTGexNvvyp4=";
+  };
+
+  build-system = [ setuptools ];
+
+  dependencies = [
+    numpy
+    libiio
+  ];
+
+  # required for test suite
+  __darwinAllowLocalNetworking = true;
+
+  nativeCheckInputs = [
+    pytestCheckHook
+    pytest-cov-stub
+    pytest-html
+    pytest-libiio
+    scipy
+    plotly
+  ];
+
+  pythonImportsCheck = [ "adi" ];
+
+  meta = {
+    description = "Analog Devices python interfaces for hardware with Industrial I/O drivers";
+    homepage = "https://github.com/analogdevicesinc/pyadi-iio";
+    # BSD-like license with restrictions on usage
+    license = lib.licenses.unfreeRedistributable;
+    maintainers = with lib.maintainers; [ feyorsh ];
+  };
+})
diff --git a/pkgs/top-level/python-packages.nix b/pkgs/top-level/python-packages.nix
index 03d1906efcd4..0b80f5e35acf 100644
--- a/pkgs/top-level/python-packages.nix
+++ b/pkgs/top-level/python-packages.nix
@@ -13692,6 +13692,8 @@ self: super: with self; {
 
   pyacoustid = callPackage ../development/python-modules/pyacoustid { };
 
+  pyadi-iio = callPackage ../development/python-modules/pyadi-iio { };
+
   pyadjoint-ad = callPackage ../development/python-modules/pyadjoint-ad { };
 
   pyads = callPackage ../development/python-modules/pyads { };
