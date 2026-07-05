From: "Jared Baur" <jaredbaur@fastmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 5/6] python3Packages.peakrdl-cli: move from python3Packages.peakrdl
Date: Sun, 05 Jul 2026 21:23:04 +0000
Message-ID: <538786.patch.a66fe2a0cc78@nixpkgs.nixlore.dev>
In-Reply-To: <538786@nixpkgs.nixlore.dev>
References: <538786@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/538786/commits/a66fe2a0cc783c6afadcfa007ae0842fcc67fe75
X-GitHub-Login: jmbaur
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

This makes the derivation name for peakrdl-cli consistent with that of
the project name in pyproject.toml.
---
 .../python-modules/peakrdl-cli/default.nix    | 45 +++++++++++++++++++
 .../python-modules/peakrdl/default.nix        | 45 -------------------
 pkgs/top-level/python-aliases.nix             |  1 +
 pkgs/top-level/python-packages.nix            |  4 +-
 4 files changed, 48 insertions(+), 47 deletions(-)
 create mode 100644 pkgs/development/python-modules/peakrdl-cli/default.nix
 delete mode 100644 pkgs/development/python-modules/peakrdl/default.nix

diff --git a/pkgs/development/python-modules/peakrdl-cli/default.nix b/pkgs/development/python-modules/peakrdl-cli/default.nix
new file mode 100644
index 000000000000..112089c410d8
--- /dev/null
+++ b/pkgs/development/python-modules/peakrdl-cli/default.nix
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
+buildPythonPackage (finalAttrs: {
+  pname = "peakrdl-cli";
+  version = "1.5.0";
+
+  pyproject = true;
+
+  src = fetchFromGitHub {
+    owner = "SystemRDL";
+    repo = "PeakRDL";
+    tag = "v${finalAttrs.version}";
+    hash = "sha256-SqLhOzx0gUVG8k4ikNbx8p1vO/ZqTQ/KAtidRWM2SZI=";
+  };
+  sourceRoot = "${finalAttrs.src.name}/peakrdl-cli";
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
+})
diff --git a/pkgs/development/python-modules/peakrdl/default.nix b/pkgs/development/python-modules/peakrdl/default.nix
deleted file mode 100644
index afa16f433a2b..000000000000
--- a/pkgs/development/python-modules/peakrdl/default.nix
+++ /dev/null
@@ -1,45 +0,0 @@
-{
-  buildPythonPackage,
-  fetchFromGitHub,
-  gitUpdater,
-  lib,
-  setuptools,
-  setuptools-scm,
-  systemrdl-compiler,
-  typing-extensions,
-}:
-
-buildPythonPackage rec {
-  pname = "peakrdl";
-  version = "1.5.0";
-
-  pyproject = true;
-
-  src = fetchFromGitHub {
-    owner = "SystemRDL";
-    repo = "PeakRDL";
-    tag = "v${version}";
-    hash = "sha256-SqLhOzx0gUVG8k4ikNbx8p1vO/ZqTQ/KAtidRWM2SZI=";
-  };
-  sourceRoot = "${src.name}/peakrdl-cli";
-
-  build-system = [
-    setuptools
-    setuptools-scm
-  ];
-
-  dependencies = [
-    systemrdl-compiler
-    typing-extensions
-  ];
-
-  passthru.updateScript = gitUpdater { rev-prefix = "v"; };
-
-  meta = {
-    description = "Control and status register code generator toolchain";
-    homepage = "https://peakrdl.readthedocs.io/";
-    license = lib.licenses.lgpl3;
-    maintainers = [ lib.maintainers.jmbaur ];
-    mainProgram = "peakrdl";
-  };
-}
diff --git a/pkgs/top-level/python-aliases.nix b/pkgs/top-level/python-aliases.nix
index 16df0610345a..e59d88ce3f66 100644
--- a/pkgs/top-level/python-aliases.nix
+++ b/pkgs/top-level/python-aliases.nix
@@ -417,6 +417,7 @@ mapAliases {
   pathpy = throw "'pathpy' has been renamed to/replaced by 'path'"; # Converted to throw 2025-10-29
   pcbnew-transition = throw "'pcbnew-transition' has been renamed to/replaced by 'pcbnewtransition'"; # Converted to throw 2025-10-29
   pdfminer = throw "'pdfminer' has been renamed to/replaced by 'pdfminer-six'"; # Converted to throw 2025-10-29
+  peakrdl = throw "'peakrdl' has been renamed to/replaced by 'peakrdl-cli'"; # added 2026-07-14
   pep257 = throw "'pep257' has been renamed to/replaced by 'pydocstyle'"; # Converted to throw 2025-10-29
   percol = throw "percol has been removed because it hasn't been updated since 2019"; # added 2025-05-25
   pilight = throw "'pilight' has been removed, because it is unmaintained since 2019 and the integration was removed from Home Assistant."; # added 2026-05-06
diff --git a/pkgs/top-level/python-packages.nix b/pkgs/top-level/python-packages.nix
index 1ccb3285fe6d..3694b06b8468 100644
--- a/pkgs/top-level/python-packages.nix
+++ b/pkgs/top-level/python-packages.nix
@@ -12967,10 +12967,10 @@ self: super: with self; {
 
   peacasso = callPackage ../development/python-modules/peacasso { };
 
-  peakrdl = callPackage ../development/python-modules/peakrdl { };
-
   peakrdl-cheader = callPackage ../development/python-modules/peakrdl-cheader { };
 
+  peakrdl-cli = callPackage ../development/python-modules/peakrdl-cli { };
+
   peakrdl-ipxact = callPackage ../development/python-modules/peakrdl-ipxact { };
 
   peakrdl-markdown = callPackage ../development/python-modules/peakrdl-markdown { };
