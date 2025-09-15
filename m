From: =?utf-8?q?Robert_Sch=C3=BCtz?= <nix@dotlambda.de>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] python3Packages.spyder-kernels: run tests
Date: Mon, 15 Sep 2025 04:26:25 +0000
Message-ID: <443058.patch.0c18f6b0c3d3@nixpkgs.nixlore.dev>
In-Reply-To: <443058@nixpkgs.nixlore.dev>
References: <443058@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/443058/commits/0c18f6b0c3d3ea200cce0ed13879843841f8508f
X-GitHub-Login: dotlambda
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 .../python-modules/spyder-kernels/default.nix | 48 ++++++++++++++++++-
 1 file changed, 46 insertions(+), 2 deletions(-)

diff --git a/pkgs/development/python-modules/spyder-kernels/default.nix b/pkgs/development/python-modules/spyder-kernels/default.nix
index 993a6ce62554..c51129b7b0a9 100644
--- a/pkgs/development/python-modules/spyder-kernels/default.nix
+++ b/pkgs/development/python-modules/spyder-kernels/default.nix
@@ -14,6 +14,22 @@
   pyxdg,
   pyzmq,
   wurlitzer,
+
+  # tests
+  anyio,
+  django,
+  flaky,
+  h5py,
+  numpy,
+  pandas,
+  pillow,
+  polars,
+  pyarrow,
+  pydicom,
+  pytestCheckHook,
+  scipy,
+  writableTmpDirAsHomeHook,
+  xarray,
 }:
 
 buildPythonPackage rec {
@@ -44,8 +60,36 @@ buildPythonPackage rec {
     wurlitzer
   ];
 
-  # No tests
-  doCheck = false;
+  nativeCheckInputs = [
+    anyio
+    django
+    flaky
+    h5py
+    numpy
+    pandas
+    pillow
+    polars
+    pyarrow
+    pydicom
+    pytestCheckHook
+    scipy
+    writableTmpDirAsHomeHook
+    xarray
+  ];
+
+  disabledTests = [
+    "test_umr_reload_modules"
+    # OSError: Kernel failed to start
+    "test_debug_namespace"
+    "test_enter_debug_after_interruption"
+    "test_global_message"
+    "test_interrupt_long_sleep"
+    "test_interrupt_short_loop"
+    "test_matplotlib_inline"
+    "test_multiprocessing"
+    "test_np_threshold"
+    "test_runfile"
+  ];
 
   pythonImportsCheck = [ "spyder_kernels" ];
 
