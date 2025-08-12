From: "Ihar Hrachyshka" <ihar.hrachyshka@gmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] python313Packages.air-sdk: init at 2.21.1
Date: Tue, 12 Aug 2025 02:06:19 +0000
Message-ID: <432971.patch.96abc1b2c2c7@nixpkgs.nixlore.dev>
In-Reply-To: <432971@nixpkgs.nixlore.dev>
References: <432971@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/432971/commits/96abc1b2c2c7968246fdc84f5ab18c192c0dbc4c
X-GitHub-Login: booxter
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 .../python-modules/air-sdk/default.nix        | 65 +++++++++++++++++++
 pkgs/top-level/python-packages.nix            |  2 +
 2 files changed, 67 insertions(+)
 create mode 100644 pkgs/development/python-modules/air-sdk/default.nix

diff --git a/pkgs/development/python-modules/air-sdk/default.nix b/pkgs/development/python-modules/air-sdk/default.nix
new file mode 100644
index 000000000000..497c3c23e89c
--- /dev/null
+++ b/pkgs/development/python-modules/air-sdk/default.nix
@@ -0,0 +1,65 @@
+{
+  lib,
+  fetchFromGitHub,
+  buildPythonPackage,
+  poetry-core,
+  python-dateutil,
+  requests,
+  faker,
+  pytestCheckHook,
+  requests-mock,
+}:
+
+buildPythonPackage {
+  pname = "air-sdk";
+  version = "2.21.1";
+  pyproject = true;
+
+  src = fetchFromGitHub {
+    owner = "NVIDIA";
+    repo = "air_sdk";
+    # No git tags created for latest releases :(
+    rev = "09e5865272a17b812ce03d034f4f08cbe6c9febd";
+    hash = "sha256-ZWdxZ/KRHQfB1W2PuXy65kz6nC8lEYukyJLIreMc31A=";
+  };
+
+  build-system = [ poetry-core ];
+
+  dependencies = [
+    python-dateutil
+    requests
+  ];
+
+  pythonImportsCheck = [
+    "air_sdk"
+  ];
+
+  nativeCheckInputs = [
+    faker
+    pytestCheckHook
+    requests-mock
+  ];
+
+  disabledTestPaths = [
+    # invalid use of mock library: https://github.com/NVIDIA/air_sdk/pull/3
+    "tests/test_air_api.py"
+    # typing errors: github.com/NVIDIA/air_sdk/issues/4
+    "tests/tests_v2/test_endpoints/test_cloud_init.py"
+    "tests/tests_v2/test_endpoints/test_interfaces.py"
+    "tests/tests_v2/test_endpoints/test_links.py"
+    "tests/tests_v2/test_endpoints/test_marketplace_demos.py"
+    "tests/tests_v2/test_endpoints/test_nodes.py"
+    "tests/tests_v2/test_endpoints/test_simulations.py"
+  ];
+
+  meta = {
+    description = "Python SDK for interacting with NVIDIA Air";
+    homepage = "https://pypi.org/project/air-sdk/";
+    license = with lib.licenses; [
+      asl20
+      bsd3
+      mit
+    ];
+    maintainers = with lib.maintainers; [ booxter ];
+  };
+}
diff --git a/pkgs/top-level/python-packages.nix b/pkgs/top-level/python-packages.nix
index 19828a5367b9..26fee45f932e 100644
--- a/pkgs/top-level/python-packages.nix
+++ b/pkgs/top-level/python-packages.nix
@@ -548,6 +548,8 @@ self: super: with self; {
 
   aiozoneinfo = callPackage ../development/python-modules/aiozoneinfo { };
 
+  air-sdk = callPackage ../development/python-modules/air-sdk { };
+
   airgradient = callPackage ../development/python-modules/airgradient { };
 
   airium = callPackage ../development/python-modules/airium { };
