From: =?utf-8?b?QWzDoW4gRi4gTXXDsW96?= <afer.mg@gmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/3] python3Packages.fill-voids: init at v2.1.0
Date: Fri, 22 Aug 2025 17:17:36 +0000
Message-ID: <435933.patch.4336c62c6031@nixpkgs.nixlore.dev>
In-Reply-To: <435933@nixpkgs.nixlore.dev>
References: <435933@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/435933/commits/4336c62c6031e9b861b145d20fa4b1472503fbcf
X-GitHub-Login: afermg
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 .../python-modules/fill-voids/default.nix     | 51 +++++++++++++++++++
 pkgs/top-level/python-packages.nix            |  2 +
 2 files changed, 53 insertions(+)
 create mode 100644 pkgs/development/python-modules/fill-voids/default.nix

diff --git a/pkgs/development/python-modules/fill-voids/default.nix b/pkgs/development/python-modules/fill-voids/default.nix
new file mode 100644
index 000000000000..6ae08b2a981f
--- /dev/null
+++ b/pkgs/development/python-modules/fill-voids/default.nix
@@ -0,0 +1,51 @@
+{
+  lib,
+  buildPythonPackage,
+  fetchPypi,
+  cython,
+  numpy,
+  pbr,
+  setuptools,
+  fastremap,
+}:
+
+let
+  version = "2.1.0";
+in
+buildPythonPackage {
+  name = "fill-voids";
+  format = "pyproject";
+
+  src = fetchPypi {
+    inherit version;
+    pname = "fill_voids";
+    hash = "sha256-Y/dvfb3Yy18w6ihBoxYk66RhLZEhHW/3TSMX9E1EmGA=";
+  };
+
+  build-system = [
+    cython
+    numpy
+    pbr
+    setuptools
+  ];
+
+  dependencies = [
+    numpy
+    fastremap
+  ];
+
+  pythonImportsCheck = [
+    "fill_voids"
+  ];
+
+  meta = {
+    description = "Remap, mask, renumber, unique, and in-place transposition of 3D labeled images and point clouds";
+    homepage = "https://github.com/seung-lab/fill_voids";
+    license = with lib.licenses; [
+      gpl3
+      lgpl3
+    ];
+    maintainers = with lib.maintainers; [ afermg ];
+    platforms = lib.platforms.all;
+  };
+}
diff --git a/pkgs/top-level/python-packages.nix b/pkgs/top-level/python-packages.nix
index fbe2f42bad91..f817b60ddc23 100644
--- a/pkgs/top-level/python-packages.nix
+++ b/pkgs/top-level/python-packages.nix
@@ -5133,6 +5133,8 @@ self: super: with self; {
 
   filetype = callPackage ../development/python-modules/filetype { };
 
+  fill-voids = callPackage ../development/python-modules/fill-voids { };
+
   filterpy = callPackage ../development/python-modules/filterpy { };
 
   finalfusion = callPackage ../development/python-modules/finalfusion { };
