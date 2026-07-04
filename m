From: "Gaetan Lepage" <gaetan@glepage.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/2] python3Packages.warp-nn: init at 0.3.0
Date: Sat, 04 Jul 2026 22:17:03 +0000
Message-ID: <538509.patch.4e98de0f09ff@nixpkgs.nixlore.dev>
In-Reply-To: <538509@nixpkgs.nixlore.dev>
References: <538509@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/538509/commits/4e98de0f09ffbf029d8288e494ab64cc8e893f04
X-GitHub-Login: GaetanLepage
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 .../python-modules/warp-nn/default.nix        | 56 +++++++++++++++++++
 pkgs/top-level/python-packages.nix            |  2 +
 2 files changed, 58 insertions(+)
 create mode 100644 pkgs/development/python-modules/warp-nn/default.nix

diff --git a/pkgs/development/python-modules/warp-nn/default.nix b/pkgs/development/python-modules/warp-nn/default.nix
new file mode 100644
index 000000000000..39ced41c0bd8
--- /dev/null
+++ b/pkgs/development/python-modules/warp-nn/default.nix
@@ -0,0 +1,56 @@
+{
+  lib,
+  buildPythonPackage,
+  fetchFromGitHub,
+
+  # build-system
+  setuptools,
+
+  # dependencies
+  warp-lang,
+
+  # tests
+  hypothesis,
+  pytestCheckHook,
+  torch,
+  writableTmpDirAsHomeHook,
+}:
+
+buildPythonPackage (finalAttrs: {
+  pname = "warp-nn";
+  version = "0.3.0";
+  pyproject = true;
+  __structuredAttrs = true;
+
+  src = fetchFromGitHub {
+    owner = "NVIDIA";
+    repo = "warp-nn";
+    tag = "v${finalAttrs.version}";
+    hash = "sha256-dziGJhuuLHy8gEB39tvpLTHjPOwz6YVhsCB6KbIb7vI=";
+  };
+
+  build-system = [
+    setuptools
+  ];
+
+  dependencies = [
+    warp-lang
+  ];
+
+  pythonImportsCheck = [ "warp_nn" ];
+
+  nativeCheckInputs = [
+    hypothesis
+    pytestCheckHook
+    torch
+    writableTmpDirAsHomeHook
+  ];
+
+  meta = {
+    description = "CUDA Graphable Neural Networks for NVIDIA Warp";
+    homepage = "https://github.com/NVIDIA/warp-nn";
+    changelog = "https://github.com/NVIDIA/warp-nn/blob/${finalAttrs.src.tag}/CHANGELOG.md";
+    license = lib.licenses.tost;
+    maintainers = with lib.maintainers; [ GaetanLepage ];
+  };
+})
diff --git a/pkgs/top-level/python-packages.nix b/pkgs/top-level/python-packages.nix
index 4be55798cb7b..09917c9e846c 100644
--- a/pkgs/top-level/python-packages.nix
+++ b/pkgs/top-level/python-packages.nix
@@ -21981,6 +21981,8 @@ self: super: with self; {
     llvmPackages = pkgs.llvmPackages_21;
   };
 
+  warp-nn = callPackage ../development/python-modules/warp-nn { };
+
   warrant = callPackage ../development/python-modules/warrant { };
 
   warrant-lite = callPackage ../development/python-modules/warrant-lite { };
