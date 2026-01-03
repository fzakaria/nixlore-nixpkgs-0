From: "ryota2357" <noreply@ryota2357.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] python3Packages.pymupdf-layout: init at 1.26.6
Date: Sat, 03 Jan 2026 13:48:39 +0000
Message-ID: <476599.patch.bb7c4ba6496d@nixpkgs.nixlore.dev>
In-Reply-To: <476599@nixpkgs.nixlore.dev>
References: <476599@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/476599/commits/bb7c4ba6496db13634d23b789f313199924a75bb
X-GitHub-Login: ryota2357
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 .../python-modules/pymupdf-layout/default.nix | 95 +++++++++++++++++++
 pkgs/top-level/python-packages.nix            |  2 +
 2 files changed, 97 insertions(+)
 create mode 100644 pkgs/development/python-modules/pymupdf-layout/default.nix

diff --git a/pkgs/development/python-modules/pymupdf-layout/default.nix b/pkgs/development/python-modules/pymupdf-layout/default.nix
new file mode 100644
index 000000000000..5d7e95684e89
--- /dev/null
+++ b/pkgs/development/python-modules/pymupdf-layout/default.nix
@@ -0,0 +1,95 @@
+{
+  lib,
+  stdenv,
+  buildPythonPackage,
+  fetchPypi,
+  pythonOlder,
+  python,
+  runCommand,
+
+  # dependencies
+  pymupdf,
+  pyyaml,
+  numpy,
+  onnxruntime,
+  networkx,
+}:
+
+buildPythonPackage rec {
+  pname = "pymupdf-layout";
+  version = "1.26.6";
+  format = "wheel";
+
+  disabled = pythonOlder "3.9";
+
+  src =
+    let
+      platforms = {
+        aarch64-darwin = {
+          platform = "macosx_11_0_arm64";
+          hash = "sha256-8dRfcuwI739kSShIfnoGffbfYxctaC0LsFFYiW0NnHE=";
+        };
+        x86_64-darwin = {
+          platform = "macosx_10_9_x86_64";
+          hash = "sha256-1jL4MgjbiyRgDrisVNMTX6tqsfJRo4+mBh50cOgblIE=";
+        };
+        aarch64-linux = {
+          platform = "manylinux_2_28_aarch64";
+          hash = "sha256-BWG5SFpqwaQLseLsehZIqmTkvlbasvORgrEaaePkMCQ=";
+        };
+        x86_64-linux = {
+          platform = "manylinux_2_28_x86_64";
+          hash = "sha256-7o4r/tEtS2QhsnofiYN6wJ2Lw/eD95Zw2zl+wkYUvz0=";
+        };
+      };
+      info =
+        platforms.${stdenv.hostPlatform.system}
+          or (throw "pymupdf-layout: Unsupported system: ${stdenv.hostPlatform.system}");
+    in
+    fetchPypi {
+      pname = "pymupdf_layout";
+      inherit version format;
+      inherit (info) platform hash;
+      python = "cp310";
+      abi = "abi3";
+      dist = "cp310";
+    };
+
+  # curl https://pypi.org/pypi/pymupdf-layout/json | jq .info.requires_dist
+  dependencies = [
+    pymupdf
+    pyyaml
+    numpy
+    onnxruntime
+    networkx
+  ];
+
+  doCheck = false;
+
+  # pythonImportsCheck doesn't work because pymupdf is not an Implicit Namespace Package (PEP 420).
+  # pythonImportsCheck = [ "pymupdf.layout" ];
+  # Use passthru.tests to verify imports in a merged environment.
+  passthru.tests.import =
+    runCommand "pymupdf-layout-import-test"
+      {
+        nativeBuildInputs = [ (python.withPackages (ps: [ ps.pymupdf-layout ])) ];
+      }
+      ''
+        python -c "import pymupdf.layout; print('pymupdf.layout imported successfully')"
+        touch $out
+      '';
+
+  meta = {
+    description = "Lightweight layout analysis extension for PyMuPDF";
+    homepage = "https://pypi.org/project/pymupdf-layout/";
+    license = lib.licenses.unfree;
+    maintainers = with lib.maintainers; [ ryota2357 ];
+    sourceProvenance = with lib.sourceTypes; [ binaryNativeCode ];
+    platforms = [
+      "aarch64-darwin"
+      "x86_64-darwin"
+      "aarch64-linux"
+      "x86_64-linux"
+    ];
+  };
+}
diff --git a/pkgs/top-level/python-packages.nix b/pkgs/top-level/python-packages.nix
index b9f0fc43bfae..06ec52b41f31 100644
--- a/pkgs/top-level/python-packages.nix
+++ b/pkgs/top-level/python-packages.nix
@@ -13953,6 +13953,8 @@ self: super: with self; {
 
   pymupdf-fonts = callPackage ../development/python-modules/pymupdf-fonts { };
 
+  pymupdf-layout = callPackage ../development/python-modules/pymupdf-layout { };
+
   pymupdf4llm = callPackage ../development/python-modules/pymupdf4llm { };
 
   pymvglive = callPackage ../development/python-modules/pymvglive { };
