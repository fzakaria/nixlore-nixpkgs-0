From: "Fabian Affolter" <mail@fabian-affolter.ch>
To: nixpkgs@nixlore.dev
Subject: [PATCH 06/11] python3Packages.itkwasm-image-io-emscripten: init at 1.6.1
Date: Mon, 04 May 2026 10:38:10 +0000
Message-ID: <516443.patch.100796d5a96a@nixpkgs.nixlore.dev>
In-Reply-To: <516443@nixpkgs.nixlore.dev>
References: <516443@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/516443/commits/100796d5a96a1e88ce08c1f2684ceaf58e9a22b6
X-GitHub-Login: fabaff
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Input and output for scientific and medical image file formats

https://pypi.org/project/itkwasm-image-io-emscripten
---
 .../itkwasm-image-io-emscripten/default.nix   | 39 +++++++++++++++++++
 pkgs/top-level/python-packages.nix            |  6 +++
 2 files changed, 45 insertions(+)
 create mode 100644 pkgs/development/python-modules/itkwasm-image-io-emscripten/default.nix

diff --git a/pkgs/development/python-modules/itkwasm-image-io-emscripten/default.nix b/pkgs/development/python-modules/itkwasm-image-io-emscripten/default.nix
new file mode 100644
index 000000000000..953a3cefa2d4
--- /dev/null
+++ b/pkgs/development/python-modules/itkwasm-image-io-emscripten/default.nix
@@ -0,0 +1,39 @@
+{
+  lib,
+  buildPythonPackage,
+  fetchPypi,
+  hatch-vcs,
+  hatchling,
+  itkwasm,
+  writableTmpDirAsHomeHook,
+}:
+
+buildPythonPackage (finalAttrs: {
+  pname = "itkwasm-image-io-emscripten";
+  version = "1.6.1";
+  pyproject = true;
+
+  src = fetchPypi {
+    pname = "itkwasm_image_io_emscripten";
+    inherit (finalAttrs) version;
+    hash = "sha256-lFYLpPM4LVSPANpKGg7WSYrrfvpmE2T1w4igidUUL3I=";
+  };
+
+  build-system = [
+    hatch-vcs
+    hatchling
+  ];
+
+  nativeBuildInputs = [ writableTmpDirAsHomeHook ];
+
+  dependencies = [ itkwasm ];
+
+  pythonImportsCheck = [ "itkwasm_image_io_emscripten" ];
+
+  meta = {
+    description = "Input and output for scientific and medical image file formats";
+    homepage = "https://pypi.org/project/itkwasm-image-io-emscripten";
+    license = lib.licenses.asl20;
+    maintainers = with lib.maintainers; [ fab ];
+  };
+})
diff --git a/pkgs/top-level/python-packages.nix b/pkgs/top-level/python-packages.nix
index f9e005f4bcad..24de9276aae4 100644
--- a/pkgs/top-level/python-packages.nix
+++ b/pkgs/top-level/python-packages.nix
@@ -7811,6 +7811,12 @@ self: super: with self; {
 
   itkwasm-downsample-wasi = callPackage ../development/python-modules/itkwasm-downsample-wasi { };
 
+  itkwasm-image-io = callPackage ../development/python-modules/itkwasm-image-io { };
+
+  itkwasm-image-io-emscripten =
+    callPackage ../development/python-modules/itkwasm-image-io-emscripten
+      { };
+
   itsdangerous = callPackage ../development/python-modules/itsdangerous { };
 
   itunespy = callPackage ../development/python-modules/itunespy { };
