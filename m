From: "George Huebner" <george@feyor.sh>
To: nixpkgs@nixlore.dev
Subject: [PATCH 5/9] python3Packages.pyxdia: init at 0.1.0
Date: Thu, 05 Feb 2026 16:45:08 +0000
Message-ID: <487341.patch.9e3f5bcc5da2@nixpkgs.nixlore.dev>
In-Reply-To: <487341@nixpkgs.nixlore.dev>
References: <487341@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/487341/commits/9e3f5bcc5da23e7e44b4bb410d7c8337020c117c
X-GitHub-Login: Feyorsh
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 .../python-modules/pyxdia/default.nix         | 104 ++++++++++++++++++
 pkgs/top-level/python-packages.nix            |   2 +
 2 files changed, 106 insertions(+)
 create mode 100644 pkgs/development/python-modules/pyxdia/default.nix

diff --git a/pkgs/development/python-modules/pyxdia/default.nix b/pkgs/development/python-modules/pyxdia/default.nix
new file mode 100644
index 000000000000..9ce14413e09b
--- /dev/null
+++ b/pkgs/development/python-modules/pyxdia/default.nix
@@ -0,0 +1,104 @@
+{
+  lib,
+  stdenv,
+  pkgsCross,
+  buildPythonPackage,
+  fetchFromGitHub,
+  fetchzip,
+  fetchpatch,
+  pytestCheckHook,
+  setuptools,
+  blink,
+}:
+let
+  version = "0.1.0";
+  src = fetchFromGitHub {
+    owner = "mborgerson";
+    repo = "xdia";
+    tag = "v${version}";
+    hash = "sha256-VfA4xaszdd8ZhPdbEsawDzzl2F4tM4vk8uQIuDpULE0=";
+  };
+
+  xdia = fetchzip {
+    url = "https://github.com/mborgerson/xdia/releases/download/v${version}/xdia.zip";
+    hash = "sha256-/r60NLacyL92drPpligmom5Eb3wNfzTJ0M0cieu7Ouw=";
+    stripRoot = false;
+  };
+
+  xdialdr =
+    {
+      stdenv,
+      cmake,
+      icu,
+    }:
+    stdenv.mkDerivation {
+      pname = "xdialdr";
+      inherit version src;
+
+      nativeBuildInputs = [ cmake ];
+
+      cmakeFlags = [
+        (lib.cmakeFeature "CMAKE_EXE_LINKER_FLAGS" "-Wl,-z,common-page-size=65536,-z,max-page-size=65536")
+      ];
+
+      buildInputs = [ icu ];
+
+      patches = [
+        (fetchpatch {
+          url = "https://aur.archlinux.org/cgit/aur.git/plain/fix-pyproject.patch?h=python-pyxdia";
+          hash = "sha256-WnerNR3VRJqLNSfTgXaCmYfCfhzLXvA8dsVL46DofIM=";
+        })
+        (fetchpatch {
+          url = "https://aur.archlinux.org/cgit/aur.git/plain/fix-cmake.patch?h=python-pyxdia";
+          hash = "sha256-Hj+HYlYOCkOpNSnHjn0wHSadJSH7iNUqYLkCCtzHIsI=";
+        })
+      ];
+
+      postPatch = ''
+        for f in src/{pe-loader/common.h,xdia/PrintSymbol.cpp,DIA2Dump/PrintSymbol.cpp}; do
+            substituteInPlace $f --replace-fail "<malloc.h>" "<stdlib.h>"
+        done
+      '';
+    };
+in
+buildPythonPackage {
+  pname = "pyxdia";
+  inherit version src;
+  pyproject = true;
+
+  sourceRoot = "source/pyxdia";
+
+  build-system = [ setuptools ];
+
+  nativeCheckInputs = [ pytestCheckHook ];
+
+  preBuild = ''
+    mkdir -p pyxdia/bin
+    ln -s ${xdia}/{msdia140.dll,xdia.exe} pyxdia/bin/
+    ln -s ${pkgsCross.musl64.pkgsStatic.callPackage xdialdr { }}/xdialdr pyxdia/bin/
+  ''
+  + lib.optionalString (stdenv.hostPlatform.system != "x86_64-linux") ''
+    ln -s ${lib.getExe' blink "blink"} pyxdia/bin/
+  '';
+
+  preCheck = ''
+    export PDB_TEST_FILES=$src/tests
+  '';
+
+  pythonImportsCheck = [ "pyxdia" ];
+
+  meta = {
+    description = "Tool to extract data from PDB files";
+    homepage = "https://github.com/mborgerson/xdia";
+    sourceProvenance = with lib.sourceTypes; [
+      fromSource
+      binaryNativeCode
+    ];
+    license = with lib.licenses; [
+      mit
+      lgpl21Only
+    ];
+    maintainers = with lib.maintainers; [ feyorsh ];
+    broken = stdenv.hostPlatform.isDarwin;
+  };
+}
diff --git a/pkgs/top-level/python-packages.nix b/pkgs/top-level/python-packages.nix
index a947827ad93c..8bc0412b4540 100644
--- a/pkgs/top-level/python-packages.nix
+++ b/pkgs/top-level/python-packages.nix
@@ -16348,6 +16348,8 @@ self: super: with self; {
 
   pyxdg = callPackage ../development/python-modules/pyxdg { };
 
+  pyxdia = callPackage ../development/python-modules/pyxdia { };
+
   pyxeoma = callPackage ../development/python-modules/pyxeoma { };
 
   pyxiaomigateway = callPackage ../development/python-modules/pyxiaomigateway { };
