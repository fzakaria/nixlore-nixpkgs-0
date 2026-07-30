From: "BrockoliniMorgan" <brockjamesmorgan@gmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/7] python3Packages.trame-common: init at version 1.1.3
Date: Thu, 30 Jul 2026 11:52:57 +0000
Message-ID: <547377.patch.13ab59f9908a@nixpkgs.nixlore.dev>
In-Reply-To: <547377@nixpkgs.nixlore.dev>
References: <547377@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/547377/commits/13ab59f9908adc06090408387b729b5056afa128
X-GitHub-Login: BrockoliniMorgan
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 .../python-modules/trame-common/default.nix   | 40 +++++++++++++++++++
 pkgs/top-level/python-packages.nix            |  2 +
 2 files changed, 42 insertions(+)
 create mode 100644 pkgs/development/python-modules/trame-common/default.nix

diff --git a/pkgs/development/python-modules/trame-common/default.nix b/pkgs/development/python-modules/trame-common/default.nix
new file mode 100644
index 000000000000..3d2109ef0629
--- /dev/null
+++ b/pkgs/development/python-modules/trame-common/default.nix
@@ -0,0 +1,40 @@
+{
+  buildPythonPackage,
+  fetchFromGitHub,
+  lib,
+  hatchling,
+}:
+
+buildPythonPackage (finalAttrs: {
+  name = "trame-common";
+  version = "1.1.3";
+
+  __structuredAttrs = true;
+
+  src = fetchFromGitHub {
+    owner = "Kitware";
+    repo = "trame-common";
+    tag = "v${finalAttrs.version}";
+    hash = "sha256-ymDF29WNChxU4fdIGQlIpIL4mM8GgCMRICEZX5jTTyM=";
+  };
+
+  pyproject = true;
+  build-system = [
+    hatchling
+  ];
+
+  pythonImportsCheck = [
+    "trame_common.assets"
+    "trame_common.decorators"
+    "trame_common.exec"
+    "trame_common.obj"
+    "trame_common.utils"
+  ];
+
+  meta = {
+    description = "Set of common classes and functions with no dependencies for various trame packages";
+    homepage = "https://github.com/kitware/trame-common";
+    maintainers = with lib.maintainers; [ BrockoliniMorgan ];
+    license = lib.licenses.asl20;
+  };
+})
diff --git a/pkgs/top-level/python-packages.nix b/pkgs/top-level/python-packages.nix
index ef8c6c3b8287..f0484f2d5fff 100644
--- a/pkgs/top-level/python-packages.nix
+++ b/pkgs/top-level/python-packages.nix
@@ -20583,6 +20583,8 @@ self: super: with self; {
 
   trakit = callPackage ../development/python-modules/trakit { };
 
+  trame-common = callPackage ../development/python-modules/trame-common { };
+
   trampoline = callPackage ../development/python-modules/trampoline { };
 
   transaction = callPackage ../development/python-modules/transaction { };
