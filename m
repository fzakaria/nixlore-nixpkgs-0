From: "Gaetan Lepage" <gaetan@glepage.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] python3Packages.kernels: 0.11.7 -> 0.15.1
Date: Sat, 30 May 2026 23:14:17 +0000
Message-ID: <526160.patch.397d7518b5db@nixpkgs.nixlore.dev>
In-Reply-To: <526160@nixpkgs.nixlore.dev>
References: <526160@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/526160/commits/397d7518b5db2818d16f36abb35337a67142a9e2
X-GitHub-Login: GaetanLepage
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Diff: https://github.com/huggingface/kernels/compare/v0.11.7...v0.15.1

Changelog: https://github.com/huggingface/kernels/releases/tag/v0.15.1
---
 .../python-modules/kernels-data/default.nix   | 55 +++++++++++++++++++
 .../python-modules/kernels/default.nix        | 29 +++++++---
 pkgs/top-level/python-packages.nix            |  2 +
 3 files changed, 79 insertions(+), 7 deletions(-)
 create mode 100644 pkgs/development/python-modules/kernels-data/default.nix

diff --git a/pkgs/development/python-modules/kernels-data/default.nix b/pkgs/development/python-modules/kernels-data/default.nix
new file mode 100644
index 000000000000..1642eb865a2f
--- /dev/null
+++ b/pkgs/development/python-modules/kernels-data/default.nix
@@ -0,0 +1,55 @@
+{
+  lib,
+  buildPythonPackage,
+  fetchFromGitHub,
+  kernels,
+
+  # build-system
+  rustPlatform,
+
+  # dependencies
+  huggingface-hub,
+  kernels-data,
+  packaging,
+  pyyaml,
+  tomlkit,
+}:
+buildPythonPackage (finalAttrs: {
+  pname = "kernels-data";
+  inherit (kernels) src version;
+  pyproject = true;
+  __structuredAttrs = true;
+
+  # sourceRoot = "${finalAttrs.src.name}/kernels-data/bindings/python";
+  buildAndTestSubdir = "kernels-data/bindings/python";
+
+  cargoDeps = rustPlatform.fetchCargoVendor {
+    inherit (finalAttrs)
+      pname
+      version
+      src
+      # sourceRoot
+      ;
+    hash = "sha256-zcgxnQfEPEqBMoNe6yqFhGyfVhrgaao56Rwcm9J3Fi8=";
+  };
+
+  build-system = [
+    rustPlatform.maturinBuildHook
+  ];
+
+  dependencies = [
+  ];
+
+  # Tests require pervasive internet access
+  doCheck = false;
+
+  pythonImportsCheck = [ "kernels" ];
+
+  meta = {
+    description = "Load compute kernels from the Huggingface Hub";
+    homepage = "https://github.com/huggingface/kernels";
+    changelog = "https://github.com/huggingface/kernels/releases/tag/${finalAttrs.src.tag}";
+    license = lib.licenses.asl20;
+    maintainers = with lib.maintainers; [ osbm ];
+  };
+})
diff --git a/pkgs/development/python-modules/kernels/default.nix b/pkgs/development/python-modules/kernels/default.nix
index bfd5b9d4db61..739011b6cca4 100644
--- a/pkgs/development/python-modules/kernels/default.nix
+++ b/pkgs/development/python-modules/kernels/default.nix
@@ -2,27 +2,42 @@
   lib,
   buildPythonPackage,
   fetchFromGitHub,
-  huggingface-hub,
+
+  # build-system
   setuptools,
+
+  # dependencies
+  huggingface-hub,
+  kernels-data,
+  packaging,
+  pyyaml,
+  tomlkit,
 }:
-buildPythonPackage rec {
+buildPythonPackage (finalAttrs: {
   pname = "kernels";
-  version = "0.11.7";
+  version = "0.15.1";
   pyproject = true;
+  __structuredAttrs = true;
 
   src = fetchFromGitHub {
     owner = "huggingface";
     repo = "kernels";
-    tag = "v${version}";
-    hash = "sha256-OUOCC7ViRWqRZIUpK31ItWsNc0F87dBpAg/Lql1LWp4=";
+    tag = "v${finalAttrs.version}";
+    hash = "sha256-NyFVWaJat5uwT8edzyIQuPfleVP+hg45an+rux6bIfo=";
   };
 
+  sourceRoot = "${finalAttrs.src.name}/kernels";
+
   build-system = [
     setuptools
   ];
 
   dependencies = [
     huggingface-hub
+    kernels-data
+    packaging
+    pyyaml
+    tomlkit
   ];
 
   # Tests require pervasive internet access
@@ -33,8 +48,8 @@ buildPythonPackage rec {
   meta = {
     description = "Load compute kernels from the Huggingface Hub";
     homepage = "https://github.com/huggingface/kernels";
-    changelog = "https://github.com/huggingface/kernels/releases/tag/${src.tag}";
+    changelog = "https://github.com/huggingface/kernels/releases/tag/${finalAttrs.src.tag}";
     license = lib.licenses.asl20;
     maintainers = with lib.maintainers; [ osbm ];
   };
-}
+})
diff --git a/pkgs/top-level/python-packages.nix b/pkgs/top-level/python-packages.nix
index f8b09738955a..2b2528338dfb 100644
--- a/pkgs/top-level/python-packages.nix
+++ b/pkgs/top-level/python-packages.nix
@@ -8390,6 +8390,8 @@ self: super: with self; {
 
   kernels = callPackage ../development/python-modules/kernels { };
 
+  kernels-data = callPackage ../development/python-modules/kernels-data { };
+
   kestra = callPackage ../development/python-modules/kestra { };
 
   keyboard = callPackage ../development/python-modules/keyboard { };
