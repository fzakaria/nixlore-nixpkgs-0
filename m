From: "GueLaKais" <koroyeldiores@gmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] python313Packages.colcon-metadata: init at 0.2.5
Date: Sat, 06 Sep 2025 14:03:28 +0000
Message-ID: <440675.patch.16f76d30132c@nixpkgs.nixlore.dev>
In-Reply-To: <440675@nixpkgs.nixlore.dev>
References: <440675@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/440675/commits/16f76d30132c3b8bbea911798c7408093ba7fbb1
X-GitHub-Login: Guelakais
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 .../colcon-metadata/default.nix               | 53 +++++++++++++++++++
 pkgs/top-level/python-packages.nix            |  2 +
 2 files changed, 55 insertions(+)
 create mode 100644 pkgs/development/python-modules/colcon-metadata/default.nix

diff --git a/pkgs/development/python-modules/colcon-metadata/default.nix b/pkgs/development/python-modules/colcon-metadata/default.nix
new file mode 100644
index 000000000000..16d0d8ae905e
--- /dev/null
+++ b/pkgs/development/python-modules/colcon-metadata/default.nix
@@ -0,0 +1,53 @@
+{
+  lib,
+  buildPythonPackage,
+  colcon,
+  fetchFromGitHub,
+  pytestCheckHook,
+  pytest-cov-stub,
+  pyyaml,
+  scspell,
+  setuptools,
+  writableTmpDirAsHomeHook,
+}:
+buildPythonPackage rec {
+  pname = "colcon-metadata";
+  version = "0.2.5";
+  pyproject = true;
+
+  src = fetchFromGitHub {
+    owner = "colcon";
+    repo = "colcon-metadata";
+    tag = version;
+    hash = "sha256-CCyhtTsSjaeY/OKO8F1zYpk8yA4HlUoXVTVkyYEpVU8=";
+  };
+  build-system = [ setuptools ];
+
+  dependencies = [
+    colcon
+    pyyaml
+  ];
+
+  nativeCheckInputs = [
+    pytestCheckHook
+    pytest-cov-stub
+    scspell
+    writableTmpDirAsHomeHook
+  ];
+
+  disabledTestPaths = [
+    "test/test_flake8.py"
+  ];
+
+  pythonImportsCheck = [
+    "colcon_metadata"
+  ];
+
+  meta = {
+    description = "Extension for colcon-core to read package metadata from files";
+    homepage = "http://colcon.readthedocs.io/";
+    downloadPage = "https://github.com/colcon/colcon-metadata";
+    license = lib.licenses.asl20;
+    maintainers = with lib.maintainers; [ guelakais ];
+  };
+}
diff --git a/pkgs/top-level/python-packages.nix b/pkgs/top-level/python-packages.nix
index 1b141422199a..44adfe6d2f32 100644
--- a/pkgs/top-level/python-packages.nix
+++ b/pkgs/top-level/python-packages.nix
@@ -2817,6 +2817,8 @@ self: super: with self; {
 
   colcon-library-path = callPackage ../development/python-modules/colcon-library-path { };
 
+  colcon-metadata = callPackage ../development/python-modules/colcon-metadata { };
+
   colcon-mixin = callPackage ../development/python-modules/colcon-mixin { };
 
   colcon-notification = callPackage ../development/python-modules/colcon-notification { };
