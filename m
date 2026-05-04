From: "Fabian Affolter" <mail@fabian-affolter.ch>
To: nixpkgs@nixlore.dev
Subject: [PATCH 05/11] python3Packages.itkwasm-downsample: init at 1.8.1
Date: Mon, 04 May 2026 10:38:09 +0000
Message-ID: <516443.patch.7508f0c1e602@nixpkgs.nixlore.dev>
In-Reply-To: <516443@nixpkgs.nixlore.dev>
References: <516443@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/516443/commits/7508f0c1e6020bf0287c33a6a66a5d6cf0ec415c
X-GitHub-Login: fabaff
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Pipelines for downsampling images

https://pypi.org/project/itkwasm-downsample
---
 .../itkwasm-downsample/default.nix            | 48 +++++++++++++++++++
 1 file changed, 48 insertions(+)
 create mode 100644 pkgs/development/python-modules/itkwasm-downsample/default.nix

diff --git a/pkgs/development/python-modules/itkwasm-downsample/default.nix b/pkgs/development/python-modules/itkwasm-downsample/default.nix
new file mode 100644
index 000000000000..6e0176183017
--- /dev/null
+++ b/pkgs/development/python-modules/itkwasm-downsample/default.nix
@@ -0,0 +1,48 @@
+{
+  lib,
+  buildPythonPackage,
+  fetchPypi,
+  hatch-vcs,
+  hatchling,
+  itkwasm,
+  itkwasm-downsample-emscripten,
+  itkwasm-downsample-wasi,
+  writableTmpDirAsHomeHook,
+}:
+
+buildPythonPackage (finalAttrs: {
+  pname = "itkwasm-downsample";
+  version = "1.8.1";
+  pyproject = true;
+
+  src = fetchPypi {
+    pname = "itkwasm_downsample";
+    inherit (finalAttrs) version;
+    hash = "sha256-tKkct5+39p5jM/vBj3RTSM1YZZoLnajh85Eon4/wavs=";
+  };
+
+  build-system = [
+    hatch-vcs
+    hatchling
+  ];
+
+  nativeBuildInputs = [ writableTmpDirAsHomeHook ];
+
+  dependencies = [
+    itkwasm
+    itkwasm-downsample-emscripten
+    itkwasm-downsample-wasi
+  ];
+
+  # No tests available
+  doCheck = false;
+
+  pythonImportsCheck = [ "itkwasm_downsample" ];
+
+  meta = {
+    description = "Pipelines for downsampling images";
+    homepage = "https://pypi.org/project/itkwasm-downsample";
+    license = lib.licenses.asl20;
+    maintainers = with lib.maintainers; [ fab ];
+  };
+})
