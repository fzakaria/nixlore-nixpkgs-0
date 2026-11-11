From: "phanirithvij" <phanirithvij2000@gmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 09/12] python3Packages.sigimax: init at 1.1.1
Date: Wed, 11 Nov 2026 17:48:57 +0000
Message-ID: <586824.patch.f141184b597f@nixpkgs.nixlore.dev>
In-Reply-To: <586824@nixpkgs.nixlore.dev>
References: <586824@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/586824/commits/f141184b597fb346fddc2667a90cdf34d1edd28d
X-GitHub-Login: phanirithvij
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Signed-off-by: phanirithvij <phanirithvij2000@gmail.com>
---
 .../python-modules/sigimax/default.nix        | 76 +++++++++++++++++++
 pkgs/top-level/python-packages.nix            |  2 +
 2 files changed, 78 insertions(+)
 create mode 100644 pkgs/development/python-modules/sigimax/default.nix

diff --git a/pkgs/development/python-modules/sigimax/default.nix b/pkgs/development/python-modules/sigimax/default.nix
new file mode 100644
index 000000000000..74ac36b8b0ba
--- /dev/null
+++ b/pkgs/development/python-modules/sigimax/default.nix
@@ -0,0 +1,76 @@
+{
+  lib,
+  buildPythonPackage,
+  fetchFromGitHub,
+
+  # build-system
+  setuptools,
+
+  # dependencies
+  guidata,
+  hdf5plugin,
+  plotpy,
+  psutil,
+  sigima,
+
+  # optional-dependencies
+  pyqt5,
+
+  # tests
+  pytestCheckHook,
+  qt6,
+  pyqt6,
+}:
+
+buildPythonPackage (finalAttrs: {
+  pname = "sigimax";
+  version = "1.1.1";
+  pyproject = true;
+
+  src = fetchFromGitHub {
+    owner = "DataLab-Platform";
+    repo = "SigimaX";
+    tag = "v${finalAttrs.version}";
+    hash = "sha256-OrbAjw4wS9Fcg34ViO1bwWtZinipPIC50L9QYDr0iNs=";
+  };
+
+  build-system = [
+    setuptools
+  ];
+
+  dependencies = [
+    guidata
+    hdf5plugin
+    plotpy
+    psutil
+    sigima
+  ];
+
+  optional-dependencies = {
+    qt = [
+      pyqt5
+    ];
+  };
+
+  pythonImportsCheck = [
+    "sigimax"
+  ];
+
+  nativeCheckInputs = [
+    pytestCheckHook
+    pyqt6
+  ];
+
+  preCheck = ''
+    export QT_PLUGIN_PATH="${lib.getBin qt6.qtbase}/${qt6.qtbase.qtPluginPrefix}:${qt6.qtsvg}/${qt6.qtbase.qtPluginPrefix}"
+    export QT_QPA_PLATFORM=offscreen
+  '';
+
+  meta = {
+    description = "Reusable GUI components and application utilities for DataLab";
+    homepage = "https://github.com/DataLab-Platform/SigimaX";
+    changelog = "https://github.com/DataLab-Platform/SigimaX/releases/tag/${finalAttrs.src.rev}";
+    license = lib.licenses.bsd3;
+    teams = with lib.teams; [ ngi ];
+  };
+})
diff --git a/pkgs/top-level/python-packages.nix b/pkgs/top-level/python-packages.nix
index 7dbf8a7d46de..c1be03844dfb 100644
--- a/pkgs/top-level/python-packages.nix
+++ b/pkgs/top-level/python-packages.nix
@@ -19282,6 +19282,8 @@ self: super: with self; {
 
   sigima = callPackage ../development/python-modules/sigima { };
 
+  sigimax = callPackage ../development/python-modules/sigimax { };
+
   signalrcore = callPackage ../development/python-modules/signalrcore { };
 
   signalslot = callPackage ../development/python-modules/signalslot { };
