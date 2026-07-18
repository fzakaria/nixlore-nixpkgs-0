From: "KunyaKud" <wafuu@posteo.net>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/2] python3Packages.pillow-jxl-plugin: init at 1.3.8
Date: Sat, 18 Jul 2026 19:43:14 +0000
Message-ID: <543307.patch.4cb2a3be50c2@nixpkgs.nixlore.dev>
In-Reply-To: <543307@nixpkgs.nixlore.dev>
References: <543307@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/543307/commits/4cb2a3be50c272eeebd9b57fa2f9696e84090b6d
X-GitHub-Login: KunyaKud
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 .../pillow-jxl-plugin/default.nix             | 68 +++++++++++++++++++
 pkgs/top-level/python-packages.nix            |  2 +
 2 files changed, 70 insertions(+)
 create mode 100644 pkgs/development/python-modules/pillow-jxl-plugin/default.nix

diff --git a/pkgs/development/python-modules/pillow-jxl-plugin/default.nix b/pkgs/development/python-modules/pillow-jxl-plugin/default.nix
new file mode 100644
index 000000000000..4d6363dd7ac1
--- /dev/null
+++ b/pkgs/development/python-modules/pillow-jxl-plugin/default.nix
@@ -0,0 +1,68 @@
+{
+  lib,
+  buildPythonPackage,
+  pytestCheckHook,
+  fetchPypi,
+  rustPlatform,
+  maturin,
+  cmake,
+  packaging,
+  pillow,
+  numpy,
+}:
+
+buildPythonPackage (finalAttrs: {
+  pname = "pillow-jxl-plugin";
+  version = "1.3.8";
+  pyproject = true;
+  __structuredAttrs = true;
+
+  # Contains Cargo.lock
+  src = fetchPypi {
+    pname = "pillow_jxl_plugin";
+    inherit (finalAttrs) version;
+    hash = "sha256-RDD9d1eJl0IHnFSKfSU31tY88PHTIxgAlbwPbwPZ1Po=";
+  };
+
+  build-system = [ maturin ];
+
+  nativeBuildInputs = with rustPlatform; [
+    cargoSetupHook
+    maturinBuildHook
+    cmake
+  ];
+
+  dontUseCmakeConfigure = true;
+
+  cargoDeps = rustPlatform.fetchCargoVendor {
+    inherit (finalAttrs) src;
+    hash = "sha256-IiVTlKtKkfZnRXme7QFA5MS8PPiL8+riOYOEoNaHHXc=";
+  };
+
+  dependencies = [
+    packaging
+    pillow
+  ];
+
+  doCheck = false;
+
+  nativeCheckInputs = [
+    pytestCheckHook
+    numpy
+  ];
+
+  pythonImportsCheck = [
+    "pillow_jxl"
+  ];
+
+  meta = {
+    changelog = "https://github.com/Isotr0py/pillow-jpegxl-plugin/releases/tag/v${finalAttrs.version}";
+    description = "Pillow plugin that adds support for JPEG XL files";
+    homepage = "https://github.com/Isotr0py/pillow-jpegxl-plugin";
+    license = lib.licenses.gpl3Only;
+    maintainers = with lib.maintainers; [
+      dandellion
+      KunyaKud
+    ];
+  };
+})
diff --git a/pkgs/top-level/python-packages.nix b/pkgs/top-level/python-packages.nix
index 115f30770f75..d6955be39201 100644
--- a/pkgs/top-level/python-packages.nix
+++ b/pkgs/top-level/python-packages.nix
@@ -13202,6 +13202,8 @@ self: super: with self; {
 
   pillow-jpls = callPackage ../development/python-modules/pillow-jpls { };
 
+  pillow-jxl-plugin = callPackage ../development/python-modules/pillow-jxl-plugin { };
+
   pillowfight = callPackage ../development/python-modules/pillowfight { };
 
   pims = callPackage ../development/python-modules/pims { };
