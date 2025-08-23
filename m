From: "Jamie Magee" <jamie.magee@gmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/3] python3Packages.btlewrap: init at 0.1.1
Date: Sat, 23 Aug 2025 06:44:51 +0000
Message-ID: <436094.patch.700035a4fc46@nixpkgs.nixlore.dev>
In-Reply-To: <436094@nixpkgs.nixlore.dev>
References: <436094@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/436094/commits/700035a4fc4629947895aea7ef39628ee4b8bf80
X-GitHub-Login: JamieMagee
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 .../python-modules/btlewrap/default.nix       | 47 +++++++++++++++++++
 pkgs/top-level/python-packages.nix            |  2 +
 2 files changed, 49 insertions(+)
 create mode 100644 pkgs/development/python-modules/btlewrap/default.nix

diff --git a/pkgs/development/python-modules/btlewrap/default.nix b/pkgs/development/python-modules/btlewrap/default.nix
new file mode 100644
index 000000000000..b0d91e996dfe
--- /dev/null
+++ b/pkgs/development/python-modules/btlewrap/default.nix
@@ -0,0 +1,47 @@
+{
+  lib,
+  buildPythonPackage,
+  fetchFromGitHub,
+  setuptools,
+  bluepy,
+  pytestCheckHook,
+}:
+
+buildPythonPackage rec {
+  pname = "btlewrap";
+  version = "0.1.1";
+  pyproject = true;
+
+  src = fetchFromGitHub {
+    owner = "ChristianKuehnel";
+    repo = "btlewrap";
+    tag = "v${version}";
+    hash = "sha256-cjPj+Uw/L9kq/BbxlnOCJtaBcnf9VOJKN2NJ3cmKe6U=";
+  };
+
+  build-system = [ setuptools ];
+
+  optional-dependencies = {
+    bluepy = [ bluepy ];
+  };
+
+  nativeCheckInputs = [ pytestCheckHook ];
+
+  disabledTestPaths = [
+    # Require optional dependencies or hardware
+    "test/unit_tests/test_bluepy.py"
+    "test/unit_tests/test_pygatt.py"
+    "test/integration_tests/"
+    "test/unit_tests/test_available_backends.py"
+  ];
+
+  pythonImportsCheck = [ "btlewrap" ];
+
+  meta = {
+    description = "Wrapper around different bluetooth low energy backends";
+    homepage = "https://github.com/ChristianKuehnel/btlewrap";
+    changelog = "https://github.com/ChristianKuehnel/btlewrap/releases/tag/v${version}";
+    license = lib.licenses.mit;
+    maintainers = [ lib.maintainers.jamiemagee ];
+  };
+}
diff --git a/pkgs/top-level/python-packages.nix b/pkgs/top-level/python-packages.nix
index 4b9e90dcfdcb..188a8e13cfbc 100644
--- a/pkgs/top-level/python-packages.nix
+++ b/pkgs/top-level/python-packages.nix
@@ -2168,6 +2168,8 @@ self: super: with self; {
 
   bthomehub5-devicelist = callPackage ../development/python-modules/bthomehub5-devicelist { };
 
+  btlewrap = callPackage ../development/python-modules/btlewrap { };
+
   btrees = callPackage ../development/python-modules/btrees { };
 
   btrfs = callPackage ../development/python-modules/btrfs { };
