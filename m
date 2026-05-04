From: "Fabian Affolter" <mail@fabian-affolter.ch>
To: nixpkgs@nixlore.dev
Subject: [PATCH 08/11] python3Packages.itkwasm-image-io: init at 1.6.1
Date: Mon, 04 May 2026 10:38:12 +0000
Message-ID: <516443.patch.48a3cee63f6c@nixpkgs.nixlore.dev>
In-Reply-To: <516443@nixpkgs.nixlore.dev>
References: <516443@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/516443/commits/48a3cee63f6c25927b6881ba4a18aeca72411cf7
X-GitHub-Login: fabaff
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Input and output for scientific and medical image file formats

https://pypi.org/project/itkwasm-image-io
---
 .../itkwasm-image-io/default.nix              | 48 +++++++++++++++++++
 1 file changed, 48 insertions(+)
 create mode 100644 pkgs/development/python-modules/itkwasm-image-io/default.nix

diff --git a/pkgs/development/python-modules/itkwasm-image-io/default.nix b/pkgs/development/python-modules/itkwasm-image-io/default.nix
new file mode 100644
index 000000000000..ac2df19cb267
--- /dev/null
+++ b/pkgs/development/python-modules/itkwasm-image-io/default.nix
@@ -0,0 +1,48 @@
+{
+  lib,
+  buildPythonPackage,
+  fetchPypi,
+  hatch-vcs,
+  hatchling,
+  itkwasm,
+  itkwasm-image-io-emscripten,
+  itkwasm-image-io-wasi,
+  writableTmpDirAsHomeHook,
+}:
+
+buildPythonPackage (finalAttrs: {
+  pname = "itkwasm-image-io";
+  version = "1.6.1";
+  pyproject = true;
+
+  src = fetchPypi {
+    pname = "itkwasm_image_io";
+    inherit (finalAttrs) version;
+    hash = "sha256-Iwb6Xd+N3P+QsWhhu5q1Dx/joUClNgHBaWrgUalx0V4=";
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
+    itkwasm-image-io-emscripten
+    itkwasm-image-io-wasi
+  ];
+
+  pythonImportsCheck = [ "itkwasm_image_io" ];
+
+  # No tests available
+  doCheck = false;
+
+  meta = {
+    description = "Input and output for scientific and medical image file formats";
+    homepage = "https://pypi.org/project/itkwasm-image-io";
+    license = lib.licenses.asl20;
+    maintainers = with lib.maintainers; [ fab ];
+  };
+})
