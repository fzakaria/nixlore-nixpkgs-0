From: "Tristan Ross" <tristan.ross@determinate.systems>
To: nixpkgs@nixlore.dev
Subject: [PATCH 08/10] python3Packages.pythondata-software-picolibc: init 2025.12
Date: Sat, 17 Jan 2026 03:05:27 +0000
Message-ID: <480895.patch.a41cb8d58b10@nixpkgs.nixlore.dev>
In-Reply-To: <480895@nixpkgs.nixlore.dev>
References: <480895@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/480895/commits/a41cb8d58b1042f68f0ed6782b0082f4d0110345
X-GitHub-Login: RossComputerGuy
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 .../pythondata-software-picolibc/default.nix  | 29 +++++++++++++++++++
 pkgs/top-level/python-packages.nix            |  4 +++
 2 files changed, 33 insertions(+)
 create mode 100644 pkgs/development/python-modules/pythondata-software-picolibc/default.nix

diff --git a/pkgs/development/python-modules/pythondata-software-picolibc/default.nix b/pkgs/development/python-modules/pythondata-software-picolibc/default.nix
new file mode 100644
index 000000000000..8af76ff5a4b4
--- /dev/null
+++ b/pkgs/development/python-modules/pythondata-software-picolibc/default.nix
@@ -0,0 +1,29 @@
+{
+  lib,
+  buildPythonPackage,
+  fetchFromGitHub,
+  setuptools,
+}:
+buildPythonPackage rec {
+  pname = "pythondata-software-picolibc";
+  version = "2025.12";
+  pyproject = true;
+
+  src = fetchFromGitHub {
+    owner = "litex-hub";
+    repo = "pythondata-software-picolibc";
+    tag = version;
+    hash = "sha256-0OpEdBGu/tkFFPUi1RLsTqF2tKwLSfYIi+vPqgfLMd8=";
+    fetchSubmodules = true;
+  };
+
+  build-system = [
+    setuptools
+  ];
+
+  meta = {
+    description = "Python module containing data files for picolibc software (for use with LiteX)";
+    homepage = "https://github.com/litex-hub/pythondata-software-picolibc";
+    maintainers = with lib.maintainers; [ RossComputerGuy ];
+  };
+}
diff --git a/pkgs/top-level/python-packages.nix b/pkgs/top-level/python-packages.nix
index 0d3a5fa7dd59..76d456130489 100644
--- a/pkgs/top-level/python-packages.nix
+++ b/pkgs/top-level/python-packages.nix
@@ -15699,6 +15699,10 @@ self: super: with self; {
     callPackage ../development/python-modules/pythondata-cpu-vexriscv_smp
       { };
 
+  pythondata-software-picolibc =
+    callPackage ../development/python-modules/pythondata-software-picolibc
+      { };
+
   pythondialog = callPackage ../development/python-modules/pythondialog { };
 
   pythonefl = callPackage ../development/python-modules/python-efl { };
