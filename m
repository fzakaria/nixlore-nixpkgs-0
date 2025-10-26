From: "Aarav Gupta" <aarav@spikonado.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] python313Packages.colcon-bash: init at 0.5.0
Date: Sun, 26 Oct 2025 13:18:45 +0000
Message-ID: <455850.patch.f132042c47d6@nixpkgs.nixlore.dev>
In-Reply-To: <455850@nixpkgs.nixlore.dev>
References: <455850@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/455850/commits/f132042c47d68c51d5317a8411adb590fd27c18b
X-GitHub-Login: Amronos
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 maintainers/maintainer-list.nix               |  6 +++
 .../python-modules/colcon-bash/default.nix    | 42 +++++++++++++++++++
 pkgs/top-level/python-packages.nix            |  2 +
 3 files changed, 50 insertions(+)
 create mode 100644 pkgs/development/python-modules/colcon-bash/default.nix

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
diff --git a/pkgs/development/python-modules/colcon-bash/default.nix b/pkgs/development/python-modules/colcon-bash/default.nix
new file mode 100644
index 000000000000..d90c549fc9a5
--- /dev/null
+++ b/pkgs/development/python-modules/colcon-bash/default.nix
@@ -0,0 +1,42 @@
+{
+  buildPythonPackage,
+  colcon,
+  fetchFromGitHub,
+  lib,
+  setuptools,
+  pytestCheckHook,
+}:
+
+buildPythonPackage rec {
+  pname = "colcon-bash";
+  version = "0.5.0";
+  pyproject = true;
+
+  src = fetchFromGitHub {
+    owner = "colcon";
+    repo = "colcon-bash";
+    tag = "${version}";
+    hash = "sha256-rdUo+aLnCkQBPwBVosPYhVZqBPXeJCKKWAv+0mQBJ8Q=";
+  };
+
+  build-system = [ setuptools ];
+
+  dependencies = [ colcon ];
+
+  nativeCheckInputs = [ pytestCheckHook ];
+
+  disabledTestPaths = [
+    # Skip the linter tests that require additional dependencies
+    "test/test_flake8.py"
+    "test/test_spell_check.py"
+  ];
+
+  pythonImportCheck = [ "colcon_bash" ];
+
+  meta = {
+    description = "An extension for colcon-core to provide Bash scripts.";
+    homepage = "https://github.com/colcon/colcon-bash";
+    license = lib.licenses.asl20;
+    maintainers = with lib.maintainers; [ amronos ];
+  };
+}
diff --git a/pkgs/top-level/python-packages.nix b/pkgs/top-level/python-packages.nix
index 71da13207798..6b542f1600b0 100644
--- a/pkgs/top-level/python-packages.nix
+++ b/pkgs/top-level/python-packages.nix
@@ -2809,6 +2809,8 @@ self: super: with self; {
 
   colcon-argcomplete = callPackage ../development/python-modules/colcon-argcomplete { };
 
+  colcon-bash = callPackage ../development/python-modules/colcon-bash { };
+
   colcon-cargo = callPackage ../development/python-modules/colcon-cargo { };
 
   colcon-defaults = callPackage ../development/python-modules/colcon-defaults { };
