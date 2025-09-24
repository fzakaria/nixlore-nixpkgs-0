From: "DESPsyched" <priyanshu.tripathi@deshaw.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] python3Packages.pydgraph: init at 24.3.0
Date: Wed, 24 Sep 2025 07:28:21 +0000
Message-ID: <445731.patch.dcae7601dc28@nixpkgs.nixlore.dev>
In-Reply-To: <445731@nixpkgs.nixlore.dev>
References: <445731@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/445731/commits/dcae7601dc28d914887657b8a8bb41a24baff3a1
X-GitHub-Login: DESPsyched
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 .../python-modules/pydgraph/default.nix       | 70 +++++++++++++++++++
 pkgs/top-level/python-packages.nix            |  2 +
 2 files changed, 72 insertions(+)
 create mode 100644 pkgs/development/python-modules/pydgraph/default.nix

diff --git a/pkgs/development/python-modules/pydgraph/default.nix b/pkgs/development/python-modules/pydgraph/default.nix
new file mode 100644
index 000000000000..7b832c85b6a4
--- /dev/null
+++ b/pkgs/development/python-modules/pydgraph/default.nix
@@ -0,0 +1,70 @@
+{
+  buildPythonPackage,
+  fetchFromGitHub,
+  lib,
+
+  # build system
+  setuptools,
+
+  # dependencies
+  grpcio,
+  protobuf,
+
+  # test dependencies
+  pytestCheckHook,
+}:
+
+buildPythonPackage (finalAttrs: {
+  pname = "pydgraph";
+  version = "25.1.0";
+  pyproject = true;
+
+  src = fetchFromGitHub {
+    owner = "hypermodeinc";
+    repo = "pydgraph";
+    tag = "v${finalAttrs.version}";
+    hash = "sha256-KHxFRnKG5taC39vNTWIXdbdh2BWi0kVjrmR4J1/9Vdg=";
+  };
+
+  build-system = [ setuptools ];
+
+  dependencies = [
+    grpcio
+    protobuf
+  ];
+
+  pythonImportsCheck = [ "pydgraph" ];
+
+  nativeCheckInputs = [ pytestCheckHook ];
+
+  disabledTestPaths = [
+    # integration tests that touch the network
+    "tests/test_acct_upsert.py"
+    "tests/test_alter.py"
+    "tests/test_async.py"
+    "tests/test_async_client.py"
+    "tests/test_client_stub.py"
+    "tests/test_essentials.py"
+    "tests/test_queries.py"
+    "tests/test_namespace.py"
+    "tests/test_txn.py"
+    "tests/test_type_system.py"
+    "tests/test_upsert_block.py"
+    "tests/test_zero.py"
+  ];
+  disabledTests = [
+    # integration tests that touch the network
+    "test_connection_with_auth"
+  ];
+
+  meta = {
+    changelog = "https://github.com/hypermodeinc/pydgraph/blob/${finalAttrs.src.tag}/CHANGELOG.md";
+    description = "Official Dgraph Python client";
+    homepage = "https://github.com/hypermodeinc/pydgraph";
+    license = lib.licenses.asl20;
+    maintainers = with lib.maintainers; [
+      de11n
+      despsyched
+    ];
+  };
+})
diff --git a/pkgs/top-level/python-packages.nix b/pkgs/top-level/python-packages.nix
index c0f172b404a1..5001835f5dbd 100644
--- a/pkgs/top-level/python-packages.nix
+++ b/pkgs/top-level/python-packages.nix
@@ -13295,6 +13295,8 @@ self: super: with self; {
 
   pydexcom = callPackage ../development/python-modules/pydexcom { };
 
+  pydgraph = callPackage ../development/python-modules/pydgraph { };
+
   pydicom = callPackage ../development/python-modules/pydicom { };
 
   pydicom-seg = callPackage ../development/python-modules/pydicom-seg { };
