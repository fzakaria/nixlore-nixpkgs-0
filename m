From: "GueLaKais" <koroyeldiores@gmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] python313Packages.ament-lint-jazzy: init at 0.17.3-1
Date: Wed, 03 Sep 2025 21:37:19 +0000
Message-ID: <439986.patch.35c1093e6ed1@nixpkgs.nixlore.dev>
In-Reply-To: <439986@nixpkgs.nixlore.dev>
References: <439986@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/439986/commits/35c1093e6ed17b4b1fffd9e5f5349cc73fd9a991
X-GitHub-Login: Guelakais
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 .../ament-lint-jazzy/default.nix              | 32 +++++++++++++++++++
 pkgs/top-level/python-packages.nix            |  2 ++
 2 files changed, 34 insertions(+)
 create mode 100644 pkgs/development/python-modules/ament-lint-jazzy/default.nix

diff --git a/pkgs/development/python-modules/ament-lint-jazzy/default.nix b/pkgs/development/python-modules/ament-lint-jazzy/default.nix
new file mode 100644
index 000000000000..2de41ed770bd
--- /dev/null
+++ b/pkgs/development/python-modules/ament-lint-jazzy/default.nix
@@ -0,0 +1,32 @@
+{
+  lib,
+  buildPythonPackage,
+  fetchFromGitHub,
+  # build-system
+  setuptools,
+}:
+
+buildPythonPackage rec {
+  pname = "ament-lint-jazzy";
+  version = "0.17.3-1";
+  pyproject = true;
+
+  src = fetchFromGitHub {
+    owner = "ros2-gbp";
+    repo = "ament_lint-release";
+    tag = "release/jazzy/ament_lint/${version}";
+    hash = "sha256-QlbxrwGFyD8+hHrR3+VYz8nGBYgeeyIHFl/AqJLx1zM=";
+  };
+
+  build-system = [ setuptools ];
+
+  pythonImportsCheck = [ "ament_lint" ];
+
+  meta = {
+    description = "providing common API for ament linter packages";
+    homepage = "https://github.com/ros2-gbp/ament_lint-release/";
+    license = lib.licenses.asl20; # according to https://github.com/ros2-gbp/ament_lint-release/blob/release/jazzy/ament_lint/package.xml
+    maintainers = with lib.maintainers; [ guelakais ];
+    platforms = lib.platforms.linux;
+  };
+}
diff --git a/pkgs/top-level/python-packages.nix b/pkgs/top-level/python-packages.nix
index 3ed489ffb2e3..18bb93e1d88d 100644
--- a/pkgs/top-level/python-packages.nix
+++ b/pkgs/top-level/python-packages.nix
@@ -655,6 +655,8 @@ self: super: with self; {
 
   amcrest = callPackage ../development/python-modules/amcrest { };
 
+  ament-lint-jazzy = callPackage ../development/python-modules/ament-lint-jazzy { };
+
   ament-package = callPackage ../development/python-modules/ament-package { };
 
   amply = callPackage ../development/python-modules/amply { };
