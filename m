From: "rdk31" <git@rdk31.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] python3Packages.skan: init at 0.13.1
Date: Sun, 16 Aug 2026 15:12:40 +0000
Message-ID: <553350.patch.af9e41041b6d@nixpkgs.nixlore.dev>
In-Reply-To: <553350@nixpkgs.nixlore.dev>
References: <553350@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/553350/commits/af9e41041b6d0523ef77822c9339e1d209dd17ce
X-GitHub-Login: rdk31
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 .../python-modules/skan/default.nix           | 79 +++++++++++++++++++
 pkgs/top-level/python-packages.nix            |  2 +
 2 files changed, 81 insertions(+)
 create mode 100644 pkgs/development/python-modules/skan/default.nix

diff --git a/pkgs/development/python-modules/skan/default.nix b/pkgs/development/python-modules/skan/default.nix
new file mode 100644
index 000000000000..7458f1c18381
--- /dev/null
+++ b/pkgs/development/python-modules/skan/default.nix
@@ -0,0 +1,79 @@
+{
+  lib,
+  buildPythonPackage,
+  fetchFromGitHub,
+
+  # build-system
+  setuptools,
+  setuptools-scm,
+
+  # dependencies
+  imageio,
+  matplotlib,
+  networkx,
+  numba,
+  numpy,
+  openpyxl,
+  pandas,
+  scikit-image,
+  scipy,
+  toolz,
+  tqdm,
+
+  # tests
+  hypothesis,
+  pytestCheckHook,
+}:
+
+buildPythonPackage (finalAttrs: {
+  pname = "skan";
+  version = "0.13.1";
+  pyproject = true;
+  __structuredAttrs = true;
+
+  src = fetchFromGitHub {
+    owner = "jni";
+    repo = "skan";
+    tag = "v${finalAttrs.version}";
+    hash = "sha256-RhY46LeELnAH+s2/j8yF3ifNeOFqdwS0l5JYqtlRvBc=";
+  };
+
+  build-system = [
+    setuptools
+    setuptools-scm
+  ];
+
+  nativeCheckInputs = [
+    hypothesis
+    pytestCheckHook
+  ];
+
+  dependencies = [
+    imageio
+    matplotlib
+    networkx
+    numba
+    numpy
+    openpyxl
+    pandas
+    scikit-image
+    scipy
+    toolz
+    tqdm
+  ];
+
+  pythonImportsCheck = [ "skan" ];
+
+  disabledTestPaths = [
+    # Requires the Napari Qt GUI test stack, which needs a display server.
+    "src/skan/test/test_napari_plugin.py"
+  ];
+
+  meta = {
+    changelog = "https://github.com/jni/skan/releases/tag/${finalAttrs.src.tag}";
+    description = "Python module to analyse skeleton (thin object) images";
+    homepage = "https://skeleton-analysis.org";
+    license = lib.licenses.bsd3;
+    maintainers = with lib.maintainers; [ rdk31 ];
+  };
+})
diff --git a/pkgs/top-level/python-packages.nix b/pkgs/top-level/python-packages.nix
index 115f30770f75..14e23aee9d77 100644
--- a/pkgs/top-level/python-packages.nix
+++ b/pkgs/top-level/python-packages.nix
@@ -18685,6 +18685,8 @@ self: super: with self; {
 
   sjcl = callPackage ../development/python-modules/sjcl { };
 
+  skan = callPackage ../development/python-modules/skan { };
+
   skein = callPackage ../development/python-modules/skein { };
 
   skia-pathops = callPackage ../development/python-modules/skia-pathops { };
