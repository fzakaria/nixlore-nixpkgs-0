From: =?utf-8?q?L=C3=A1szl=C3=B3_Vask=C3=B3?= <1771332+vlaci@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] python3Packages.pyghidra: init at 12.0
Date: Thu, 02 Oct 2025 15:22:50 +0000
Message-ID: <448010.patch.72419f1e1cb6@nixpkgs.nixlore.dev>
In-Reply-To: <448010@nixpkgs.nixlore.dev>
References: <448010@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/448010/commits/72419f1e1cb67a33e51ad5448449abaff7b6867c
X-GitHub-Login: vlaci
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

The package is available on pypi but it is built from Ghidra
sources[^1]. I packaged it directly from Ghidra sources, so nixpkgs
always has a consistent version of the two.

`pyghidra` can be started both by using the provided cli script or by
importing the packages from a Python program.

[^1]: https://github.com/NationalSecurityAgency/ghidra/blob/master/Ghidra/Features/PyGhidra/src/main/py
---
 .../python-modules/pyghidra/default.nix       | 31 +++++++++++++++++++
 pkgs/tools/security/ghidra/build.nix          |  2 ++
 pkgs/top-level/python-packages.nix            |  2 ++
 3 files changed, 35 insertions(+)
 create mode 100644 pkgs/development/python-modules/pyghidra/default.nix

diff --git a/pkgs/development/python-modules/pyghidra/default.nix b/pkgs/development/python-modules/pyghidra/default.nix
new file mode 100644
index 000000000000..feb2f86b662e
--- /dev/null
+++ b/pkgs/development/python-modules/pyghidra/default.nix
@@ -0,0 +1,31 @@
+{
+  lib,
+  ghidra,
+  buildPythonPackage,
+  jpype1,
+  setuptools,
+}:
+
+buildPythonPackage {
+  pname = "pyghidra";
+  inherit (ghidra) version;
+
+  src = ghidra.src + "/Ghidra/Features/PyGhidra/src/main/py";
+
+  pyproject = true;
+
+  build-system = [ setuptools ];
+  dependencies = [ jpype1 ];
+  pythonRelaxDeps = [ "jpype1" ];
+
+  makeWrapperArgs = [
+    "--set GHIDRA_INSTALL_DIR ${ghidra}/lib/ghidra"
+    "--prefix PATH : ${lib.makeBinPath [ ghidra.jdk ]}"
+  ];
+
+  meta = ghidra.meta // {
+    description = "Python library that provides direct access to the Ghidra API within a native CPython 3 interpreter using JPype";
+    mainProgram = "pyghidra";
+    maintainers = with lib.maintainers; [ vlaci ];
+  };
+}
diff --git a/pkgs/tools/security/ghidra/build.nix b/pkgs/tools/security/ghidra/build.nix
index f620fdfcc18b..75088470fe85 100644
--- a/pkgs/tools/security/ghidra/build.nix
+++ b/pkgs/tools/security/ghidra/build.nix
@@ -196,6 +196,8 @@ stdenv.mkDerivation (finalAttrs: {
       buildGhidraScripts
       ;
 
+    jdk = openjdk21;
+
     withExtensions = callPackage ./with-extensions.nix { ghidra = finalAttrs.finalPackage; };
   };
 
diff --git a/pkgs/top-level/python-packages.nix b/pkgs/top-level/python-packages.nix
index 56376101a6cb..84217d337f91 100644
--- a/pkgs/top-level/python-packages.nix
+++ b/pkgs/top-level/python-packages.nix
@@ -13504,6 +13504,8 @@ self: super: with self; {
 
   pygetwindow = callPackage ../development/python-modules/pygetwindow { };
 
+  pyghidra = callPackage ../development/python-modules/pyghidra { };
+
   pyghmi = callPackage ../development/python-modules/pyghmi { };
 
   pygit2 = callPackage ../development/python-modules/pygit2 { };
