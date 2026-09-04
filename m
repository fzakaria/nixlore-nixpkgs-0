From: "alexbunt" <git@alexbunt.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 2/3] python3Packages.kernels-data: init at 0.16.1
Date: Fri, 04 Sep 2026 15:57:10 +0000
Message-ID: <559945.patch.509f2a85db35@nixpkgs.nixlore.dev>
In-Reply-To: <559945@nixpkgs.nixlore.dev>
References: <559945@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/559945/commits/509f2a85db359f3ef858f19668c6f5d6d394cce3
X-GitHub-Login: UnluckyParsnip
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Changelog: https://github.com/huggingface/kernels/releases/tag/v0.16.1
Diff: https://github.com/huggingface/kernels/compare/v0.11.7...v0.16.1
---
 .../python-modules/kernels-data/default.nix   | 50 +++++++++++++++++++
 .../python-modules/kernels/default.nix        | 19 +++++++
 pkgs/top-level/python-packages.nix            |  2 +
 3 files changed, 71 insertions(+)
 create mode 100644 pkgs/development/python-modules/kernels-data/default.nix

diff --git a/pkgs/development/python-modules/kernels-data/default.nix b/pkgs/development/python-modules/kernels-data/default.nix
new file mode 100644
index 000000000000..c1833573327e
--- /dev/null
+++ b/pkgs/development/python-modules/kernels-data/default.nix
@@ -0,0 +1,50 @@
+{
+  lib,
+  buildPythonPackage,
+  fetchFromGitHub,
+  rustPlatform,
+}:
+
+buildPythonPackage (finalAttrs: {
+  pname = "kernels-data";
+  version = "0.16.1";
+  pyproject = true;
+
+  src = fetchFromGitHub {
+    owner = "huggingface";
+    repo = "kernels";
+    tag = "v${finalAttrs.version}";
+    hash = "sha256-mrPGykU07PwelebEitr0HDZemZ8WzBhMflBBirQnzAQ=";
+  };
+
+  sourceRoot = "${finalAttrs.src.name}/kernels-data/bindings/python";
+  cargoRoot = "../../..";
+
+  cargoDeps = rustPlatform.fetchCargoVendor {
+    inherit (finalAttrs)
+      pname
+      version
+      src
+      sourceRoot
+      cargoRoot
+      ;
+    hash = "sha256-ItMTFRgAk+hthmOsNVIlBIQReiY5ZMviR1Zp8pzL2QA=";
+  };
+
+  build-system = with rustPlatform; [
+    cargoSetupHook
+    maturinBuildHook
+  ];
+
+  env.CARGO_TARGET_DIR = "target";
+
+  pythonImportsCheck = [ "kernels_data" ];
+
+  meta = {
+    description = "Kernels data structures";
+    homepage = "https://github.com/huggingface/kernels";
+    changelog = "https://github.com/huggingface/kernels/releases/tag/v${finalAttrs.version}";
+    license = lib.licenses.asl20;
+    maintainers = with lib.maintainers; [ osbm ];
+  };
+})
diff --git a/pkgs/development/python-modules/kernels/default.nix b/pkgs/development/python-modules/kernels/default.nix
index 191170d173d5..6e9396df536c 100644
--- a/pkgs/development/python-modules/kernels/default.nix
+++ b/pkgs/development/python-modules/kernels/default.nix
@@ -3,7 +3,15 @@
   buildPythonPackage,
   fetchFromGitHub,
   huggingface-hub,
+  kernels-data,
+  packaging,
+  pythonOlder,
+  pyyaml,
   setuptools,
+  sigstore,
+  tomli,
+  tomlkit,
+  typing-extensions,
 }:
 buildPythonPackage rec {
   pname = "kernels";
@@ -17,12 +25,23 @@ buildPythonPackage rec {
     hash = "sha256-mrPGykU07PwelebEitr0HDZemZ8WzBhMflBBirQnzAQ=";
   };
 
+  sourceRoot = "${src.name}/kernels";
+
   build-system = [
     setuptools
   ];
 
   dependencies = [
     huggingface-hub
+    kernels-data
+    packaging
+    pyyaml
+    sigstore
+    tomlkit
+  ]
+  ++ lib.optionals (pythonOlder "3.11") [
+    tomli
+    typing-extensions
   ];
 
   # Tests require pervasive internet access
diff --git a/pkgs/top-level/python-packages.nix b/pkgs/top-level/python-packages.nix
index b55259ee5e43..51daa664156a 100644
--- a/pkgs/top-level/python-packages.nix
+++ b/pkgs/top-level/python-packages.nix
@@ -9114,6 +9114,8 @@ self: super: with self; {
 
   kernels = callPackage ../development/python-modules/kernels { };
 
+  kernels-data = callPackage ../development/python-modules/kernels-data { };
+
   kestra = callPackage ../development/python-modules/kestra { };
 
   keyboard = callPackage ../development/python-modules/keyboard { };
