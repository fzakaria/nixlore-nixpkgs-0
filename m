From: "Gaetan Lepage" <gaetan@glepage.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 2/2] python3Packages.tensorflow-datasets: fix pillow 13 compat
Date: Sun, 08 Nov 2026 18:14:45 +0000
Message-ID: <585031.patch.d546f1339ba5@nixpkgs.nixlore.dev>
In-Reply-To: <585031@nixpkgs.nixlore.dev>
References: <585031@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/585031/commits/d546f1339ba5a9018f26a851cca9c5f5ff03a4d3
X-GitHub-Login: GaetanLepage
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 .../tensorflow-datasets/default.nix           |  6 ++++++
 .../pillow-13-compat.patch                    | 19 +++++++++++++++++++
 2 files changed, 25 insertions(+)
 create mode 100644 pkgs/development/python-modules/tensorflow-datasets/pillow-13-compat.patch

diff --git a/pkgs/development/python-modules/tensorflow-datasets/default.nix b/pkgs/development/python-modules/tensorflow-datasets/default.nix
index 82344bda3cc5..26080a762b8f 100644
--- a/pkgs/development/python-modules/tensorflow-datasets/default.nix
+++ b/pkgs/development/python-modules/tensorflow-datasets/default.nix
@@ -74,6 +74,12 @@ buildPythonPackage (finalAttrs: {
     hash = "sha256-nq0c5hBTVwkxCRvWxtnfI+AHD+URY+nNfZAurEGaLXk=";
   };
 
+  patches = [
+    # Pillow 13 rejects `Image.fromarray(arr, mode=...)` when `mode` doesn't match the dtype
+    # ValueError: Invalid mode for data type
+    ./pillow-13-compat.patch
+  ];
+
   postPatch =
     # The git checkout ships the development `version.py`, which appends a `+nightly` suffix.
     # Upstream replaces it with `version_stable.py` for stable releases.
diff --git a/pkgs/development/python-modules/tensorflow-datasets/pillow-13-compat.patch b/pkgs/development/python-modules/tensorflow-datasets/pillow-13-compat.patch
new file mode 100644
index 000000000000..1e954b25daca
--- /dev/null
+++ b/pkgs/development/python-modules/tensorflow-datasets/pillow-13-compat.patch
@@ -0,0 +1,19 @@
+--- a/tensorflow_datasets/core/utils/image_utils.py
++++ b/tensorflow_datasets/core/utils/image_utils.py
+@@ -181,11 +181,13 @@
+   postprocess = _postprocess_noop
+   if c == 1:
+     ex = ex.squeeze(axis=-1)
++    # Pillow>=13 rejects a `mode` which does not match the array dtype, so let
++    # it infer the mode and convert afterwards.
++    mode = None
+     if ex.dtype == np.uint16:
+-      mode = 'I;16'
+       postprocess = _postprocess_convert_rgb
+-    else:
+-      mode = 'L'
++    elif ex.dtype != np.uint8:
++      postprocess = lambda img: img.convert('L')
+   elif ex.dtype == np.uint16:
+     # PIL.Image.fromarray doesn't support uint16 for >1 channels.
+     # https://github.com/python-pillow/Pillow/blob/11.0.0/src/PIL/Image.py#L3225
