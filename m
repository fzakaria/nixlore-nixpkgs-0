From: "t4ccer" <t4ccer@gmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/3] python3Packages.pdf-inspector: init at 0.2.6
Date: Wed, 16 Sep 2026 03:29:37 +0000
Message-ID: <563759.patch.1a27e469f0fc@nixpkgs.nixlore.dev>
In-Reply-To: <563759@nixpkgs.nixlore.dev>
References: <563759@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/563759/commits/1a27e469f0fcfdf4369c1555c526363b1bfbfa85
X-GitHub-Login: t4ccer
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 .../python-modules/pdf-inspector/default.nix  | 54 +++++++++++++++++++
 pkgs/top-level/python-packages.nix            |  2 +
 2 files changed, 56 insertions(+)
 create mode 100644 pkgs/development/python-modules/pdf-inspector/default.nix

diff --git a/pkgs/development/python-modules/pdf-inspector/default.nix b/pkgs/development/python-modules/pdf-inspector/default.nix
new file mode 100644
index 000000000000..2099ecf1e1be
--- /dev/null
+++ b/pkgs/development/python-modules/pdf-inspector/default.nix
@@ -0,0 +1,54 @@
+{
+  lib,
+  buildPythonPackage,
+  fetchPypi,
+  rustPlatform,
+}:
+
+buildPythonPackage (finalAttrs: {
+  pname = "pdf-inspector";
+  version = "0.2.6";
+  pyproject = true;
+
+  src = fetchPypi {
+    pname = "pdf_inspector";
+    inherit (finalAttrs) version;
+    hash = "sha256-W7OH85v3qTsCtJGItnC5eY+MzH5Y9o7uWIOlEqoFzrI=";
+  };
+
+  cargoDeps = rustPlatform.fetchCargoVendor {
+    inherit (finalAttrs) pname version src;
+    hash = "sha256-/PTqpmL2JdnK/Ejo3IAK/DqTSVrA9zTmFnmRPoc4tLc=";
+  };
+
+  # Non-wasm builds look up the bundled CMaps at runtime under CARGO_MANIFEST_DIR,
+  # which is the throwaway build directory, so point it at the installed copy instead.
+  postPatch = ''
+    substituteInPlace src/tounicode.rs \
+      --replace-fail 'Path::new(env!("CARGO_MANIFEST_DIR"))' 'Path::new("${placeholder "out"}/share/pdf-inspector")'
+  '';
+
+  postInstall = ''
+    mkdir -p $out/share/pdf-inspector/external
+    cp -r external/bcmaps $out/share/pdf-inspector/external/
+  '';
+
+  build-system = with rustPlatform; [
+    cargoSetupHook
+    maturinBuildHook
+  ];
+
+  maturinBuildFlags = [
+    "--features"
+    "python"
+  ];
+
+  pythonImportsCheck = [ "pdf_inspector" ];
+
+  meta = {
+    description = "Fast PDF inspection, classification, and text extraction";
+    homepage = "https://github.com/firecrawl/pdf-inspector";
+    license = lib.licenses.mit;
+    maintainers = with lib.maintainers; [ t4ccer ];
+  };
+})
diff --git a/pkgs/top-level/python-packages.nix b/pkgs/top-level/python-packages.nix
index 85d6880c651b..3119fd2ac682 100644
--- a/pkgs/top-level/python-packages.nix
+++ b/pkgs/top-level/python-packages.nix
@@ -13377,6 +13377,8 @@ self: super: with self; {
 
   pdbfixer = callPackage ../development/python-modules/pdbfixer { };
 
+  pdf-inspector = callPackage ../development/python-modules/pdf-inspector { };
+
   pdf-oxide = callPackage ../development/python-modules/pdf-oxide { };
 
   pdf2docx = callPackage ../development/python-modules/pdf2docx { };
