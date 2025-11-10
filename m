From: "Jared Baur" <jaredbaur@fastmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 2/8] peakrdl: init at 1.5.0
Date: Mon, 10 Nov 2025 20:01:07 +0000
Message-ID: <460459.patch.3820520ea9b6@nixpkgs.nixlore.dev>
In-Reply-To: <460459@nixpkgs.nixlore.dev>
References: <460459@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/460459/commits/3820520ea9b69fffe90c5676886d763e33df6c5d
X-GitHub-Login: jmbaur
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 .../python-modules/peakrdl/default.nix        | 45 +++++++++++++++++++
 pkgs/top-level/python-packages.nix            |  2 +
 2 files changed, 47 insertions(+)
 create mode 100644 pkgs/development/python-modules/peakrdl/default.nix

diff --git a/pkgs/development/python-modules/peakrdl/default.nix b/pkgs/development/python-modules/peakrdl/default.nix
new file mode 100644
index 000000000000..afa16f433a2b
--- /dev/null
+++ b/pkgs/development/python-modules/peakrdl/default.nix
@@ -0,0 +1,45 @@
+{
+  buildPythonPackage,
+  fetchFromGitHub,
+  gitUpdater,
+  lib,
+  setuptools,
+  setuptools-scm,
+  systemrdl-compiler,
+  typing-extensions,
+}:
+
+buildPythonPackage rec {
+  pname = "peakrdl";
+  version = "1.5.0";
+
+  pyproject = true;
+
+  src = fetchFromGitHub {
+    owner = "SystemRDL";
+    repo = "PeakRDL";
+    tag = "v${version}";
+    hash = "sha256-SqLhOzx0gUVG8k4ikNbx8p1vO/ZqTQ/KAtidRWM2SZI=";
+  };
+  sourceRoot = "${src.name}/peakrdl-cli";
+
+  build-system = [
+    setuptools
+    setuptools-scm
+  ];
+
+  dependencies = [
+    systemrdl-compiler
+    typing-extensions
+  ];
+
+  passthru.updateScript = gitUpdater { rev-prefix = "v"; };
+
+  meta = {
+    description = "Control and status register code generator toolchain";
+    homepage = "https://peakrdl.readthedocs.io/";
+    license = lib.licenses.lgpl3;
+    maintainers = [ lib.maintainers.jmbaur ];
+    mainProgram = "peakrdl";
+  };
+}
diff --git a/pkgs/top-level/python-packages.nix b/pkgs/top-level/python-packages.nix
index 2432cdf4084a..59ff4ad063f7 100644
--- a/pkgs/top-level/python-packages.nix
+++ b/pkgs/top-level/python-packages.nix
@@ -11870,6 +11870,8 @@ self: super: with self; {
 
   peacasso = callPackage ../development/python-modules/peacasso { };
 
+  peakrdl = callPackage ../development/python-modules/peakrdl { };
+
   peakutils = callPackage ../development/python-modules/peakutils { };
 
   peaqevcore = callPackage ../development/python-modules/peaqevcore { };
