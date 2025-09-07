From: "GueLaKais" <koroyeldiores@gmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] python313Packages.colcon-hardware-acceleration: init at 0.8.0
Date: Sun, 07 Sep 2025 19:55:01 +0000
Message-ID: <441026.patch.0888da72e6fb@nixpkgs.nixlore.dev>
In-Reply-To: <441026@nixpkgs.nixlore.dev>
References: <441026@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/441026/commits/0888da72e6fb16c5084f027686018c5c79ac0a4e
X-GitHub-Login: Guelakais
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 .../colcon-hardware-acceleration/default.nix  | 48 +++++++++++++++++++
 pkgs/top-level/python-packages.nix            |  4 ++
 2 files changed, 52 insertions(+)
 create mode 100644 pkgs/development/python-modules/colcon-hardware-acceleration/default.nix

diff --git a/pkgs/development/python-modules/colcon-hardware-acceleration/default.nix b/pkgs/development/python-modules/colcon-hardware-acceleration/default.nix
new file mode 100644
index 000000000000..76737d7e0ecb
--- /dev/null
+++ b/pkgs/development/python-modules/colcon-hardware-acceleration/default.nix
@@ -0,0 +1,48 @@
+{
+  lib,
+  buildPythonPackage,
+  fetchFromGitHub,
+  colcon,
+  pytest-cov-stub,
+  pytestCheckHook,
+  setuptools,
+  scspell,
+  writableTmpDirAsHomeHook,
+}:
+
+buildPythonPackage (finalAttrs: {
+  pname = "colcon-hardware-acceleration";
+  version = "0.8.0";
+  pyproject = true;
+
+  src = fetchFromGitHub {
+    owner = "colcon";
+    repo = "colcon-hardware-acceleration";
+    tag = finalAttrs.version;
+    hash = "sha256-oDm9sAk280bGn+KJib5vkVD4k29FInzdZkB2WnOLNUE=";
+  };
+
+  build-system = [ setuptools ];
+
+  dependencies = [
+    colcon
+  ];
+
+  nativeCheckInputs = [
+    pytest-cov-stub
+    pytestCheckHook
+    scspell
+    writableTmpDirAsHomeHook
+  ];
+
+  pythonImportsCheck = [
+    "colcon_hardware_acceleration"
+  ];
+
+  meta = {
+    description = "Extension for colcon-core to include embedded and Hardware Acceleration capabilities";
+    homepage = "https://github.com/colcon/colcon-hardware-acceleration";
+    license = lib.licenses.asl20;
+    maintainers = with lib.maintainers; [ guelakais ];
+  };
+})
diff --git a/pkgs/top-level/python-packages.nix b/pkgs/top-level/python-packages.nix
index 241d2864c726..9a84b34e2e7a 100644
--- a/pkgs/top-level/python-packages.nix
+++ b/pkgs/top-level/python-packages.nix
@@ -2942,6 +2942,10 @@ self: super: with self; {
 
   colcon-devtools = callPackage ../development/python-modules/colcon-devtools { };
 
+  colcon-hardware-acceleration =
+    callPackage ../development/python-modules/colcon-hardware-acceleration
+      { };
+
   colcon-installed-package-information =
     callPackage ../development/python-modules/colcon-installed-package-information
       { };
