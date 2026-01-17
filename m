From: "Tristan Ross" <tristan.ross@determinate.systems>
To: nixpkgs@nixlore.dev
Subject: [PATCH 09/10] python3Packages.pythondata-software-compiler_rt: init 2025.12
Date: Sat, 17 Jan 2026 03:05:28 +0000
Message-ID: <480895.patch.6bc3ef2dcfef@nixpkgs.nixlore.dev>
In-Reply-To: <480895@nixpkgs.nixlore.dev>
References: <480895@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/480895/commits/6bc3ef2dcfef200374b61e819c649e267de301ba
X-GitHub-Login: RossComputerGuy
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 .../default.nix                               | 30 +++++++++++++++++++
 pkgs/top-level/python-packages.nix            |  4 +++
 2 files changed, 34 insertions(+)
 create mode 100644 pkgs/development/python-modules/pythondata-software-compiler_rt/default.nix

diff --git a/pkgs/development/python-modules/pythondata-software-compiler_rt/default.nix b/pkgs/development/python-modules/pythondata-software-compiler_rt/default.nix
new file mode 100644
index 000000000000..763853b2ae1a
--- /dev/null
+++ b/pkgs/development/python-modules/pythondata-software-compiler_rt/default.nix
@@ -0,0 +1,30 @@
+{
+  lib,
+  buildPythonPackage,
+  fetchFromGitHub,
+  setuptools,
+}:
+buildPythonPackage rec {
+  pname = "pythondata-software-compiler_rt";
+  version = "2025.12";
+  pyproject = true;
+
+  src = fetchFromGitHub {
+    owner = "litex-hub";
+    repo = "pythondata-software-compiler_rt";
+    tag = version;
+    hash = "sha256-s/tfxhPwYAnu1z1LxEimeYWjX6IHbF2uD/1HjvQn/xo=";
+    fetchSubmodules = true;
+  };
+
+  build-system = [
+    setuptools
+  ];
+
+  meta = {
+    description = "Python module containing data files for compiler_rt software (for use with LiteX)";
+    homepage = "https://github.com/litex-hub/pythondata-software-compiler_rt";
+    license = with lib.licenses; [ asl20 ];
+    maintainers = with lib.maintainers; [ RossComputerGuy ];
+  };
+}
diff --git a/pkgs/top-level/python-packages.nix b/pkgs/top-level/python-packages.nix
index 76d456130489..f0bf4a028dda 100644
--- a/pkgs/top-level/python-packages.nix
+++ b/pkgs/top-level/python-packages.nix
@@ -15699,6 +15699,10 @@ self: super: with self; {
     callPackage ../development/python-modules/pythondata-cpu-vexriscv_smp
       { };
 
+  pythondata-software-compiler_rt =
+    callPackage ../development/python-modules/pythondata-software-compiler_rt
+      { };
+
   pythondata-software-picolibc =
     callPackage ../development/python-modules/pythondata-software-picolibc
       { };
