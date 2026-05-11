From: "Guy Chronister" <guychronister@outlook.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 30/43] mavproxy: migrate to by-name
Date: Mon, 11 May 2026 22:15:55 +0000
Message-ID: <519173.patch.336a00aa4669@nixpkgs.nixlore.dev>
In-Reply-To: <519173@nixpkgs.nixlore.dev>
References: <519173@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/519173/commits/336a00aa4669b8caa092054314f2bc8c6e3874fe
X-GitHub-Login: guylamar2006
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 .../science/robotics/mavproxy/default.nix     | 72 -------------------
 pkgs/by-name/ma/mavproxy/package.nix          | 61 ++++++++++++++++
 pkgs/top-level/all-packages.nix               |  2 -
 3 files changed, 61 insertions(+), 74 deletions(-)
 delete mode 100644 pkgs/applications/science/robotics/mavproxy/default.nix
 create mode 100644 pkgs/by-name/ma/mavproxy/package.nix

diff --git a/pkgs/applications/science/robotics/mavproxy/default.nix b/pkgs/applications/science/robotics/mavproxy/default.nix
deleted file mode 100644
index d7f077670950..000000000000
--- a/pkgs/applications/science/robotics/mavproxy/default.nix
+++ /dev/null
@@ -1,72 +0,0 @@
-{
-  stdenv,
-  lib,
-  billiard,
-  buildPythonApplication,
-  fetchFromGitHub,
-  fetchpatch,
-  gnureadline,
-  lxml,
-  matplotlib,
-  numpy,
-  opencv-python,
-  pymavlink,
-  pynmeagps,
-  pyserial,
-  setuptools,
-  versionCheckHook,
-  wxpython,
-}:
-
-buildPythonApplication rec {
-  pname = "MAVProxy";
-  version = "1.8.74";
-  pyproject = true;
-
-  src = fetchFromGitHub {
-    owner = "ArduPilot";
-    repo = "MAVProxy";
-    tag = "v${version}";
-    hash = "sha256-1/bp3vlCXt4Hg36zwMKSzPSxW7xlxpfx2o+2uQixdos=";
-  };
-
-  patches = [
-    # Remove python 2 future imports
-    (fetchpatch {
-      url = "https://github.com/ArduPilot/MAVProxy/commit/db52f3f5d1991942026c00b51a3ce1ce85998cbd.patch";
-      hash = "sha256-mNhOfXJMiUihsso3fjzlbeXW/3ENvrdkFSLo23dMCY4=";
-    })
-  ];
-
-  build-system = [ setuptools ];
-
-  dependencies = [
-    lxml
-    matplotlib
-    numpy
-    opencv-python
-    pymavlink
-    pynmeagps
-    pyserial
-    setuptools # Imports `pkg_resources` at runtime
-    wxpython
-  ]
-  ++ lib.optionals stdenv.hostPlatform.isDarwin [
-    billiard
-    gnureadline
-  ];
-
-  pythonImportsCheck = [ "MAVProxy" ];
-
-  # No tests, but we can check the version
-  nativeInstallCheckInputs = [ versionCheckHook ];
-
-  meta = {
-    description = "MAVLink proxy and command line ground station";
-    mainProgram = "mavproxy.py";
-    homepage = "https://github.com/ArduPilot/MAVProxy";
-    changelog = "https://github.com/ArduPilot/MAVProxy/releases/tag/${src.tag}";
-    license = lib.licenses.gpl3Plus;
-    maintainers = with lib.maintainers; [ lopsided98 ];
-  };
-}
diff --git a/pkgs/by-name/ma/mavproxy/package.nix b/pkgs/by-name/ma/mavproxy/package.nix
new file mode 100644
index 000000000000..006af6474934
--- /dev/null
+++ b/pkgs/by-name/ma/mavproxy/package.nix
@@ -0,0 +1,61 @@
+{
+  stdenv,
+  lib,
+  python3Packages,
+  fetchFromGitHub,
+  fetchpatch,
+  versionCheckHook,
+}:
+
+python3Packages.buildPythonApplication rec {
+  pname = "MAVProxy";
+  version = "1.8.74";
+  pyproject = true;
+
+  src = fetchFromGitHub {
+    owner = "ArduPilot";
+    repo = "MAVProxy";
+    tag = "v${version}";
+    hash = "sha256-1/bp3vlCXt4Hg36zwMKSzPSxW7xlxpfx2o+2uQixdos=";
+  };
+
+  patches = [
+    # Remove python 2 future imports
+    (fetchpatch {
+      url = "https://github.com/ArduPilot/MAVProxy/commit/db52f3f5d1991942026c00b51a3ce1ce85998cbd.patch";
+      hash = "sha256-mNhOfXJMiUihsso3fjzlbeXW/3ENvrdkFSLo23dMCY4=";
+    })
+  ];
+
+  build-system = [ python3Packages.setuptools ];
+
+  dependencies = [
+    python3Packages.lxml
+    python3Packages.matplotlib
+    python3Packages.numpy
+    python3Packages.opencv-python
+    python3Packages.pymavlink
+    python3Packages.pynmeagps
+    python3Packages.pyserial
+    python3Packages.setuptools # Imports `pkg_resources` at runtime
+    python3Packages.wxpython
+  ]
+  ++ lib.optionals stdenv.hostPlatform.isDarwin [
+    python3Packages.billiard
+    python3Packages.gnureadline
+  ];
+
+  pythonImportsCheck = [ "MAVProxy" ];
+
+  # No tests, but we can check the version
+  nativeInstallCheckInputs = [ versionCheckHook ];
+
+  meta = {
+    description = "MAVLink proxy and command line ground station";
+    mainProgram = "mavproxy.py";
+    homepage = "https://github.com/ArduPilot/MAVProxy";
+    changelog = "https://github.com/ArduPilot/MAVProxy/releases/tag/${src.tag}";
+    license = lib.licenses.gpl3Plus;
+    maintainers = with lib.maintainers; [ lopsided98 ];
+  };
+}
diff --git a/pkgs/top-level/all-packages.nix b/pkgs/top-level/all-packages.nix
index 7d39b44e4663..c483a30362a8 100644
--- a/pkgs/top-level/all-packages.nix
+++ b/pkgs/top-level/all-packages.nix
@@ -5596,8 +5596,6 @@ with pkgs;
   maven3 = maven;
   inherit (maven) buildMaven;
 
-  mavproxy = python3Packages.callPackage ../applications/science/robotics/mavproxy { };
-
   python-matter-server =
     with python3Packages;
     toPythonApplication (
