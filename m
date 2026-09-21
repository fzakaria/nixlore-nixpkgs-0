From: "Marcos Kanagawa" <marcos@kanagawa.io>
To: nixpkgs@nixlore.dev
Subject: [PATCH 5/6] python3Packages.vtracer: init at 0.6.15
Date: Mon, 21 Sep 2026 11:48:01 +0000
Message-ID: <565514.patch.fcf3f68c1521@nixpkgs.nixlore.dev>
In-Reply-To: <565514@nixpkgs.nixlore.dev>
References: <565514@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/565514/commits/fcf3f68c1521cdcb995716572bcdc02353baee4f
X-GitHub-Login: KanagawaMarcos
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Python bindings for the VTracer raster to vector converter, implemented
in Rust. Needed by rayforge, which is added in this same pull request.

https://github.com/visioncortex/vtracer

Assisted-by: Claude Code (claude-opus-5)
---
 .../python-modules/vtracer/default.nix        | 40 +++++++++++++++++++
 pkgs/top-level/python-packages.nix            |  2 +
 2 files changed, 42 insertions(+)
 create mode 100644 pkgs/development/python-modules/vtracer/default.nix

diff --git a/pkgs/development/python-modules/vtracer/default.nix b/pkgs/development/python-modules/vtracer/default.nix
new file mode 100644
index 000000000000..d086fda2cf68
--- /dev/null
+++ b/pkgs/development/python-modules/vtracer/default.nix
@@ -0,0 +1,40 @@
+{
+  lib,
+  buildPythonPackage,
+  fetchPypi,
+  cargo,
+  rustc,
+  rustPlatform,
+}:
+
+buildPythonPackage rec {
+  pname = "vtracer";
+  version = "0.6.15";
+  pyproject = true;
+
+  src = fetchPypi {
+    inherit pname version;
+    hash = "sha256-9/OZQ9H8jp3IL1NgpA6UGq9MkWbY3zDD9qLajMId/FI=";
+  };
+
+  cargoDeps = rustPlatform.fetchCargoVendor {
+    inherit pname version src;
+    hash = "sha256-pMI73XXmFEcOwjs2/qmxI6oTd84OrVAUiLG2WZVQ0Gk=";
+  };
+
+  nativeBuildInputs = [
+    rustPlatform.cargoSetupHook
+    rustPlatform.maturinBuildHook
+    cargo
+    rustc
+  ];
+
+  pythonImportsCheck = [ "vtracer" ];
+
+  meta = {
+    description = "Raster to vector graphics converter";
+    homepage = "https://github.com/visioncortex/vtracer";
+    license = lib.licenses.mit;
+    maintainers = with lib.maintainers; [ kanagawamarcos ];
+  };
+}
diff --git a/pkgs/top-level/python-packages.nix b/pkgs/top-level/python-packages.nix
index 70c8f6dd3336..58d8abdbbb82 100644
--- a/pkgs/top-level/python-packages.nix
+++ b/pkgs/top-level/python-packages.nix
@@ -22392,6 +22392,8 @@ self: super: with self; {
     }
   );
 
+  vtracer = callPackage ../development/python-modules/vtracer { };
+
   vttlib = callPackage ../development/python-modules/vttlib { };
 
   vulkan = callPackage ../development/python-modules/vulkan { };
