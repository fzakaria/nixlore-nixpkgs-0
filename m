From: "Tom Vincent" <git@tlvince.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] python312Packages.rknn-toolkit-lite2: init at 2.5.0
Date: Sun, 11 Oct 2026 09:09:33 +0000
Message-ID: <572744.patch.6a6659f2b071@nixpkgs.nixlore.dev>
In-Reply-To: <572744@nixpkgs.nixlore.dev>
References: <572744@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/572744/commits/6a6659f2b07150bf4628432ca6c3451ef0ddfbc9
X-GitHub-Login: tlvince
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/by-name/li/librknnrt/package.nix         | 56 +++++++++++++++
 .../rknn-toolkit-lite2/default.nix            | 70 +++++++++++++++++++
 pkgs/top-level/python-packages.nix            |  2 +
 3 files changed, 128 insertions(+)
 create mode 100644 pkgs/by-name/li/librknnrt/package.nix
 create mode 100644 pkgs/development/python-modules/rknn-toolkit-lite2/default.nix

diff --git a/pkgs/by-name/li/librknnrt/package.nix b/pkgs/by-name/li/librknnrt/package.nix
new file mode 100644
index 000000000000..a1fafc50b550
--- /dev/null
+++ b/pkgs/by-name/li/librknnrt/package.nix
@@ -0,0 +1,56 @@
+{
+  autoPatchelfHook,
+  fetchurl,
+  lib,
+  stdenv,
+}:
+
+let
+  sdkRevision = "2c723177a94fac65cbc036d722907ddbc91980cf";
+  license = fetchurl {
+    url = "https://raw.githubusercontent.com/airockchip/rknn-toolkit2/${sdkRevision}/LICENSE";
+    hash = "sha256-0AW0qaeHrBAj/H01PZ8mMEfokrTtuSBzA5FeSim5PI4=";
+  };
+in
+stdenv.mkDerivation {
+  pname = "librknnrt";
+  version = "2.5.0";
+
+  src = fetchurl {
+    url = "https://raw.githubusercontent.com/airockchip/rknn-toolkit2/${sdkRevision}/rknpu2/runtime/Linux/librknn_api/aarch64/librknnrt.so";
+    hash = "sha256-S2zFdb7fiVKxPbSxGQ+js9KsIT8AvndP9szRnWUZcMA=";
+  };
+
+  dontUnpack = true;
+
+  strictDeps = true;
+  __structuredAttrs = true;
+
+  nativeBuildInputs = [ autoPatchelfHook ];
+  buildInputs = [ stdenv.cc.cc.lib ];
+
+  installPhase = ''
+    runHook preInstall
+
+    install -Dm755 "$src" "$out/lib/librknnrt.so"
+    install -Dm644 ${license} "$out/share/licenses/librknnrt/LICENSE"
+
+    runHook postInstall
+  '';
+
+  passthru.sdkLicense = license;
+
+  meta = {
+    description = "Rockchip NPU runtime library";
+    homepage = "https://github.com/airockchip/rknn-toolkit2";
+    changelog = "https://github.com/airockchip/rknn-toolkit2/releases";
+    maintainers = with lib.maintainers; [ tlvince ];
+    longDescription = ''
+      Proprietary Rockchip RKNN SDK runtime. Distribution and use are governed
+      by the license file installed in share/licenses/librknnrt/LICENSE.
+    '';
+    sourceProvenance = [ lib.sourceTypes.binaryNativeCode ];
+    license = lib.licenses.unfree;
+    platforms = [ "aarch64-linux" ];
+  };
+}
diff --git a/pkgs/development/python-modules/rknn-toolkit-lite2/default.nix b/pkgs/development/python-modules/rknn-toolkit-lite2/default.nix
new file mode 100644
index 000000000000..bc2ca618a1a0
--- /dev/null
+++ b/pkgs/development/python-modules/rknn-toolkit-lite2/default.nix
@@ -0,0 +1,70 @@
+{
+  autoPatchelfHook,
+  buildPythonPackage,
+  fetchPypi,
+  lib,
+  librknnrt,
+  numpy,
+  psutil,
+  python,
+  ruamel-yaml,
+  stdenv,
+}:
+
+let
+  version = "2.5.0";
+
+  format = "wheel";
+in
+buildPythonPackage {
+  pname = "rknn-toolkit-lite2";
+  inherit version;
+  format = "wheel";
+  # Pinned to the cp312 wheel, the newest tag upstream publishes (no cp313/cp314).
+  disabled = lib.versions.majorMinor python.version != "3.12";
+
+  strictDeps = true;
+  __structuredAttrs = true;
+
+  src = fetchPypi {
+    pname = "rknn_toolkit_lite2";
+    inherit version format;
+    dist = "cp312";
+    python = "cp312";
+    abi = "cp312";
+    platform = "manylinux_2_17_aarch64.manylinux2014_aarch64";
+    hash = "sha256-V6Wh+Wf/iKH5M6vBWmTPEds3+0BsAMthDyClZuwjEWE=";
+  };
+
+  nativeBuildInputs = [ autoPatchelfHook ];
+
+  # The binding loads this library by its absolute /usr/lib path at runtime.
+  buildInputs = [
+    librknnrt
+    stdenv.cc.cc.lib
+  ];
+
+  dependencies = [
+    numpy
+    psutil
+    ruamel-yaml
+  ];
+
+  postInstall = ''
+    install -Dm644 ${librknnrt.sdkLicense} "$out/share/licenses/rknn-toolkit-lite2/LICENSE"
+  '';
+
+  # The top-level package is empty; importing the API loads the compiled
+  # extensions without initializing an NPU or downloading a model.
+  pythonImportsCheck = [ "rknnlite.api" ];
+
+  meta = {
+    description = "Python Lite API for Rockchip NPU inference";
+    homepage = "https://github.com/airockchip/rknn-toolkit2/tree/master/rknn-toolkit-lite2";
+    changelog = "https://github.com/airockchip/rknn-toolkit2/releases";
+    maintainers = with lib.maintainers; [ tlvince ];
+    sourceProvenance = [ lib.sourceTypes.binaryNativeCode ];
+    license = lib.licenses.unfree;
+    platforms = [ "aarch64-linux" ];
+  };
+}
diff --git a/pkgs/top-level/python-packages.nix b/pkgs/top-level/python-packages.nix
index 12945a0a3c89..0b21df6fa698 100644
--- a/pkgs/top-level/python-packages.nix
+++ b/pkgs/top-level/python-packages.nix
@@ -18315,6 +18315,8 @@ self: super: with self; {
 
   rkm-codes = callPackage ../development/python-modules/rkm-codes { };
 
+  rknn-toolkit-lite2 = callPackage ../development/python-modules/rknn-toolkit-lite2 { };
+
   rlax = callPackage ../development/python-modules/rlax { };
 
   rlcard = callPackage ../development/python-modules/rlcard { };
