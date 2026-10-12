From: "Letgamer" <alexstephan005@protonmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 4/8] python3Packages.pyxdia: init at 0.1.1
Date: Mon, 12 Oct 2026 09:56:29 +0000
Message-ID: <573135.patch.9b661ee3ba08@nixpkgs.nixlore.dev>
In-Reply-To: <573135@nixpkgs.nixlore.dev>
References: <573135@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/573135/commits/9b661ee3ba08fab583f17dd513d94b24290c2bcb
X-GitHub-Login: Letgamer
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

we need to fetch the wheels as xdialdr and blink are already included and would otherwise be downloaded at build-time
---
 .../python-modules/pyxdia/default.nix         | 56 +++++++++++++++++++
 pkgs/top-level/python-packages.nix            |  2 +
 2 files changed, 58 insertions(+)
 create mode 100644 pkgs/development/python-modules/pyxdia/default.nix

diff --git a/pkgs/development/python-modules/pyxdia/default.nix b/pkgs/development/python-modules/pyxdia/default.nix
new file mode 100644
index 000000000000..bd40e103d656
--- /dev/null
+++ b/pkgs/development/python-modules/pyxdia/default.nix
@@ -0,0 +1,56 @@
+{
+  lib,
+  stdenv,
+  buildPythonPackage,
+  fetchPypi,
+  pypaInstallHook,
+  wheelUnpackHook,
+}:
+let
+  systemToPlatform = {
+    "x86_64-linux" = "manylinux1_x86_64.manylinux_2_28_x86_64.manylinux_2_5_x86_64";
+    "aarch64-linux" = "manylinux_2_28_aarch64";
+    "x86_64-darwin" = "macosx_13_0_x86_64";
+    "aarch64-darwin" = "macosx_14_0_arm64";
+  };
+
+  platform = systemToPlatform.${stdenv.hostPlatform.system} or (throw "pyxdia: unsupported platform");
+
+  hashes = {
+    "x86_64-linux" = "sha256-890kZ4wY1uoTdyyKFY7epVAasXz3R+QFFjCle/BIhP4=";
+    "aarch64-linux" = "sha256-xTqJNj/w6hJWgdGxp3xxgjWZkuOtvtzCRLo7PBBVJCY=";
+    "x86_64-darwin" = "sha256-4ADDwAyhXcXyLnPIgHLtddTc7Ga7DPhkYuISECHrx0A=";
+    "aarch64-darwin" = "sha256-kIo7xfqeRMOpl+mk+KmxUR7AmVeYspLzB3aNXoBcbHQ=";
+  };
+in
+buildPythonPackage (finalAttrs: {
+  pname = "pyxdia";
+  version = "0.1.1";
+  format = "wheel";
+
+  # We need to fetch the wheels as xdialdr and blink are already included and would otherwise be downloaded at build-time
+  src = fetchPypi {
+    inherit (finalAttrs) pname version;
+    inherit platform;
+    format = "wheel";
+    python = "py3";
+    dist = "py3";
+    abi = "none";
+    hash = hashes.${stdenv.hostPlatform.system};
+  };
+
+  nativeBuildInputs = [
+    pypaInstallHook
+    wheelUnpackHook
+  ];
+
+  pythonImportsCheck = [ "pyxdia" ];
+
+  meta = {
+    description = "Utility to extract useful program information from a PDB file in an easily parsed format";
+    homepage = "https://github.com/mborgerson/xdia";
+    license = lib.licenses.mit;
+    maintainers = with lib.maintainers; [ letgamer ];
+    sourceProvenance = [ lib.sourceTypes.binaryNativeCode ];
+  };
+})
diff --git a/pkgs/top-level/python-packages.nix b/pkgs/top-level/python-packages.nix
index 557ffde69fb4..b739ab471030 100644
--- a/pkgs/top-level/python-packages.nix
+++ b/pkgs/top-level/python-packages.nix
@@ -17635,6 +17635,8 @@ self: super: with self; {
 
   pyxdg = callPackage ../development/python-modules/pyxdg { };
 
+  pyxdia = callPackage ../development/python-modules/pyxdia { };
+
   pyxeoma = callPackage ../development/python-modules/pyxeoma { };
 
   pyxiaomigateway = callPackage ../development/python-modules/pyxiaomigateway { };
