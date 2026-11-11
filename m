From: "phanirithvij" <phanirithvij2000@gmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 08/12] python3Packages.datalab-capsule: init at 0.2.0
Date: Wed, 11 Nov 2026 17:48:56 +0000
Message-ID: <586824.patch.a44c22be3d86@nixpkgs.nixlore.dev>
In-Reply-To: <586824@nixpkgs.nixlore.dev>
References: <586824@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/586824/commits/a44c22be3d860dcc4bdec8cf59b33c33ea9290e5
X-GitHub-Login: phanirithvij
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Signed-off-by: phanirithvij <phanirithvij2000@gmail.com>
---
 .../datalab-capsule/default.nix               | 70 +++++++++++++++++++
 pkgs/top-level/python-packages.nix            |  2 +
 2 files changed, 72 insertions(+)
 create mode 100644 pkgs/development/python-modules/datalab-capsule/default.nix

diff --git a/pkgs/development/python-modules/datalab-capsule/default.nix b/pkgs/development/python-modules/datalab-capsule/default.nix
new file mode 100644
index 000000000000..16802bae14fa
--- /dev/null
+++ b/pkgs/development/python-modules/datalab-capsule/default.nix
@@ -0,0 +1,70 @@
+{
+  lib,
+  buildPythonPackage,
+  fetchFromGitHub,
+
+  # build-system
+  setuptools,
+
+  # dependencies
+  jsonschema,
+
+  # optional-dependencies
+  fastapi,
+  uvicorn,
+  numpy,
+
+  # tests
+  pytestCheckHook,
+  h5py,
+}:
+
+buildPythonPackage (finalAttrs: {
+  pname = "datalab-capsule";
+  version = "0.2.0";
+  pyproject = true;
+
+  src = fetchFromGitHub {
+    owner = "DataLab-Platform";
+    repo = "DataLab-Capsule";
+    tag = "v${finalAttrs.version}";
+    hash = "sha256-cVQr5F+h+OSn72clCndZmokknyNcCt9O8gYuFj0eFrs=";
+  };
+
+  build-system = [
+    setuptools
+  ];
+
+  dependencies = [
+    jsonschema
+  ];
+
+  optional-dependencies = {
+    hdf5 = [
+      h5py
+      numpy
+    ];
+    registry = [
+      fastapi
+      uvicorn
+    ];
+  };
+
+  pythonImportsCheck = [
+    "datalab_capsule"
+  ];
+
+  nativeCheckInputs = [
+    pytestCheckHook
+    h5py
+  ];
+
+  meta = {
+    description = "Exchange and verify scientific workspace provenance as open RO-Crate capsules";
+    homepage = "https://github.com/DataLab-Platform/DataLab-Capsule";
+    changelog = "https://github.com/DataLab-Platform/DataLab-Capsule/releases/tag/${finalAttrs.src.rev}";
+    mainProgram = "workspace-capsule";
+    license = lib.licenses.bsd3;
+    teams = with lib.teams; [ ngi ];
+  };
+})
diff --git a/pkgs/top-level/python-packages.nix b/pkgs/top-level/python-packages.nix
index 7f79b25e5d12..7dbf8a7d46de 100644
--- a/pkgs/top-level/python-packages.nix
+++ b/pkgs/top-level/python-packages.nix
@@ -4154,6 +4154,8 @@ self: super: with self; {
     protoc = pkgs.protobuf;
   };
 
+  datalab-capsule = callPackage ../development/python-modules/datalab-capsule { };
+
   datalab-platform = callPackage ../development/python-modules/datalab-platform { };
 
   datalad = callPackage ../development/python-modules/datalad { };
