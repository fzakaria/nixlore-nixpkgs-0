From: "Fabian Affolter" <mail@fabian-affolter.ch>
To: nixpkgs@nixlore.dev
Subject: [PATCH 09/11] python3Packages.spdx-python-model: init at 0.0.6
Date: Sun, 16 Aug 2026 22:53:51 +0000
Message-ID: <553463.patch.ad6426710cd1@nixpkgs.nixlore.dev>
In-Reply-To: <553463@nixpkgs.nixlore.dev>
References: <553463@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/553463/commits/ad6426710cd1738fa1f355bcb80ae41d24f999ea
X-GitHub-Login: fabaff
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Generated Python code for SPDX Spec version 3

https://github.com/spdx/spdx-python-model
---
 .../spdx-python-model/default.nix             | 79 +++++++++++++++++++
 pkgs/top-level/python-packages.nix            |  2 +
 2 files changed, 81 insertions(+)
 create mode 100644 pkgs/development/python-modules/spdx-python-model/default.nix

diff --git a/pkgs/development/python-modules/spdx-python-model/default.nix b/pkgs/development/python-modules/spdx-python-model/default.nix
new file mode 100644
index 000000000000..e58253237175
--- /dev/null
+++ b/pkgs/development/python-modules/spdx-python-model/default.nix
@@ -0,0 +1,79 @@
+{
+  lib,
+  buildPythonPackage,
+  fetchFromGitHub,
+  fetchurl,
+  hatch-build-scripts,
+  hatchling,
+  nix-update-script,
+  pytestCheckHook,
+  runCommandLocal,
+  shacl2code,
+}:
+
+let
+  spdxModel = fetchurl {
+    url = "https://raw.githubusercontent.com/spdx/spdx-spec/gh-pages/3.0.1/rdf/spdx-model.ttl";
+    hash = "sha256-MOu0ry1wqYCQRO9G9EzD3FElIm1w+BilDtLh1fQExZM=";
+  };
+
+  spdxJsonLdAnnotations = fetchurl {
+    url = "https://raw.githubusercontent.com/spdx/spdx-spec/gh-pages/3.0.1/rdf/jsonld-annotations.ttl";
+    hash = "sha256-xqVLUSMOsr87MTAlRq8gHzA+C3kxwdtATX9bcrb4Y+Y=";
+  };
+
+  spdxContext = fetchurl {
+    url = "https://raw.githubusercontent.com/spdx/spdx-spec/gh-pages/3.0.1/rdf/spdx-context.jsonld";
+    hash = "sha256-xysJKPCUyD5cEneE7bHryir3ShBPyswAfDMrI8vHiL0=";
+  };
+
+  spdxData = runCommandLocal "spdx-python-model-spdx-data" { } ''
+    mkdir -p "$out/3.0.1"
+    ln -s ${spdxModel} "$out/3.0.1/spdx-model.ttl"
+    ln -s ${spdxJsonLdAnnotations} "$out/3.0.1/spdx-json-serialize-annotations.ttl"
+    ln -s ${spdxContext} "$out/3.0.1/spdx-context.jsonld"
+  '';
+in
+buildPythonPackage (finalAttrs: {
+  pname = "spdx-python-model";
+  version = "0.0.6";
+  pyproject = true;
+
+  __structuredAttrs = true;
+
+  src = fetchFromGitHub {
+    owner = "spdx";
+    repo = "spdx-python-model";
+    tag = "v${finalAttrs.version}";
+    hash = "sha256-cf9fNjyeVEVeF41zLS29wB4eJKSam2O0pHZC1JpiLvI=";
+  };
+
+  postPatch = ''
+    substituteInPlace pyproject.toml \
+      --replace-fail '"shacl2code == 1.1.0",' '"shacl2code",'
+  '';
+
+  build-system = [
+    hatch-build-scripts
+    hatchling
+    shacl2code
+  ];
+
+  nativeCheckInputs = [ pytestCheckHook ];
+
+  preBuild = ''
+    export SHACL2CODE_SPDX_DIR="${spdxData}"
+  '';
+
+  pythonImportsCheck = [ "spdx_python_model" ];
+
+  passthru.updateScript = nix-update-script { };
+
+  meta = {
+    description = "Generated Python code for SPDX Spec version 3";
+    homepage = "https://github.com/spdx/spdx-python-model";
+    changelog = "https://github.com/spdx/spdx-python-model/releases/tag/${finalAttrs.src.tag}";
+    license = lib.licenses.asl20;
+    maintainers = with lib.maintainers; [ fab ];
+  };
+})
diff --git a/pkgs/top-level/python-packages.nix b/pkgs/top-level/python-packages.nix
index 5ac8f6f4033f..52cb86a0e029 100644
--- a/pkgs/top-level/python-packages.nix
+++ b/pkgs/top-level/python-packages.nix
@@ -19369,6 +19369,8 @@ self: super: with self; {
 
   spdx-license-list = callPackage ../development/python-modules/spdx-license-list { };
 
+  spdx-python-model = callPackage ../development/python-modules/spdx-python-model { };
+
   spdx-tools = callPackage ../development/python-modules/spdx-tools { };
 
   speak2mary = callPackage ../development/python-modules/speak2mary { };
