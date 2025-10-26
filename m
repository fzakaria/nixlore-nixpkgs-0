From: "Aarav Gupta" <aarav@spikonado.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] python313Packages.colcon-cd: init at 0.2.1
Date: Sun, 26 Oct 2025 15:00:22 +0000
Message-ID: <455898.patch.44b2c1cae620@nixpkgs.nixlore.dev>
In-Reply-To: <455898@nixpkgs.nixlore.dev>
References: <455898@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/455898/commits/44b2c1cae62084fc934c90f77ef67cb6c26cef86
X-GitHub-Login: Amronos
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 maintainers/maintainer-list.nix               |  6 +++
 .../python-modules/colcon-cd/default.nix      | 49 +++++++++++++++++++
 pkgs/top-level/python-packages.nix            |  2 +
 3 files changed, 57 insertions(+)
 create mode 100644 pkgs/development/python-modules/colcon-cd/default.nix

diff --git a/maintainers/maintainer-list.nix b/maintainers/maintainer-list.nix
index bb777bcd9e45..eb49614c76f9 100644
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
diff --git a/pkgs/development/python-modules/colcon-cd/default.nix b/pkgs/development/python-modules/colcon-cd/default.nix
new file mode 100644
index 000000000000..ff66d6420806
--- /dev/null
+++ b/pkgs/development/python-modules/colcon-cd/default.nix
@@ -0,0 +1,49 @@
+{
+  buildPythonPackage,
+  colcon,
+  colcon-argcomplete,
+  colcon-package-information,
+  fetchFromGitHub,
+  lib,
+  setuptools,
+  pytestCheckHook,
+}:
+
+buildPythonPackage rec {
+  pname = "colcon-cd";
+  version = "0.2.1";
+  pyproject = true;
+
+  src = fetchFromGitHub {
+    owner = "colcon";
+    repo = "colcon-cd";
+    tag = "${version}";
+    hash = "sha256-eOo1DqTvYazr+wWraG9PZe0tTCgaAvhWtELG5rlaGSs=";
+  };
+
+  build-system = [ setuptools ];
+
+  dependencies = [
+    colcon
+    colcon-package-information
+  ];
+
+  optional-dependencies = [ colcon-argcomplete ];
+
+  nativeCheckInputs = [ pytestCheckHook ];
+
+  disabledTestPaths = [
+    # Skip the linter tests that require additional dependencies
+    "test/test_flake8.py"
+    "test/test_spell_check.py"
+  ];
+
+  pythonImportCheck = [ "colcon_cd" ];
+
+  meta = {
+    description = "A shell function for colcon-core to change the current working directory.";
+    homepage = "https://github.com/colcon/colcon-cd";
+    license = lib.licenses.asl20;
+    maintainers = with lib.maintainers; [ amronos ];
+  };
+}
diff --git a/pkgs/top-level/python-packages.nix b/pkgs/top-level/python-packages.nix
index 71da13207798..773ae195dc3f 100644
--- a/pkgs/top-level/python-packages.nix
+++ b/pkgs/top-level/python-packages.nix
@@ -2811,6 +2811,8 @@ self: super: with self; {
 
   colcon-cargo = callPackage ../development/python-modules/colcon-cargo { };
 
+  colcon-cd = callPackage ../development/python-modules/colcon-cd { };
+
   colcon-defaults = callPackage ../development/python-modules/colcon-defaults { };
 
   colcon-installed-package-information =
