From: "GueLaKais" <koroyeldiores@gmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 2/3] python3Packages.mcap-ros2-support: init at 0.6.0
Date: Thu, 14 May 2026 20:29:27 +0000
Message-ID: <520196.patch.2707f2dadc0c@nixpkgs.nixlore.dev>
In-Reply-To: <520196@nixpkgs.nixlore.dev>
References: <520196@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/520196/commits/2707f2dadc0c25f45da235e49fadfc4fa8a84962
X-GitHub-Login: Guelakais
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 .../mcap-ros2-support/default.nix             | 46 +++++++++++++++++++
 pkgs/top-level/python-packages.nix            |  2 +
 2 files changed, 48 insertions(+)
 create mode 100644 pkgs/development/python-modules/mcap-ros2-support/default.nix

diff --git a/pkgs/development/python-modules/mcap-ros2-support/default.nix b/pkgs/development/python-modules/mcap-ros2-support/default.nix
new file mode 100644
index 000000000000..f55c78a29dc5
--- /dev/null
+++ b/pkgs/development/python-modules/mcap-ros2-support/default.nix
@@ -0,0 +1,46 @@
+{
+  buildPythonPackage,
+  fetchFromGitHub,
+  lib,
+  mcap,
+  pytestCheckHook,
+  setuptools,
+  setuptools-scm,
+}:
+
+buildPythonPackage (finalAttrs: {
+  pname = "mcap-ros2-support";
+  version = "0.6.0";
+  pyproject = true;
+
+  src = fetchFromGitHub {
+    owner = "foxglove";
+    repo = "mcap";
+    tag = "releases/python/mcap-ros2-support/v${finalAttrs.version}";
+    hash = "sha256-DzXce7PP/4qL/wY7Mn6JOsb28TAOcoLulSLnO8c+djw=";
+    fetchLFS = true;
+  };
+
+  sourceRoot = "source/python/mcap-ros2-support";
+
+  build-system = [
+    setuptools
+    setuptools-scm
+  ];
+
+  dependencies = [ mcap ];
+
+  nativeCheckInputs = [ pytestCheckHook ];
+
+  doCheck = true;
+  pythonImportsCheck = [ "mcap_ros2" ];
+
+  meta = {
+    changelog = "https://github.com/foxglove/mcap/releases/tag/${finalAttrs.src.tag}";
+    description = "mcap-ros2-support Python library";
+    homepage = "https://mcap.dev/";
+    downloadPage = "https://github.com/foxglove/mcap/tree/main/python/mcap-ros2-support";
+    license = lib.licenses.mit;
+    maintainers = with lib.maintainers; [ guelakais ];
+  };
+})
diff --git a/pkgs/top-level/python-packages.nix b/pkgs/top-level/python-packages.nix
index 5d946edd1f66..dfb8020fb807 100644
--- a/pkgs/top-level/python-packages.nix
+++ b/pkgs/top-level/python-packages.nix
@@ -10855,6 +10855,8 @@ self: super: with self; {
 
   mcap = callPackage ../development/python-modules/mcap { };
 
+  mcap-ros2-support = callPackage ../development/python-modules/mcap-ros2-support { };
+
   mccabe = callPackage ../development/python-modules/mccabe { };
 
   mcdreforged = callPackage ../development/python-modules/mcdreforged { };
