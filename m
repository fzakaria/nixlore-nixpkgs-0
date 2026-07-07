From: "Grimmauld" <Grimmauld@grimmauld.de>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] prusa-slicer: fix build with catch2 3.15.0
Date: Tue, 07 Jul 2026 18:29:06 +0000
Message-ID: <539348.patch.fdc519eb89d4@nixpkgs.nixlore.dev>
In-Reply-To: <539348@nixpkgs.nixlore.dev>
References: <539348@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/539348/commits/fdc519eb89d4e4efd71f7ac3d6ce7206889c13ab
X-GitHub-Login: GrimmTheShrimp
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 .../by-name/pr/prusa-slicer/catch2_3_15.patch | 32 +++++++++++++++++++
 pkgs/by-name/pr/prusa-slicer/package.nix      |  3 ++
 2 files changed, 35 insertions(+)
 create mode 100644 pkgs/by-name/pr/prusa-slicer/catch2_3_15.patch

diff --git a/pkgs/by-name/pr/prusa-slicer/catch2_3_15.patch b/pkgs/by-name/pr/prusa-slicer/catch2_3_15.patch
new file mode 100644
index 000000000000..a0119cbd6809
--- /dev/null
+++ b/pkgs/by-name/pr/prusa-slicer/catch2_3_15.patch
@@ -0,0 +1,32 @@
+From 8abf7e1b707adf145d7434dbf53ad14c9c7cccd3 Mon Sep 17 00:00:00 2001
+From: Andreas Schneider <asn@cryptomilk.org>
+Date: Fri, 12 Jun 2026 18:20:39 +0200
+Subject: [PATCH] Fix build with Catch2 v3: include
+ catch_interfaces_capture.hpp
+MIME-Version: 1.0
+Content-Type: text/plain; charset=UTF-8
+Content-Transfer-Encoding: 8bit
+
+Catch::getResultCapture() requires an explicit include of
+<catch2/interfaces/catch_interfaces_capture.hpp> in Catch2 v3,
+which was not previously included.
+
+tests/sla_print/sla_test_utils.cpp:87:32: error: ‘getResultCapture’ is not a member of ‘Catch’
+    m.WriteOBJFile((Catch::getResultCapture().getCurrentTestName() + "_" +
+                           ^~~~~~~~~~~~~~~~
+---
+ tests/sla_print/sla_test_utils.cpp | 1 +
+ 1 file changed, 1 insertion(+)
+
+diff --git a/tests/sla_print/sla_test_utils.cpp b/tests/sla_print/sla_test_utils.cpp
+index 01eb222969c..c9355ca8e91 100644
+--- a/tests/sla_print/sla_test_utils.cpp
++++ b/tests/sla_print/sla_test_utils.cpp
+@@ -5,6 +5,7 @@
+ #include "libslic3r/SLA/BranchingTreeSLA.hpp"
+ 
+ #include <iomanip>
++#include <catch2/interfaces/catch_interfaces_capture.hpp>
+ 
+ void test_support_model_collision(
+     const std::string            &obj_filename,
diff --git a/pkgs/by-name/pr/prusa-slicer/package.nix b/pkgs/by-name/pr/prusa-slicer/package.nix
index 5292f59478b9..1936fdf88a8a 100644
--- a/pkgs/by-name/pr/prusa-slicer/package.nix
+++ b/pkgs/by-name/pr/prusa-slicer/package.nix
@@ -80,6 +80,9 @@ clangStdenv.mkDerivation (finalAttrs: {
     ./allow_wayland.patch
     # Pick https://github.com/prusa3d/PrusaSlicer/pull/14207 to remove unused and insecure ilmbase dependency
     ./no-ilmbase.patch
+    # catch2 3.15 support
+    # https://github.com/prusa3d/PrusaSlicer/pull/15462
+    ./catch2_3_15.patch
   ];
 
   # (not applicable to super-slicer fork)
