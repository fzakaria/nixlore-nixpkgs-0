From: "Connor Nelson" <Connor@ConnorNelson.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 05/18] python3Packages.pyxdia: init at 0.1.1
Date: Thu, 20 Aug 2026 23:03:05 +0000
Message-ID: <554851.patch.68612385e45d@nixpkgs.nixlore.dev>
In-Reply-To: <554851@nixpkgs.nixlore.dev>
References: <554851@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/554851/commits/68612385e45db4a9b209d1b27eb70deba7a90f40
X-GitHub-Login: ConnorNelson
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Add the optional PDB reader used by CLE.

https://github.com/mborgerson/xdia

Assisted-by: OpenAI Codex (GPT-6)
---
 .../python-modules/pyxdia/default.nix         | 107 ++++++++++++++++++
 pkgs/top-level/python-packages.nix            |   2 +
 2 files changed, 109 insertions(+)
 create mode 100644 pkgs/development/python-modules/pyxdia/default.nix

diff --git a/pkgs/development/python-modules/pyxdia/default.nix b/pkgs/development/python-modules/pyxdia/default.nix
new file mode 100644
index 000000000000..90f7a4ff81c3
--- /dev/null
+++ b/pkgs/development/python-modules/pyxdia/default.nix
@@ -0,0 +1,107 @@
+{
+  lib,
+  stdenv,
+  pkgsCross,
+  buildPythonPackage,
+  fetchFromGitHub,
+  fetchzip,
+  pytestCheckHook,
+  pythonOlder,
+  setuptools,
+  blink,
+}:
+
+let
+  version = "0.1.1";
+
+  src = fetchFromGitHub {
+    owner = "mborgerson";
+    repo = "xdia";
+    tag = "v${version}";
+    hash = "sha256-9GXRg2rMQ34OWyhRisxX3zYdrT9lWZb1byFmHKWkxVU=";
+  };
+
+  xdia = fetchzip {
+    url = "https://github.com/mborgerson/xdia/releases/download/v${version}/xdia.zip";
+    hash = "sha256-lPAv279asABhGWcAhimu4QCaJcZksrzgzVvolO5vlFI=";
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
+      __structuredAttrs = true;
+
+      nativeBuildInputs = [ cmake ];
+      buildInputs = [ icu ];
+
+      # pyxdia only needs the loader.
+      buildPhase = ''
+        runHook preBuild
+        cmake --build . --target xdialdr --parallel "$NIX_BUILD_CORES"
+        runHook postBuild
+      '';
+
+      installPhase = ''
+        runHook preInstall
+        install -Dm755 src/xdialdr "$out/bin/xdialdr"
+        install -Dm644 ../src/xdia-loader/xdialdr.LICENSE.txt \
+          "$out/share/licenses/xdialdr/xdialdr.LICENSE.txt"
+        runHook postInstall
+      '';
+    };
+in
+buildPythonPackage {
+  pname = "pyxdia";
+  inherit version src;
+  pyproject = true;
+  sourceRoot = "source/pyxdia";
+
+  disabled = pythonOlder "3.12";
+
+  build-system = [ setuptools ];
+
+  nativeCheckInputs = [ pytestCheckHook ];
+
+  preBuild = ''
+    mkdir -p pyxdia/bin
+    ln -s ${xdia}/{msdia140.dll,xdia.exe} pyxdia/bin/
+    ln -s ${pkgsCross.musl64.pkgsStatic.callPackage xdialdr { }}/bin/xdialdr pyxdia/bin/
+  ''
+  # xdialdr is an x86_64-linux executable; emulate it on other systems.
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
+    changelog = "https://github.com/mborgerson/xdia/releases/tag/v${version}";
+    sourceProvenance = with lib.sourceTypes; [
+      fromSource
+      binaryNativeCode
+    ];
+    license = with lib.licenses; [
+      mit
+      lgpl21Only
+      unfreeRedistributable
+    ];
+    maintainers = with lib.maintainers; [
+      connornelson
+      feyorsh
+    ];
+    broken = stdenv.hostPlatform.isDarwin;
+  };
+}
diff --git a/pkgs/top-level/python-packages.nix b/pkgs/top-level/python-packages.nix
index 6a8f34c5257d..5b6440bbd732 100644
--- a/pkgs/top-level/python-packages.nix
+++ b/pkgs/top-level/python-packages.nix
@@ -17665,6 +17665,8 @@ self: super: with self; {
 
   pyxdg = callPackage ../development/python-modules/pyxdg { };
 
+  pyxdia = callPackage ../development/python-modules/pyxdia { };
+
   pyxeoma = callPackage ../development/python-modules/pyxeoma { };
 
   pyxiaomigateway = callPackage ../development/python-modules/pyxiaomigateway { };
