From: "Fabian Affolter" <mail@fabian-affolter.ch>
To: nixpkgs@nixlore.dev
Subject: [PATCH 064/100] python3Packages.kernels-data: init at 0.16.1
Date: Wed, 07 Oct 2026 18:12:59 +0000
Message-ID: <571450.patch.c88cb4975bb6@nixpkgs.nixlore.dev>
In-Reply-To: <571450@nixpkgs.nixlore.dev>
References: <571450@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/571450/commits/c88cb4975bb60adb455c0f7b8d6477ef139084a2
X-GitHub-Login: attilaolah
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Kernels data structures

https://pypi.org/project/kernels-data
---
 .../python-modules/kernels-data/default.nix   | 44 +++++++++++++++++++
 pkgs/top-level/python-packages.nix            |  2 +
 2 files changed, 46 insertions(+)
 create mode 100644 pkgs/development/python-modules/kernels-data/default.nix

diff --git a/pkgs/development/python-modules/kernels-data/default.nix b/pkgs/development/python-modules/kernels-data/default.nix
new file mode 100644
index 000000000000..bb036f86ed34
--- /dev/null
+++ b/pkgs/development/python-modules/kernels-data/default.nix
@@ -0,0 +1,44 @@
+{
+  lib,
+  buildPythonPackage,
+  fetchPypi,
+  cargo,
+  rustPlatform,
+  rustc,
+  nix-update-script,
+}:
+
+buildPythonPackage (finalAttrs: {
+  pname = "kernels-data";
+  version = "0.16.1";
+  pyproject = true;
+
+  src = fetchPypi {
+    pname = "kernels_data";
+    inherit (finalAttrs) version;
+    hash = "sha256-fcgEpfXyuJA6LwfZb2yMQopTnV2ibH+R6Wh6OOGbPxI=";
+  };
+
+  cargoDeps = rustPlatform.fetchCargoVendor {
+    inherit (finalAttrs) pname version src;
+    hash = "sha256-ItMTFRgAk+hthmOsNVIlBIQReiY5ZMviR1Zp8pzL2QA=";
+  };
+
+  build-system = [
+    cargo
+    rustPlatform.cargoSetupHook
+    rustPlatform.maturinBuildHook
+    rustc
+  ];
+
+  pythonImportsCheck = [ "kernels_data" ];
+
+  passthru.updateScript = nix-update-script { };
+
+  meta = {
+    description = "Kernels data structures";
+    homepage = "https://pypi.org/project/kernels-data";
+    license = lib.licenses.asl20;
+    maintainers = with lib.maintainers; [ fab ];
+  };
+})
diff --git a/pkgs/top-level/python-packages.nix b/pkgs/top-level/python-packages.nix
index 706cf7987f30..c07acaf83db4 100644
--- a/pkgs/top-level/python-packages.nix
+++ b/pkgs/top-level/python-packages.nix
@@ -9182,6 +9182,8 @@ self: super: with self; {
 
   kernels = callPackage ../development/python-modules/kernels { };
 
+  kernels-data = callPackage ../development/python-modules/kernels-data { };
+
   kestra = callPackage ../development/python-modules/kestra { };
 
   keyboard = callPackage ../development/python-modules/keyboard { };
