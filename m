From: "Sizhe Zhao" <prc.zhao@outlook.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 3/6] python3Packages.tokenspeed-triton-bin: init at 3.7.10.post20260531
Date: Thu, 04 Jun 2026 07:48:40 +0000
Message-ID: <527879.patch.4d411b125145@nixpkgs.nixlore.dev>
In-Reply-To: <527879@nixpkgs.nixlore.dev>
References: <527879@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/527879/commits/4d411b1251455e9b90672c0f3f9cb3b68f5432ba
X-GitHub-Login: Prince213
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 .../python-modules/tokenspeed-triton/bin.nix  | 73 +++++++++++++++++++
 pkgs/top-level/python-packages.nix            |  2 +
 2 files changed, 75 insertions(+)
 create mode 100644 pkgs/development/python-modules/tokenspeed-triton/bin.nix

diff --git a/pkgs/development/python-modules/tokenspeed-triton/bin.nix b/pkgs/development/python-modules/tokenspeed-triton/bin.nix
new file mode 100644
index 000000000000..6b7b834a98de
--- /dev/null
+++ b/pkgs/development/python-modules/tokenspeed-triton/bin.nix
@@ -0,0 +1,73 @@
+{
+  lib,
+  buildPythonPackage,
+  fetchPypi,
+  python,
+  pythonAtLeast,
+  stdenv,
+
+  # nativeBuildInputs
+  autoPatchelfHook,
+  pypaInstallHook,
+  wheelUnpackHook,
+
+  # buildInputs
+  zlib,
+}:
+let
+  inherit (stdenv.hostPlatform) system;
+  pythonVersion = if pythonAtLeast "3.12" then "3.12" else python.pythonVersion;
+  abiTag = if pythonAtLeast "3.12" then "abi3" else pythonTag;
+  pythonTag = "cp${lib.replaceStrings [ "." ] [ "" ] pythonVersion}";
+
+  hashes = {
+    aarch64-linux = {
+      cp310 = "sha256-rRex0Y8vvOsLsJO+gxeZNkRF+iT/79IWQ5ShvwZJm3Y=";
+      cp311 = "sha256-Ds3Y1+o63Z19ckG4NcgMEthCZSvWsg3NhNsYojXhYIQ=";
+      abi3 = "sha256-Fs0KP8HP/rRYp+A+hohxT0n98LWhCL/KmZ9GWXw/qrs=";
+    };
+    x86_64-linux = {
+      cp310 = "sha256-GGrclq8qFWW1Z27JIvYSZdf+u5pK6KK/5ioTigYMJ7Y=";
+      cp311 = "sha256-Ur4JbdxSJcbyNF4NCQrStWRmqFu+uGbMEaIOD+Pd4b8=";
+      abi3 = "sha256-uQrEHn8VkzeXVF/xqegDqdi+tMqbpw9tQang/CZIT1w=";
+    };
+  };
+in
+buildPythonPackage (finalAttrs: {
+  pname = "tokenspeed-triton";
+  version = "3.7.10.post20260531";
+  pyproject = false;
+  __structuredAttrs = true;
+
+  src = fetchPypi {
+    format = "wheel";
+    pname = "tokenspeed_triton";
+    inherit (finalAttrs) version;
+    dist = pythonTag;
+    python = pythonTag;
+    abi = abiTag;
+    platform = "manylinux_2_27_${stdenv.hostPlatform.uname.processor}.manylinux_2_28_${stdenv.hostPlatform.uname.processor}";
+    hash = hashes.${system}.${abiTag} or (throw "Unsupported system: ${system}");
+  };
+
+  nativeBuildInputs = [
+    autoPatchelfHook
+    pypaInstallHook
+    wheelUnpackHook
+  ];
+
+  buildInputs = [ zlib ];
+
+  pythonImportsCheck = [ "tokenspeed_triton" ];
+
+  meta = {
+    description = "Language and compiler for custom Deep Learning operations";
+    homepage = "https://github.com/lightseekorg/triton";
+    downloadPage = "https://pypi.org/project/tokenspeed-triton/#files";
+    changelog = "https://github.com/lightseekorg/triton/releases/tag/v${finalAttrs.version}";
+    license = lib.licenses.mit;
+    sourceProvenance = with lib.sourceTypes; [ binaryNativeCode ];
+    maintainers = with lib.maintainers; [ prince213 ];
+    platforms = lib.attrNames hashes;
+  };
+})
diff --git a/pkgs/top-level/python-packages.nix b/pkgs/top-level/python-packages.nix
index 413bf4899c55..3fa73bbd6cea 100644
--- a/pkgs/top-level/python-packages.nix
+++ b/pkgs/top-level/python-packages.nix
@@ -19802,6 +19802,8 @@ self: super: with self; {
 
   tokenspeed-triton = callPackage ../development/python-modules/tokenspeed-triton { };
 
+  tokenspeed-triton-bin = callPackage ../development/python-modules/tokenspeed-triton/bin.nix { };
+
   tokentrim = callPackage ../development/python-modules/tokentrim { };
 
   tololib = callPackage ../development/python-modules/tololib { };
