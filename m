From: "Yueh-Shun Li" <shamrocklee@posteo.net>
To: nixpkgs@nixlore.dev
Subject: [PATCH 5/6] python3Packages.plover-stiching: init at 0.1.0
Date: Thu, 07 May 2026 08:29:46 +0000
Message-ID: <517588.patch.2fcae69cac2c@nixpkgs.nixlore.dev>
In-Reply-To: <517588@nixpkgs.nixlore.dev>
References: <517588@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/517588/commits/2fcae69cac2cc6a4b0712f42d280c211985c9ac3
X-GitHub-Login: ShamrockLee
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 .../plover-stitching/default.nix              | 53 +++++++++++++++++++
 ...est-blackbox_modernise_and_fix_build.patch | 31 +++++++++++
 pkgs/top-level/python-packages.nix            |  2 +
 3 files changed, 86 insertions(+)
 create mode 100644 pkgs/development/python-modules/plover-stitching/default.nix
 create mode 100644 pkgs/development/python-modules/plover-stitching/plover_stitching_pr-1_test-blackbox_modernise_and_fix_build.patch

diff --git a/pkgs/development/python-modules/plover-stitching/default.nix b/pkgs/development/python-modules/plover-stitching/default.nix
new file mode 100644
index 000000000000..177dc5e88c4f
--- /dev/null
+++ b/pkgs/development/python-modules/plover-stitching/default.nix
@@ -0,0 +1,53 @@
+{
+  lib,
+  buildPythonPackage,
+  fetchFromGitHub,
+  setuptools,
+  pytestCheckHook,
+  plover,
+}:
+
+buildPythonPackage (finalAttrs: {
+  pname = "plover-stitching";
+  version = "0.1.0";
+  pyproject = true;
+
+  src = fetchFromGitHub {
+    owner = "panathea";
+    repo = "plover_stitching";
+    tag = "v${finalAttrs.version}";
+    hash = "sha256-Md3LIQ73CAJlA91hfVdZZp9RJElINHYfiFFBBOYrIgs=";
+  };
+
+  patches = [
+    # Make plover-stitching's blackbox test use the current blackbox_test from Plover.
+    # https://github.com/panathea/plover_stitching/pull/1
+    ./plover_stitching_pr-1_test-blackbox_modernise_and_fix_build.patch
+  ];
+
+  build-system = [
+    setuptools
+  ];
+
+  dependencies = [
+    plover
+  ];
+
+  pythonImportsCheck = [
+    "plover_stitching"
+  ];
+
+  nativeCheckInputs = [
+    pytestCheckHook
+  ];
+
+  meta = {
+    description = "S-t-i-t-c-h-i-n-g support for Plover";
+    homepage = "https://github.com/panathea/plover_stitching";
+    license = lib.licenses.gpl3Only;
+    maintainers = with lib.maintainers; [
+      pandapip1
+      ShamrockLee
+    ];
+  };
+})
diff --git a/pkgs/development/python-modules/plover-stitching/plover_stitching_pr-1_test-blackbox_modernise_and_fix_build.patch b/pkgs/development/python-modules/plover-stitching/plover_stitching_pr-1_test-blackbox_modernise_and_fix_build.patch
new file mode 100644
index 000000000000..4b8f843521c9
--- /dev/null
+++ b/pkgs/development/python-modules/plover-stitching/plover_stitching_pr-1_test-blackbox_modernise_and_fix_build.patch
@@ -0,0 +1,31 @@
+From 2751875916f23d42c81602d082fa2fd06a396fb1 Mon Sep 17 00:00:00 2001
+From: Yueh-Shun Li <shamrocklee@posteo.net>
+Date: Tue, 5 May 2026 16:34:28 +0800
+Subject: [PATCH] test_blackbox: modernize to fix build
+
+Use `@blackbox_test` (decorator) from `plover_build_utils.testing`
+instead of the historical `BlackboxTester`.
+---
+ test/test_blackbox.py | 6 +++---
+ 1 file changed, 3 insertions(+), 3 deletions(-)
+
+diff --git a/test/test_blackbox.py b/test/test_blackbox.py
+index 71eb6d0676e39e4e916b04ae9cc290dff3de9e02..e746705fe21174ac05ee3c6087f9a19171f68189 100644
+--- a/test/test_blackbox.py
++++ b/test/test_blackbox.py
+@@ -1,12 +1,12 @@
+-from plover_build_utils.testing import BlackboxTester
++from plover_build_utils.testing import blackbox_test
+ from plover.registry import registry
+ from plover import system
+ 
+-class TestsBlackbox(BlackboxTester):
++@blackbox_test
++class TestsBlackbox:
+ 
+     @classmethod
+     def setup_class(cls):
+-        super().setup_class()
+         registry.update()
+         system.setup('English Stenotype')
+ 
diff --git a/pkgs/top-level/python-packages.nix b/pkgs/top-level/python-packages.nix
index 32dfd8d1d5c0..a9bee2be040e 100644
--- a/pkgs/top-level/python-packages.nix
+++ b/pkgs/top-level/python-packages.nix
@@ -12676,6 +12676,8 @@ self: super: with self; {
 
   plover-python-dictionary = callPackage ../development/python-modules/plover-python-dictionary { };
 
+  plover-stitching = callPackage ../development/python-modules/plover-stitching { };
+
   plover-stroke = callPackage ../development/python-modules/plover-stroke { };
 
   plover_4 = callPackage ../development/python-modules/plover/4.nix {
