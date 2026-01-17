From: "Tristan Ross" <tristan.ross@determinate.systems>
To: nixpkgs@nixlore.dev
Subject: [PATCH 07/10] python3Packages.pythondata-cpu-vexriscv_smp: init 2025.12
Date: Sat, 17 Jan 2026 03:05:26 +0000
Message-ID: <480895.patch.a40f61c9bbb4@nixpkgs.nixlore.dev>
In-Reply-To: <480895@nixpkgs.nixlore.dev>
References: <480895@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/480895/commits/a40f61c9bbb437a6acbda8fcf04220232c33546d
X-GitHub-Login: RossComputerGuy
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 .../pythondata-cpu-vexriscv_smp/default.nix   | 33 +++++++++++++++++++
 .../pythondata-cpu-vexriscv_smp/fix-git.patch | 11 +++++++
 pkgs/top-level/python-packages.nix            |  4 +++
 3 files changed, 48 insertions(+)
 create mode 100644 pkgs/development/python-modules/pythondata-cpu-vexriscv_smp/default.nix
 create mode 100644 pkgs/development/python-modules/pythondata-cpu-vexriscv_smp/fix-git.patch

diff --git a/pkgs/development/python-modules/pythondata-cpu-vexriscv_smp/default.nix b/pkgs/development/python-modules/pythondata-cpu-vexriscv_smp/default.nix
new file mode 100644
index 000000000000..2fbe55cfb417
--- /dev/null
+++ b/pkgs/development/python-modules/pythondata-cpu-vexriscv_smp/default.nix
@@ -0,0 +1,33 @@
+{
+  lib,
+  buildPythonPackage,
+  fetchFromGitHub,
+  setuptools,
+}:
+buildPythonPackage rec {
+  pname = "pythondata-cpu-vexriscv_smp";
+  version = "2025.12";
+  pyproject = true;
+
+  src = fetchFromGitHub {
+    owner = "litex-hub";
+    repo = "pythondata-cpu-vexriscv_smp";
+    tag = version;
+    hash = "sha256-ZigxOPTelx96hCw3t5TASgvxgMjJvOqLAiPHXhe0sXc=";
+    fetchSubmodules = true;
+  };
+
+  patches = [
+    ./fix-git.patch
+  ];
+
+  build-system = [
+    setuptools
+  ];
+
+  meta = {
+    description = "Small footprint and configurable DRAM core";
+    homepage = "https://github.com/litex-hub/pythondata-cpu-vexriscv_smp";
+    maintainers = with lib.maintainers; [ RossComputerGuy ];
+  };
+}
diff --git a/pkgs/development/python-modules/pythondata-cpu-vexriscv_smp/fix-git.patch b/pkgs/development/python-modules/pythondata-cpu-vexriscv_smp/fix-git.patch
new file mode 100644
index 000000000000..7dfd04280a73
--- /dev/null
+++ b/pkgs/development/python-modules/pythondata-cpu-vexriscv_smp/fix-git.patch
@@ -0,0 +1,11 @@
+--- a/pythondata_cpu_vexriscv_smp/verilog/ext/SpinalHDL/build.sbt	2026-01-16 23:06:34.298905619 -0800
++++ b/pythondata_cpu_vexriscv_smp/verilog/ext/SpinalHDL/build.sbt	2026-01-16 22:23:58.100573707 -0800
+@@ -86,7 +86,7 @@
+ def gitHash(dir: File) = (try {
+   s"git -C ${dir.toString} rev-parse HEAD".!!
+ } catch{
+-  case e : java.io.IOException => "???"
++  case e : Throwable => "???"
+ }).linesIterator.next()
+ 
+ 
diff --git a/pkgs/top-level/python-packages.nix b/pkgs/top-level/python-packages.nix
index c599298fd3f1..0d3a5fa7dd59 100644
--- a/pkgs/top-level/python-packages.nix
+++ b/pkgs/top-level/python-packages.nix
@@ -15695,6 +15695,10 @@ self: super: with self; {
 
   python3-sipsimple = callPackage ../development/python-modules/python3-sipsimple { };
 
+  pythondata-cpu-vexriscv_smp =
+    callPackage ../development/python-modules/pythondata-cpu-vexriscv_smp
+      { };
+
   pythondialog = callPackage ../development/python-modules/pythondialog { };
 
   pythonefl = callPackage ../development/python-modules/python-efl { };
