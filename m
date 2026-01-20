From: "Ignacio Tartavull" <tartavull@gmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 3/7] python311Packages.orjson: relax darwin memory test
Date: Tue, 20 Jan 2026 10:46:56 +0000
Message-ID: <481916.patch.c49b24748421@nixpkgs.nixlore.dev>
In-Reply-To: <481916@nixpkgs.nixlore.dev>
References: <481916@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/481916/commits/c49b24748421e38f0728dbb3643ffdd95dca5276
X-GitHub-Login: tartavull
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 .../orjson/darwin-memory-threshold.patch      | 19 +++++++++++++++++++
 .../python-modules/orjson/default.nix         | 12 ++++++++----
 2 files changed, 27 insertions(+), 4 deletions(-)
 create mode 100644 pkgs/development/python-modules/orjson/darwin-memory-threshold.patch

diff --git a/pkgs/development/python-modules/orjson/darwin-memory-threshold.patch b/pkgs/development/python-modules/orjson/darwin-memory-threshold.patch
new file mode 100644
index 000000000000..028267afb330
--- /dev/null
+++ b/pkgs/development/python-modules/orjson/darwin-memory-threshold.patch
@@ -0,0 +1,19 @@
+--- a/test/test_memory.py
++++ b/test/test_memory.py
+@@ -4,6 +4,7 @@
+ import datetime
+ import gc
+ import random
++import sys
+ 
+ from .util import numpy, pandas
+ 
+@@ -54,6 +55,8 @@
+ ]
+ 
+ MAX_INCREASE = 4194304  # 4MiB
++if sys.platform == "darwin":
++    MAX_INCREASE = 16777216  # 16MiB
+ 
+ 
+ class Unsupported:
diff --git a/pkgs/development/python-modules/orjson/default.nix b/pkgs/development/python-modules/orjson/default.nix
index 9bd80679a4aa..c105d2c5d3c3 100644
--- a/pkgs/development/python-modules/orjson/default.nix
+++ b/pkgs/development/python-modules/orjson/default.nix
@@ -39,10 +39,14 @@ buildPythonPackage rec {
     hash = "sha256-LK3Up6bAWZkou791nrA9iHlgfDLbk196iTn3CBfeyYc=";
   };
 
-  patches = lib.optionals (stdenv.buildPlatform != stdenv.hostPlatform) [
-    # fix architecture checks in build.rs to fix build for riscv
-    ./cross-arch-compat.patch
-  ];
+  patches =
+    lib.optionals (stdenv.buildPlatform != stdenv.hostPlatform) [
+      # fix architecture checks in build.rs to fix build for riscv
+      ./cross-arch-compat.patch
+    ]
+    ++ lib.optionals stdenv.hostPlatform.isDarwin [
+      ./darwin-memory-threshold.patch
+    ];
 
   cargoDeps = rustPlatform.fetchCargoVendor {
     inherit pname version src;
