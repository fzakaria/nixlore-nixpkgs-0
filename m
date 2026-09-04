From: "Diogo C. Cabanas" <dccabanas-dev@tuta.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 2/3] python3Packages.colorir: init at 2.1.3
Date: Fri, 04 Sep 2026 07:39:36 +0000
Message-ID: <559774.patch.217080996446@nixpkgs.nixlore.dev>
In-Reply-To: <559774@nixpkgs.nixlore.dev>
References: <559774@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/559774/commits/217080996446adba62533a6e567405e36ae28c12
X-GitHub-Login: dccabanas
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 .../python-modules/colorir/default.nix        | 61 +++++++++++++++++++
 pkgs/top-level/python-packages.nix            |  2 +
 2 files changed, 63 insertions(+)
 create mode 100644 pkgs/development/python-modules/colorir/default.nix

diff --git a/pkgs/development/python-modules/colorir/default.nix b/pkgs/development/python-modules/colorir/default.nix
new file mode 100644
index 000000000000..19e43678442e
--- /dev/null
+++ b/pkgs/development/python-modules/colorir/default.nix
@@ -0,0 +1,61 @@
+{
+  lib,
+  buildPythonPackage,
+  fetchFromGitHub,
+  nix-update-script,
+  # build-system
+  setuptools,
+
+  # dependencies
+  colormath,
+  ipython,
+  kivy,
+  matplotlib,
+  numpy,
+  pillow,
+  plotly,
+  pygame,
+}:
+
+buildPythonPackage (finalAttrs: {
+  pname = "colorir";
+  version = "2.1.3";
+  pyproject = true;
+  __structuredAttrs = true;
+
+  src = fetchFromGitHub {
+    owner = "aleferna12";
+    repo = "colorir";
+    rev = "34d45e10ca2b575ac2fdcdadc53beed1ffd693c7";
+    hash = "sha256-mlsbcLYUl7iiCz33rTmMfld3LDZzBWM2mSIM9M18hDM=";
+  };
+
+  build-system = [
+    setuptools
+  ];
+
+  dependencies = [
+    colormath
+    ipython
+    kivy
+    matplotlib
+    numpy
+    pillow
+    plotly
+    pygame
+  ];
+
+  pythonImportsCheck = [
+    "colorir"
+  ];
+
+  passthru.updateScript = nix-update-script { };
+
+  meta = {
+    description = "A python package for creation and management of color palettes";
+    homepage = "https://github.com/aleferna12/colorir";
+    license = lib.licenses.mit;
+    maintainers = with lib.maintainers; [ dccabanas ];
+    mainProgram = "colorir";
+  };
+})
diff --git a/pkgs/top-level/python-packages.nix b/pkgs/top-level/python-packages.nix
index b55259ee5e43..05c828850549 100644
--- a/pkgs/top-level/python-packages.nix
+++ b/pkgs/top-level/python-packages.nix
@@ -3449,6 +3449,8 @@ self: super: with self; {
 
   colorful = callPackage ../development/python-modules/colorful { };
 
+  colorir = callPackage ../development/python-modules/colorir { };
+
   colorlog = callPackage ../development/python-modules/colorlog { };
 
   colorlover = callPackage ../development/python-modules/colorlover { };
