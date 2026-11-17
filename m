From: "titor" <jt@titor.xyz>
To: nixpkgs@nixlore.dev
Subject: [PATCH 2/2] lancet: init at 26.11.17.0
Date: Tue, 17 Nov 2026 07:42:26 +0000
Message-ID: <589374.patch.475532f93a67@nixpkgs.nixlore.dev>
In-Reply-To: <589374@nixpkgs.nixlore.dev>
References: <589374@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/589374/commits/475532f93a672f30a38a2f8590f0ad103f249907
X-GitHub-Login: jt1tor
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/by-name/aj/ajt-lancet/package.nix | 106 +++++++++++++++++++++++++
 1 file changed, 106 insertions(+)
 create mode 100644 pkgs/by-name/aj/ajt-lancet/package.nix

diff --git a/pkgs/by-name/aj/ajt-lancet/package.nix b/pkgs/by-name/aj/ajt-lancet/package.nix
new file mode 100644
index 000000000000..9ee1a3157e9d
--- /dev/null
+++ b/pkgs/by-name/aj/ajt-lancet/package.nix
@@ -0,0 +1,106 @@
+{
+  lib,
+  fetchPypi,
+  python3Packages,
+}:
+let
+  # build zala, a screenshot tool (lancit dependency)
+  # this takes a screenshot to send to lancet for ocr
+  # processing. this is not a screenshot utility tool
+  zala = python3Packages.buildPythonPackage rec {
+    pname = "zala";
+    version = "26.4.26.0";
+    pyproject = true;
+
+    src = fetchPypi {
+      inherit pname version;
+      hash = "sha256-ZLwHyI6nmiI9lxVWVZ3crLeZfmdhoWZaZ3ZgUNXJG/s=";
+    };
+
+    build-system = with python3Packages; [
+      hatchling
+      hatch-vcs
+    ];
+
+    dependencies = with python3Packages; [
+      beartype
+      pyqt6
+      fire
+      loguru
+    ];
+  };
+
+  # build transformers 5.23.0, for language model-definition framework (lancit dependency)
+  # was pinned to transformers 5.18.0 because later releases created errors.
+  # bumped version to 5.23.0 since those errors were resolved with this ver.
+  # pinned to 5.23.0 to avoid breakage with future updates
+  transformers-5-23 = python3Packages.buildPythonPackage rec {
+    pname = "transformers";
+    version = "5.23.0";
+    pyproject = true;
+
+    src = fetchPypi {
+      inherit pname version;
+      hash = "sha256-GdZHpNXZA6fGRMpc3i2G78Pd59jGh655iIBv8iBe+nE=";
+    };
+
+    build-system = [ python3Packages.setuptools ];
+
+    dependencies = with python3Packages; [
+      huggingface-hub
+      numpy
+      packaging
+      pyyaml
+      regex
+      safetensors
+      tokenizers
+      tqdm
+      typer
+    ];
+  };
+in
+python3Packages.buildPythonApplication rec {
+  pname = "ajt_lancet";
+  version = "26.11.17.0";
+  pyproject = true;
+
+  src = fetchPypi {
+    inherit pname version;
+    hash = "sha256-2Kk68mjYz5BH8zG3cqhCGyBUYE9mUXiF7RBJYkd979Y=";
+  };
+
+  build-system = with python3Packages; [
+    hatchling
+    hatch-vcs
+  ];
+
+  dependencies = with python3Packages; [
+    zala
+    transformers-5-23
+    beartype
+    pyqt6
+    pillow
+    pynput
+    fire
+    jaconv
+    loguru
+    numpy
+    torch
+    opencv-python-headless
+    torchvision
+    pyclipper
+    shapely
+    requests
+    fugashi
+    unidic-lite
+  ];
+
+  meta = {
+    description = "OCR application for reading manga in Japanese, made for AJATTers";
+    longDescription = "Lancet is an OCR application for reading manga in Japanese. It uses PyTorch models to recognize Japanese text in images. Lancet works best with Goldendict-ng or Rikaitan.";
+    homepage = "https://github.com/Ajatt-Tools/lancet";
+    license = lib.licenses.agpl3Plus;
+    maintainers = with lib.maintainers; [ jt1tor ];
+    mainProgram = "lancet";
+  };
+}
