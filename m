From: "MortenSlingsby" <morten.slingsby@eviny.no>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] python3Packages.arro3: Init at 0.5.1
Date: Wed, 13 Aug 2025 11:50:08 +0000
Message-ID: <433369.patch.4113c68e441c@nixpkgs.nixlore.dev>
In-Reply-To: <433369@nixpkgs.nixlore.dev>
References: <433369@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/433369/commits/4113c68e441cea4bf1db6e48fe30424c4b9a1817
X-GitHub-Login: MortenSlingsby
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 .../python-modules/arro3/default.nix          | 122 ++++++++++++++++++
 pkgs/top-level/python-packages.nix            |   6 +
 2 files changed, 128 insertions(+)
 create mode 100644 pkgs/development/python-modules/arro3/default.nix

diff --git a/pkgs/development/python-modules/arro3/default.nix b/pkgs/development/python-modules/arro3/default.nix
new file mode 100644
index 000000000000..db8406ad71e2
--- /dev/null
+++ b/pkgs/development/python-modules/arro3/default.nix
@@ -0,0 +1,122 @@
+{
+  lib,
+  buildPythonPackage,
+  fetchFromGitHub,
+  rustPlatform,
+  pytestCheckHook,
+  geoarrow-types,
+  pyarrow,
+  numpy,
+  pandas,
+}:
+let
+  version = "0.5.1";
+
+  src = fetchFromGitHub {
+    owner = "kylebarron";
+    repo = "arro3";
+    tag = "py-v${version}";
+    hash = "sha256-RTr+mf5slfxxvXp9cwPuy08AZUswPtIIRz+vngdg/k0=";
+  };
+
+  cargoDeps = rustPlatform.fetchCargoVendor {
+    inherit version src;
+    pname = "arro3-vendor";
+    hash = "sha256-YQA8Z86Ul8yAHncMgYrGmNe10KSpubHjaokCjaqTAxo=";
+  };
+
+  commonMeta = {
+    homepage = "https://github.com/kylebarron/arro3";
+    changelog = "https://github.com/kylebarron/arro3/releases/tag/py-v${version}";
+    license = lib.licenses.asl20;
+    maintainers = [ lib.maintainers.mslingsby ];
+  };
+
+  buildArro3Package =
+    {
+      pname,
+      subdir,
+      description,
+      pythonImportsCheck,
+      dependencies ? [ ],
+    }:
+    buildPythonPackage rec {
+      inherit
+        pname
+        version
+        src
+        cargoDeps
+        dependencies
+        pythonImportsCheck
+        ;
+      pyproject = true;
+
+      sourceRoot = "${src.name}/${subdir}";
+      cargoRoot = "..";
+
+      nativeBuildInputs = with rustPlatform; [
+        cargoSetupHook
+        maturinBuildHook
+      ];
+
+      env = {
+        CARGO_TARGET_DIR = "./target";
+      };
+
+      # Avoid infinite recursion in tests.
+      # arro3-core tests depends on arro3-compute and arro3-compute depends on arro3-core
+      passthru.tests = { inherit arro3-tests; };
+
+      meta = commonMeta // {
+        inherit description;
+      };
+    };
+
+  arro3-core = buildArro3Package {
+    pname = "arro3-core";
+    subdir = "arro3-core";
+    description = "Core library for representing Arrow data in Python";
+    pythonImportsCheck = [ "arro3.core" ];
+  };
+
+  arro3-compute = buildArro3Package {
+    pname = "arro3-compute";
+    subdir = "arro3-compute";
+    description = "Rust-based compute kernels for Arrow in Python";
+    pythonImportsCheck = [ "arro3.compute" ];
+    dependencies = [ arro3-core ];
+  };
+
+  arro3-io = buildArro3Package {
+    pname = "arro3-io";
+    subdir = "arro3-io";
+    description = "Rust-based readers and writers for Arrow in Python";
+    pythonImportsCheck = [ "arro3.io" ];
+    dependencies = [ arro3-core ];
+  };
+
+  arro3-tests = buildPythonPackage {
+    pname = "arro3-tests";
+    version = arro3-core.version;
+
+    format = "other";
+    dontBuild = true;
+    dontInstall = true;
+
+    inherit src;
+
+    nativeCheckInputs = [
+      pytestCheckHook
+      geoarrow-types
+      pandas
+      pyarrow
+      numpy
+      arro3-core
+      arro3-compute
+      arro3-io
+    ];
+  };
+in
+{
+  inherit arro3-core arro3-io arro3-compute;
+}
diff --git a/pkgs/top-level/python-packages.nix b/pkgs/top-level/python-packages.nix
index 25391cad8ac1..69f040aac7bb 100644
--- a/pkgs/top-level/python-packages.nix
+++ b/pkgs/top-level/python-packages.nix
@@ -905,6 +905,12 @@ self: super: with self; {
 
   arris-tg2492lg = callPackage ../development/python-modules/arris-tg2492lg { };
 
+  arro3-compute = (callPackage ../development/python-modules/arro3 { }).arro3-compute;
+
+  arro3-core = (callPackage ../development/python-modules/arro3 { }).arro3-core;
+
+  arro3-io = (callPackage ../development/python-modules/arro3 { }).arro3-io;
+
   arrow = callPackage ../development/python-modules/arrow { };
 
   arsenic = callPackage ../development/python-modules/arsenic { };
