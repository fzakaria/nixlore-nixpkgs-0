From: "Aarav Gupta" <aarav@spikonado.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] python313Packages.rospkg: init at 1.6.0
Date: Sun, 26 Oct 2025 08:48:32 +0000
Message-ID: <455755.patch.a4ad1a16ab36@nixpkgs.nixlore.dev>
In-Reply-To: <455755@nixpkgs.nixlore.dev>
References: <455755@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/455755/commits/a4ad1a16ab36b5c58a46bfaf95edad27d3ae4d8d
X-GitHub-Login: Amronos
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 maintainers/maintainer-list.nix               |  6 +++
 .../python-modules/rospkg/default.nix         | 51 +++++++++++++++++++
 .../python-modules/rospkg/setup-hook.sh       |  1 +
 pkgs/top-level/python-packages.nix            |  2 +
 4 files changed, 60 insertions(+)
 create mode 100644 pkgs/development/python-modules/rospkg/default.nix
 create mode 100644 pkgs/development/python-modules/rospkg/setup-hook.sh

diff --git a/maintainers/maintainer-list.nix b/maintainers/maintainer-list.nix
index 1a80919715aa..c8a283ccc80e 100644
--- a/maintainers/maintainer-list.nix
+++ b/maintainers/maintainer-list.nix
@@ -1466,6 +1466,12 @@
     githubId = 37040543;
     name = "Wroclaw";
   };
+  amronos = {
+    email = "aarav@spikonado.com";
+    github = "Amronos";
+    githubId = 134804732;
+    name = "Aarav Gupta";
+  };
   amuckstot30 = {
     github = "amuckstot30";
     githubId = 157274630;
diff --git a/pkgs/development/python-modules/rospkg/default.nix b/pkgs/development/python-modules/rospkg/default.nix
new file mode 100644
index 000000000000..9c49710559ca
--- /dev/null
+++ b/pkgs/development/python-modules/rospkg/default.nix
@@ -0,0 +1,51 @@
+{
+  buildPythonPackage,
+  catkin-pkg,
+  distro,
+  distutils,
+  fetchFromGitHub,
+  lib,
+  setuptools,
+  setuptools-scm,
+  pytestCheckHook,
+  pyyaml,
+}:
+
+buildPythonPackage rec {
+  pname = "rospkg";
+  version = "1.6.0";
+  pyproject = true;
+
+  src = fetchFromGitHub {
+    owner = "ros-infrastructure";
+    repo = "rospkg";
+    tag = "${version}";
+    hash = "sha256-6nfdY+p3P3iGuj+7Lo7ybsZ+1x104m7WzGgxr8dDDuw=";
+  };
+
+  build-system = [
+    setuptools
+    setuptools-scm
+  ];
+
+  dependencies = [
+    catkin-pkg
+    distro
+    distutils # Not mentioned in setup.py but still used by the package
+    pyyaml
+  ];
+
+  setupHook = ./setup-hook.sh;
+
+  nativeCheckInputs = [ pytestCheckHook ];
+
+  pythonImportCheck = [ "rospkg" ];
+
+  meta = {
+    description = "Standalone Python library for the ROS package system.";
+    homepage = "https://github.com/ros-infrastructure/rospkg";
+    changelog = "https://github.com/ros-infrastructure/rospkg/blob/${version}/CHANGELOG.rst";
+    license = lib.licenses.bsd3;
+    maintainers = with lib.maintainers; [ amronos ];
+  };
+}
diff --git a/pkgs/development/python-modules/rospkg/setup-hook.sh b/pkgs/development/python-modules/rospkg/setup-hook.sh
new file mode 100644
index 000000000000..cb4a79899a71
--- /dev/null
+++ b/pkgs/development/python-modules/rospkg/setup-hook.sh
@@ -0,0 +1 @@
+export ROS_OS_OVERRIDE=nixos
diff --git a/pkgs/top-level/python-packages.nix b/pkgs/top-level/python-packages.nix
index 71da13207798..2378512f6376 100644
--- a/pkgs/top-level/python-packages.nix
+++ b/pkgs/top-level/python-packages.nix
@@ -16212,6 +16212,8 @@ self: super: with self; {
 
   rosbags = callPackage ../development/python-modules/rosbags { };
 
+  rospkg = callPackage ../development/python-modules/rospkg { };
+
   rotary-embedding-torch = callPackage ../development/python-modules/rotary-embedding-torch { };
 
   rouge-score = callPackage ../development/python-modules/rouge-score { };
