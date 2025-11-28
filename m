From: "Aarav Gupta" <aarav@spikonado.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] python313Packages.rosdistro: init at 1.0.1
Date: Fri, 28 Nov 2025 08:34:49 +0000
Message-ID: <465878.patch.480c5010dc70@nixpkgs.nixlore.dev>
In-Reply-To: <465878@nixpkgs.nixlore.dev>
References: <465878@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/465878/commits/480c5010dc70b7a6f4560c8695cbd01794086f20
X-GitHub-Login: Amronos
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 .../python-modules/rosdistro/default.nix      | 55 +++++++++++++++++++
 pkgs/top-level/python-packages.nix            |  2 +
 2 files changed, 57 insertions(+)
 create mode 100644 pkgs/development/python-modules/rosdistro/default.nix

diff --git a/pkgs/development/python-modules/rosdistro/default.nix b/pkgs/development/python-modules/rosdistro/default.nix
new file mode 100644
index 000000000000..183a7e4bb9b6
--- /dev/null
+++ b/pkgs/development/python-modules/rosdistro/default.nix
@@ -0,0 +1,55 @@
+{
+  buildPythonPackage,
+  lib,
+  fetchFromGitHub,
+  nix-update-script,
+  # build-system
+  setuptools,
+  # dependencies
+  catkin-pkg,
+  pyyaml,
+  rospkg,
+  # tests
+  pytestCheckHook,
+}:
+
+buildPythonPackage rec {
+  pname = "rosdistro";
+  version = "1.0.1";
+  pyproject = true;
+
+  src = fetchFromGitHub {
+    owner = "ros-infrastructure";
+    repo = pname;
+    tag = version;
+    hash = "sha256-ETsQzWsoGrThxNI/L3pWEzkhmrh+jpy/KIkojPMTkLw=";
+  };
+
+  build-system = [ setuptools ];
+
+  dependencies = [
+    catkin-pkg
+    pyyaml
+    rospkg
+  ];
+
+  nativeCheckInputs = [ pytestCheckHook ];
+
+  disabledTestPaths = [
+    "test/test_manifest_providers.py" # Requires internet access
+    "test/test_index.py" # Fails on darwin
+  ];
+
+  pythonImportsCheck = [ pname ];
+
+  passthru.updateScript = nix-update-script { };
+
+  meta = {
+    changelog = "https://github.com/ros-infrastructure/${pname}/blob/${version}/CHANGELOG.rst";
+    description = "Tools to work with catkinized rosdistro files";
+    homepage = "https://github.com/ros-infrastructure/${pname}";
+    license = lib.licenses.bsd3;
+    maintainers = with lib.maintainers; [ amronos ];
+    platforms = lib.platforms.all;
+  };
+}
diff --git a/pkgs/top-level/python-packages.nix b/pkgs/top-level/python-packages.nix
index b1a5af707b92..420425e1c3a3 100644
--- a/pkgs/top-level/python-packages.nix
+++ b/pkgs/top-level/python-packages.nix
@@ -16777,6 +16777,8 @@ self: super: with self; {
 
   rosbags = callPackage ../development/python-modules/rosbags { };
 
+  rosdistro = callPackage ../development/python-modules/rosdistro { };
+
   rospkg = callPackage ../development/python-modules/rospkg { };
 
   rotary-embedding-torch = callPackage ../development/python-modules/rotary-embedding-torch { };
