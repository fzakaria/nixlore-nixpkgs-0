From: "TomaSajt" <62384384+TomaSajt@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 08/38] mavproxy: migrate to by-name
Date: Mon, 15 Jun 2026 15:52:44 +0000
Message-ID: <532002.patch.dc9a586ca9c4@nixpkgs.nixlore.dev>
In-Reply-To: <532002@nixpkgs.nixlore.dev>
References: <532002@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/532002/commits/dc9a586ca9c4e2147b8e429dc41ff683251dfcec
X-GitHub-Login: TomaSajt
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

(cherry picked from commit 86a650ba837f627ab0755605aeb64ffe3662b35e)
---
 .../science/robotics/mavproxy/default.nix     | 63 -------------------
 pkgs/by-name/ma/mavproxy/package.nix          | 63 +++++++++++++++++++
 pkgs/top-level/all-packages.nix               |  2 -
 3 files changed, 63 insertions(+), 65 deletions(-)
 delete mode 100644 pkgs/applications/science/robotics/mavproxy/default.nix
 create mode 100644 pkgs/by-name/ma/mavproxy/package.nix

diff --git a/pkgs/applications/science/robotics/mavproxy/default.nix b/pkgs/applications/science/robotics/mavproxy/default.nix
deleted file mode 100644
index 872628416793..000000000000
--- a/pkgs/applications/science/robotics/mavproxy/default.nix
+++ /dev/null
@@ -1,63 +0,0 @@
-{
-  lib,
-  stdenv,
-  python3Packages,
-  fetchFromGitHub,
-  fetchpatch,
-  versionCheckHook,
-}:
-
-python3Packages.buildPythonApplication rec {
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
-  build-system = with python3Packages; [ setuptools ];
-
-  dependencies =
-    with python3Packages;
-    [
-      lxml
-      matplotlib
-      numpy
-      opencv-python
-      pymavlink
-      pynmeagps
-      pyserial
-      setuptools # Imports `pkg_resources` at runtime
-      wxpython
-    ]
-    ++ lib.optionals stdenv.hostPlatform.isDarwin [
-      billiard
-      gnureadline
-    ];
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
index 000000000000..872628416793
--- /dev/null
+++ b/pkgs/by-name/ma/mavproxy/package.nix
@@ -0,0 +1,63 @@
+{
+  lib,
+  stdenv,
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
+  build-system = with python3Packages; [ setuptools ];
+
+  dependencies =
+    with python3Packages;
+    [
+      lxml
+      matplotlib
+      numpy
+      opencv-python
+      pymavlink
+      pynmeagps
+      pyserial
+      setuptools # Imports `pkg_resources` at runtime
+      wxpython
+    ]
+    ++ lib.optionals stdenv.hostPlatform.isDarwin [
+      billiard
+      gnureadline
+    ];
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
index b3f1e21e0210..246c0cfdcbbf 100644
--- a/pkgs/top-level/all-packages.nix
+++ b/pkgs/top-level/all-packages.nix
@@ -5559,8 +5559,6 @@ with pkgs;
   maven3 = maven;
   inherit (maven) buildMaven;
 
-  mavproxy = callPackage ../applications/science/robotics/mavproxy { };
-
   python-matter-server =
     with python3Packages;
     toPythonApplication (
