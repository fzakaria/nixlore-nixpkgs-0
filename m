From: "Guy Chronister" <guychronister@outlook.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] apio: migrate to by-name
Date: Sat, 02 Aug 2025 14:43:23 +0000
Message-ID: <430393.patch.eb17e8bd7030@nixpkgs.nixlore.dev>
In-Reply-To: <430393@nixpkgs.nixlore.dev>
References: <430393@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/430393/commits/eb17e8bd7030fd76a47b2f361b2bf0cd4f533e11
X-GitHub-Login: guylamar2006
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

apio: refactor package definitions
---
 pkgs/by-name/ap/apio/package.nix              | 87 ++++++++++++++++++
 .../embedded/fpga/apio/default.nix            | 90 -------------------
 pkgs/top-level/all-packages.nix               |  2 -
 3 files changed, 87 insertions(+), 92 deletions(-)
 create mode 100644 pkgs/by-name/ap/apio/package.nix
 delete mode 100644 pkgs/development/embedded/fpga/apio/default.nix

diff --git a/pkgs/by-name/ap/apio/package.nix b/pkgs/by-name/ap/apio/package.nix
new file mode 100644
index 000000000000..f700bb53578c
--- /dev/null
+++ b/pkgs/by-name/ap/apio/package.nix
@@ -0,0 +1,87 @@
+{
+  lib,
+  python3Packages,
+  fetchFromGitHub,
+  tinyprog,
+  scons,
+}:
+
+python3Packages.buildPythonApplication rec {
+  pname = "apio";
+  version = "0.9.5";
+
+  pyproject = true;
+
+  src = fetchFromGitHub {
+    owner = "FPGAwars";
+    repo = "apio";
+    tag = "v${version}";
+    hash = "sha256-VU4tOszGkw20DWW2SerFsnjFiSkrSwqBcwosGnHJfU8=";
+  };
+
+  postPatch = ''
+    substituteInPlace pyproject.toml \
+      --replace-fail 'scons==4.2.0' 'scons' \
+      --replace-fail '==' '>='
+
+    substituteInPlace apio/managers/scons.py --replace-fail \
+      'return "tinyprog --libusb --program"' \
+      'return "${tinyprog}/bin/tinyprog --libusb --program"'
+    substituteInPlace apio/util.py --replace-fail \
+      '_command = apio_bin_dir / "tinyprog"' \
+      '_command = "${tinyprog}/bin/tinyprog"'
+
+    # semantic-version seems to not support version numbers like the one of tinyprog in Nixpkgs (1.0.24.dev114+gxxxxxxx).
+    # See https://github.com/rbarrois/python-semanticversion/issues/47.
+    # This leads to an error like "Error: Invalid version string: '1.0.24.dev114+g97f6353'"
+    # when executing "apio upload" for a TinyFPGA.
+    # Replace the dot with a dash to work around this problem.
+    substituteInPlace apio/managers/scons.py --replace-fail \
+        'version = semantic_version.Version(pkg_version)' \
+        'version = semantic_version.Version(pkg_version.replace(".dev", "-dev"))'
+  '';
+
+  nativeBuildInputs = with python3Packages; [
+    flit-core
+  ];
+
+  dependencies =
+    with python3Packages;
+    [
+      click
+      semantic-version
+      requests
+      colorama
+      pyserial
+      wheel
+    ]
+    ++ [
+      scons
+      tinyprog # needed for upload to TinyFPGA
+    ];
+
+  build-system = with python3Packages; [
+    setuptools # needs pkg_resources at runtime (technically not needed when tinyprog is also in this list because of the propagatedBuildInputs of tinyprog)
+  ];
+
+  nativeCheckInputs = with python3Packages; [
+    pytestCheckHook
+  ];
+
+  disabledTestPaths = [
+    # This test fails and is also not executed in upstream's CI
+    "test2"
+  ];
+
+  pytestFlags = [ "--offline" ];
+
+  strictDeps = true;
+
+  meta = {
+    description = "Open source ecosystem for open FPGA boards";
+    mainProgram = "apio";
+    homepage = "https://github.com/FPGAwars/apio";
+    license = lib.licenses.gpl2Only;
+    maintainers = with lib.maintainers; [ Luflosi ];
+  };
+}
diff --git a/pkgs/development/embedded/fpga/apio/default.nix b/pkgs/development/embedded/fpga/apio/default.nix
deleted file mode 100644
index 8708ad84bf7d..000000000000
--- a/pkgs/development/embedded/fpga/apio/default.nix
+++ /dev/null
@@ -1,90 +0,0 @@
-{
-  lib,
-  buildPythonApplication,
-  fetchFromGitHub,
-  click,
-  semantic-version,
-  requests,
-  colorama,
-  pyserial,
-  wheel,
-  scons,
-  setuptools,
-  tinyprog,
-  flit-core,
-  pytestCheckHook,
-}:
-
-buildPythonApplication rec {
-  pname = "apio";
-  version = "0.9.5";
-
-  pyproject = true;
-
-  src = fetchFromGitHub {
-    owner = "FPGAwars";
-    repo = "apio";
-    rev = "v${version}";
-    hash = "sha256-VU4tOszGkw20DWW2SerFsnjFiSkrSwqBcwosGnHJfU8=";
-  };
-
-  postPatch = ''
-    substituteInPlace pyproject.toml \
-      --replace-fail 'scons==4.2.0' 'scons' \
-      --replace-fail '==' '>='
-
-    substituteInPlace apio/managers/scons.py --replace-fail \
-      'return "tinyprog --libusb --program"' \
-      'return "${tinyprog}/bin/tinyprog --libusb --program"'
-    substituteInPlace apio/util.py --replace-fail \
-      '_command = apio_bin_dir / "tinyprog"' \
-      '_command = "${tinyprog}/bin/tinyprog"'
-
-    # semantic-version seems to not support version numbers like the one of tinyprog in Nixpkgs (1.0.24.dev114+gxxxxxxx).
-    # See https://github.com/rbarrois/python-semanticversion/issues/47.
-    # This leads to an error like "Error: Invalid version string: '1.0.24.dev114+g97f6353'"
-    # when executing "apio upload" for a TinyFPGA.
-    # Replace the dot with a dash to work around this problem.
-    substituteInPlace apio/managers/scons.py --replace-fail \
-        'version = semantic_version.Version(pkg_version)' \
-        'version = semantic_version.Version(pkg_version.replace(".dev", "-dev"))'
-  '';
-
-  nativeBuildInputs = [
-    flit-core
-  ];
-
-  propagatedBuildInputs = [
-    click
-    semantic-version
-    requests
-    colorama
-    pyserial
-    wheel
-    scons
-    setuptools # needs pkg_resources at runtime (technically not needed when tinyprog is also in this list because of the propagatedBuildInputs of tinyprog)
-
-    tinyprog # needed for upload to TinyFPGA
-  ];
-
-  nativeCheckInputs = [
-    pytestCheckHook
-  ];
-
-  disabledTestPaths = [
-    # This test fails and is also not executed in upstream's CI
-    "test2"
-  ];
-
-  pytestFlags = [ "--offline" ];
-
-  strictDeps = true;
-
-  meta = with lib; {
-    description = "Open source ecosystem for open FPGA boards";
-    mainProgram = "apio";
-    homepage = "https://github.com/FPGAwars/apio";
-    license = licenses.gpl2Only;
-    maintainers = with maintainers; [ Luflosi ];
-  };
-}
diff --git a/pkgs/top-level/all-packages.nix b/pkgs/top-level/all-packages.nix
index 15b7b79653f4..9e086a6aef2a 100644
--- a/pkgs/top-level/all-packages.nix
+++ b/pkgs/top-level/all-packages.nix
@@ -1597,8 +1597,6 @@ with pkgs;
   arduino-core = callPackage ../development/embedded/arduino/arduino-core/chrootenv.nix { };
   arduino-core-unwrapped = callPackage ../development/embedded/arduino/arduino-core { };
 
-  apio = python3Packages.callPackage ../development/embedded/fpga/apio { };
-
   apitrace = libsForQt5.callPackage ../applications/graphics/apitrace { };
 
   arpack-mpi = arpack.override { useMpi = true; };
