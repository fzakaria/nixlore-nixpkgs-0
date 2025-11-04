From: "Gaetan Lepage" <gaetan@glepage.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 4/5] python3Packages.lance-namespace: init at 0.0.20
Date: Tue, 04 Nov 2025 09:23:27 +0000
Message-ID: <458393.patch.d923ac4fdc43@nixpkgs.nixlore.dev>
In-Reply-To: <458393@nixpkgs.nixlore.dev>
References: <458393@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/458393/commits/d923ac4fdc432ccd98be1b6681128a1ec9f0a442
X-GitHub-Login: GaetanLepage
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 .../lance-namespace/default.nix               | 111 ++++++++++++++++++
 pkgs/top-level/python-packages.nix            |   2 +
 2 files changed, 113 insertions(+)
 create mode 100644 pkgs/development/python-modules/lance-namespace/default.nix

diff --git a/pkgs/development/python-modules/lance-namespace/default.nix b/pkgs/development/python-modules/lance-namespace/default.nix
new file mode 100644
index 000000000000..f19307f524a3
--- /dev/null
+++ b/pkgs/development/python-modules/lance-namespace/default.nix
@@ -0,0 +1,111 @@
+{
+  lib,
+  buildPythonPackage,
+  fetchFromGitHub,
+
+  # build-system
+  hatchling,
+
+  # dependencies
+  lance-namespace-urllib3-client,
+  pyarrow,
+  # pylance,
+  typing-extensions,
+
+  # optional-dependencies
+  # dir
+  opendal,
+  # glue
+  boto3,
+  botocore,
+  # hive2
+  hive-metastore-client,
+  thrift,
+
+  # tests
+  pylance,
+  pytestCheckHook,
+  lance-namespace,
+}:
+
+buildPythonPackage rec {
+  pname = "lance-namespace";
+  version = "0.0.20";
+  pyproject = true;
+
+  src = fetchFromGitHub {
+    owner = "lancedb";
+    repo = "lance-namespace";
+    tag = "v${version}";
+    hash = "sha256-dacYNbWXlV6+/klb9/rgbG/2YJ5BAw5xeSZbPvDgRb4=";
+  };
+
+  sourceRoot = "${src.name}/python/lance_namespace";
+
+  build-system = [
+    hatchling
+  ];
+
+  pythonRemoveDeps = [
+    "pylance"
+  ];
+  dependencies = [
+    lance-namespace-urllib3-client
+    typing-extensions
+    # pylance
+    pyarrow
+  ];
+
+  optional-dependencies = {
+    dir = [ opendal ];
+    glue = [
+      boto3
+      botocore
+    ];
+    hive2 = [
+      hive-metastore-client
+      thrift
+    ];
+  };
+
+  pythonImportsCheck = [ "lance_namespace" ];
+
+  nativeCheckInputs = [
+    pylance
+    pytestCheckHook
+  ]
+  ++ lib.flatten (lib.attrValues optional-dependencies);
+
+  # Tests require pylance, which is a circular dependency
+  doCheck = false;
+
+  passthru.tests.pytest = lance-namespace.overridePythonAttrs {
+    disabledTests = [
+      # AttributeError: 'function' object has no attribute 'write_dataset'
+      "test_create_table"
+      "test_describe_table"
+      "test_drop_table"
+      "test_list_tables"
+
+      # RuntimeError: Failed to list tables: Operator.list() got an unexpected keyword argument 'recursive'
+      "test_create_empty_table"
+      "test_empty_list_tables"
+
+      # lance_namespace.unity.LanceNamespaceException: Failed to drop namespace: BehaviorEnum
+      "test_drop_namespace"
+
+      # pydantic_core._pydantic_core.ValidationError: 1 validation error for ListNamespacesResponse namespaces
+      "test_list_namespaces_schemas"
+      "test_list_namespaces_top_level"
+    ];
+
+    doCheck = true;
+  };
+
+  meta = {
+    description = "Open specification on top of the storage-based Lance table and file format to standardize access to a collection of Lance tables";
+    homepage = "https://github.com/lancedb/lance-namespace/tree/main/python/lance_namespace";
+    license = lib.licenses.asl20;
+    maintainers = with lib.maintainers; [ GaetanLepage ];
+  };
+}
diff --git a/pkgs/top-level/python-packages.nix b/pkgs/top-level/python-packages.nix
index a271c4f89dac..86cfe536f474 100644
--- a/pkgs/top-level/python-packages.nix
+++ b/pkgs/top-level/python-packages.nix
@@ -8000,6 +8000,8 @@ self: super: with self; {
 
   lammps = callPackage ../development/python-modules/lammps { inherit (pkgs) lammps; };
 
+  lance-namespace = callPackage ../development/python-modules/lance-namespace { };
+
   lance-namespace-urllib3-client =
     callPackage ../development/python-modules/lance-namespace-urllib3-client
       { };
