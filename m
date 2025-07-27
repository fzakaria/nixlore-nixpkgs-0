From: "Jamie Magee" <jamie.magee@gmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/2] python313Packages.wirelesstagpy: init at 0.8.1
Date: Sun, 27 Jul 2025 04:57:39 +0000
Message-ID: <428769.patch.aa1953e8fa18@nixpkgs.nixlore.dev>
In-Reply-To: <428769@nixpkgs.nixlore.dev>
References: <428769@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/428769/commits/aa1953e8fa18928ec5b063e635496cc3a657e99e
X-GitHub-Login: JamieMagee
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 .../python-modules/wirelesstagpy/default.nix  | 54 +++++++++++++++++++
 pkgs/top-level/python-packages.nix            |  2 +
 2 files changed, 56 insertions(+)
 create mode 100644 pkgs/development/python-modules/wirelesstagpy/default.nix

diff --git a/pkgs/development/python-modules/wirelesstagpy/default.nix b/pkgs/development/python-modules/wirelesstagpy/default.nix
new file mode 100644
index 000000000000..1016747508ad
--- /dev/null
+++ b/pkgs/development/python-modules/wirelesstagpy/default.nix
@@ -0,0 +1,54 @@
+{
+  lib,
+  buildPythonPackage,
+  fetchFromGitHub,
+  setuptools,
+  requests,
+  pytestCheckHook,
+  requests-mock,
+}:
+
+buildPythonPackage rec {
+  pname = "wirelesstagpy";
+  version = "0.8.1";
+  pyproject = true;
+
+  src = fetchFromGitHub {
+    owner = "sergeymaysak";
+    repo = "wirelesstagpy";
+    tag = version;
+    hash = "sha256-xmcXBlApteGAQwfNx6fmFkP7enRy3Iy19+6mAjc7LWA=";
+  };
+
+  build-system = [ setuptools ];
+
+  dependencies = [ requests ];
+
+  nativeCheckInputs = [
+    pytestCheckHook
+    requests-mock
+  ];
+
+  enabledTests = [ "test" ];
+
+  disabledTestPaths = [
+    # Requires tl.testing dependency
+    "test/test_cloud_push.py"
+  ];
+
+  pythonImportsCheck = [
+    "wirelesstagpy"
+    "wirelesstagpy.constants"
+    "wirelesstagpy.notificationconfig"
+    "wirelesstagpy.sensortag"
+    "wirelesstagpy.binaryevent"
+  ];
+
+  meta = {
+    description = "Simple python wrapper over wirelesstags REST API";
+    homepage = "https://github.com/sergeymaysak/wirelesstagpy";
+    changelog = "https://github.com/sergeymaysak/wirelesstagpy/releases/tag/${version}";
+    license = lib.licenses.mit;
+    maintainers = [ lib.maintainers.jamiemagee ];
+  };
+}
diff --git a/pkgs/top-level/python-packages.nix b/pkgs/top-level/python-packages.nix
index 29db1042e5a6..702d936d1829 100644
--- a/pkgs/top-level/python-packages.nix
+++ b/pkgs/top-level/python-packages.nix
@@ -19658,6 +19658,8 @@ self: super: with self; {
 
   winsspi = callPackage ../development/python-modules/winsspi { };
 
+  wirelesstagpy = callPackage ../development/python-modules/wirelesstagpy { };
+
   wirerope = callPackage ../development/python-modules/wirerope { };
 
   withings-api = callPackage ../development/python-modules/withings-api { };
