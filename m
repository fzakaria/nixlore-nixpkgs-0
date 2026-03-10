From: "cobbn" <npcobb2003@gmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 02/10] ufbt: added platform and maintainer info to match standard
Date: Tue, 10 Mar 2026 01:22:16 +0000
Message-ID: <498413.patch.cf7839b8e916@nixpkgs.nixlore.dev>
In-Reply-To: <498413@nixpkgs.nixlore.dev>
References: <498413@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/498413/commits/cf7839b8e916c72ac11a02012b5716e735888c59
X-GitHub-Login: Pignated
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/by-name/uf/ufbt/package.nix | 107 ++++++++++++++++++-------------
 1 file changed, 64 insertions(+), 43 deletions(-)

diff --git a/pkgs/by-name/uf/ufbt/package.nix b/pkgs/by-name/uf/ufbt/package.nix
index bbbfcec67783..c43862612599 100644
--- a/pkgs/by-name/uf/ufbt/package.nix
+++ b/pkgs/by-name/uf/ufbt/package.nix
@@ -15,13 +15,14 @@
   llvmPackages,
   heatshrink,
   protobuf,
-}: let
+}:
+let
   flipper-sdk = fetchzip {
     url = "https://update.flipperzero.one/builds/firmware/1.4.3/flipper-z-f7-sdk-1.4.3.zip";
     hash = "sha256-lU9/dPYg7J/2/KOgOxrf6THypktF0aYUefpaV47/XTk=";
     stripRoot = false;
   };
-  gcc-arm-13-2 = stdenv.mkDerivation rec {
+  gcc-arm-13-2 = stdenv.mkDerivation {
     pname = "gcc-arm-embedded-13.2";
     version = "13.2.Rel1";
     src = fetchurl {
@@ -32,11 +33,16 @@
       mkdir -p $out
       cp -r * $out/
     '';
-    nativeBuildInputs = [autoPatchelfHook];
-    buildInputs = [stdenv.cc.cc.lib ncurses5 python3 libxcrypt-legacy];
+    nativeBuildInputs = [ autoPatchelfHook ];
+    buildInputs = [
+      stdenv.cc.cc.lib
+      ncurses5
+      python3
+      libxcrypt-legacy
+    ];
   };
-  ufbt-python = python3.withPackages (ps:
-    with ps; [
+  ufbt-python = python3.withPackages (
+    ps: with ps; [
       pyserial
       oslex
       ansi
@@ -44,46 +50,61 @@
       pyelftools
       setuptools
       colorlog
-    ]);
+    ]
+  );
 in
-  python3Packages.buildPythonApplication rec {
-    pname = "ufbt";
-    version = "0.2.6";
-    format = "pyproject";
+python3Packages.buildPythonApplication rec {
+  pname = "ufbt";
+  version = "0.2.6";
+  format = "pyproject";
 
-    src = fetchPypi {
-      inherit pname version;
-      hash = "sha256-TxqFiFhZjtLiW7q2ni6mBLwAdYw7Ho7PiXophmFXNjs=";
-    };
+  src = fetchPypi {
+    inherit pname version;
+    hash = "sha256-TxqFiFhZjtLiW7q2ni6mBLwAdYw7Ho7PiXophmFXNjs=";
+  };
 
-    postPatch = ''
-        substituteInPlace pyproject.toml \
-          --replace "setuptools-git-versioning<2" "setuptools-git-versioning"
-        mkdir -p $out/bin
-        ln -s ${gcc-arm-13-2}/bin/arm-none-eabi-gdb $out/bin/arm-none-eabi-gdb-py3
-    '';
+  postPatch = ''
+    substituteInPlace pyproject.toml \
+      --replace "setuptools-git-versioning<2" "setuptools-git-versioning"
+    mkdir -p $out/bin
+    ln -s ${gcc-arm-13-2}/bin/arm-none-eabi-gdb $out/bin/arm-none-eabi-gdb-py3
+  '';
 
-    nativeBuildInputs = [
-      python3Packages.setuptools-git-versioning ];
+  nativeBuildInputs = [
+    python3Packages.setuptools-git-versioning
+  ];
 
-    propagatedBuildInputs = [ ufbt-python ];
-    makeWrapperArgs = [
-      "--set FBT_NOENV 1"
-      "--set UFBT_SDK_PATH ${flipper-sdk}"
-      "--set UFBT_OPENOCD ${lib.getBin openocd}/bin/openocd"
-      "--set UFBT_DFUUTIL ${lib.getBin dfu-util}/bin/dfu-util"
-      "--set UFBT_CLANGD ${lib.getBin llvmPackages.clang-unwrapped}/bin/clangd"
-      "--set UFBT_PROTOC ${lib.getBin protobuf}/bin/protoc"
-      "--set UFBT_HEATSHRINK ${lib.getBin heatshrink}/bin/heatshrink"
-      "--set UFBT_TOOLCHAIN_BINDIR ${gcc-arm-13-2}/bin"
-      "--prefix PYTHONPATH : ${scons}/lib/python${python3.pythonVersion}/site-packages"
-      "--prefix PATH : ${lib.makeBinPath [ufbt-python gcc-arm-13-2 dfu-util openocd llvmPackages.clang-unwrapped heatshrink]}"
-      "--set UFBT_HOME .ufbt_state"
+  propagatedBuildInputs = [ ufbt-python ];
+  makeWrapperArgs = [
+    "--set FBT_NOENV 1"
+    "--set UFBT_SDK_PATH ${flipper-sdk}"
+    "--set UFBT_OPENOCD ${lib.getBin openocd}/bin/openocd"
+    "--set UFBT_DFUUTIL ${lib.getBin dfu-util}/bin/dfu-util"
+    "--set UFBT_CLANGD ${lib.getBin llvmPackages.clang-unwrapped}/bin/clangd"
+    "--set UFBT_PROTOC ${lib.getBin protobuf}/bin/protoc"
+    "--set UFBT_HEATSHRINK ${lib.getBin heatshrink}/bin/heatshrink"
+    "--set UFBT_TOOLCHAIN_BINDIR ${gcc-arm-13-2}/bin"
+    "--prefix PYTHONPATH : ${scons}/lib/python${python3.pythonVersion}/site-packages"
+    "--prefix PATH : ${
+      lib.makeBinPath [
+        ufbt-python
+        gcc-arm-13-2
+        dfu-util
+        openocd
+        llvmPackages.clang-unwrapped
+        heatshrink
+      ]
+    }"
+    "--set UFBT_HOME .ufbt_state"
+  ];
+  meta = with lib; {
+    description = "Micro Flipper Build Tool";
+    homepage = "https://github.com/flipperdevices/flipperzero-ufbt";
+    license = licenses.gpl3Only;
+    maintainers = with lib.maintainers; [ pignated ];
+    platforms = [
+      "x86_64-linux"
     ];
-    meta = with lib; {
-      description = "Micro Flipper Build Tool";
-      homepage = "https://github.com/flipperdevices/flipperzero-ufbt";
-      license = licenses.gpl3Only;
-      mainProgram = "ufbt";
-    };
-  }
+    mainProgram = "ufbt";
+  };
+}
