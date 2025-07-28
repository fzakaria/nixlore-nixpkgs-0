From: "MortenSlingsby" <morten.slingsby@eviny.no>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] python3Packages.arro3-core: init at 0.5.1
Date: Mon, 28 Jul 2025 13:14:31 +0000
Message-ID: <429086.patch.027f27575527@nixpkgs.nixlore.dev>
In-Reply-To: <429086@nixpkgs.nixlore.dev>
References: <429086@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/429086/commits/027f275755279a59ed84baab1ae94db83fd69a0b
X-GitHub-Login: MortenSlingsby
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 .../python-modules/arro3-core/default.nix     | 70 +++++++++++++++++++
 pkgs/top-level/python-packages.nix            |  2 +
 2 files changed, 72 insertions(+)
 create mode 100644 pkgs/development/python-modules/arro3-core/default.nix

diff --git a/pkgs/development/python-modules/arro3-core/default.nix b/pkgs/development/python-modules/arro3-core/default.nix
new file mode 100644
index 000000000000..1719500ccc02
--- /dev/null
+++ b/pkgs/development/python-modules/arro3-core/default.nix
@@ -0,0 +1,70 @@
+{
+  lib,
+  buildPythonPackage,
+  fetchFromGitHub,
+  rustPlatform,
+  geoarrow-types,
+  pyarrow,
+  numpy,
+  pandas,
+  pytestCheckHook,
+}:
+
+buildPythonPackage rec {
+  pname = "arro3-core";
+  version = "0.5.1";
+  format = "pyproject";
+
+  src = fetchFromGitHub {
+    owner = "kylebarron";
+    repo = "arro3";
+    tag = "py-v${version}";
+    hash = "sha256-RTr+mf5slfxxvXp9cwPuy08AZUswPtIIRz+vngdg/k0=";
+  };
+
+  sourceRoot = "${src.name}/arro3-core";
+
+  cargoRoot = "..";
+
+  cargoDeps = rustPlatform.fetchCargoVendor {
+    inherit version src;
+    pname = "${pname}-vendor";
+    hash = "sha256-YQA8Z86Ul8yAHncMgYrGmNe10KSpubHjaokCjaqTAxo=";
+  };
+
+  nativeBuildInputs = with rustPlatform; [
+    cargoSetupHook
+    maturinBuildHook
+  ];
+
+  env = {
+    CARGO_TARGET_DIR = "./target";
+  };
+
+  nativeCheckInputs = [
+    pytestCheckHook
+    geoarrow-types
+    pandas
+    pyarrow
+    numpy
+  ];
+
+  enabledTestPaths = [
+    "../tests/core"
+  ];
+
+  disabledTestPaths = [
+    # arro3-compute dependency has not been packaged
+    "../tests/core/test_buffer_protocol.py"
+  ];
+
+  pythonImportsCheck = [ "arro3.core" ];
+
+  meta = {
+    description = "Minimal Python library for Apache Arrow, connecting to the Rust arrow crate";
+    homepage = "https://github.com/kylebarron/arro3";
+    changelog = "https://github.com/kylebarron/arro3/releases/tag/py-v${version}";
+    license = lib.licenses.asl20;
+    maintainers = [ lib.maintainers.mslingsby ];
+  };
+}
diff --git a/pkgs/top-level/python-packages.nix b/pkgs/top-level/python-packages.nix
index 6c334e2c6269..f396ea3eea87 100644
--- a/pkgs/top-level/python-packages.nix
+++ b/pkgs/top-level/python-packages.nix
@@ -899,6 +899,8 @@ self: super: with self; {
 
   arris-tg2492lg = callPackage ../development/python-modules/arris-tg2492lg { };
 
+  arro3-core = callPackage ../development/python-modules/arro3-core { };
+
   arrow = callPackage ../development/python-modules/arrow { };
 
   arsenic = callPackage ../development/python-modules/arsenic { };
