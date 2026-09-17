From: =?utf-8?q?J=C3=A9r=C3=A9my_Audiger?= <jeremy.audiger@icloud.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] python3Packages.mistralai-vibe-local-harness: init at 0.4.8
Date: Thu, 17 Sep 2026 16:54:54 +0000
Message-ID: <564285.patch.bf05ee860b78@nixpkgs.nixlore.dev>
In-Reply-To: <564285@nixpkgs.nixlore.dev>
References: <564285@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/564285/commits/bf05ee860b78a2d2135b41c27eeeada435c402fc
X-GitHub-Login: jaudiger
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 .../mistralai-vibe-local-harness/default.nix  | 100 ++++++++++++++++++
 pkgs/top-level/python-packages.nix            |   4 +
 2 files changed, 104 insertions(+)
 create mode 100644 pkgs/development/python-modules/mistralai-vibe-local-harness/default.nix

diff --git a/pkgs/development/python-modules/mistralai-vibe-local-harness/default.nix b/pkgs/development/python-modules/mistralai-vibe-local-harness/default.nix
new file mode 100644
index 000000000000..874dc16b1a88
--- /dev/null
+++ b/pkgs/development/python-modules/mistralai-vibe-local-harness/default.nix
@@ -0,0 +1,100 @@
+{
+  lib,
+  stdenv,
+  python,
+  buildPythonPackage,
+  fetchPypi,
+
+  # nativeBuildInputs
+  autoPatchelfHook,
+
+  # dependencies
+  anyio,
+  certifi,
+  httpx,
+  mcp,
+  mistralai,
+  opentelemetry-api,
+  pydantic,
+  rfc8785,
+  truststore,
+}:
+
+let
+  platforms = {
+    x86_64-linux = {
+      name = "manylinux_2_28_x86_64";
+      hashes = {
+        cp312 = "sha256-YB3esbdTEGGBFtP1xjBf9yDU9DF7jARwyOK8VSu/HEU=";
+      };
+    };
+    aarch64-linux = {
+      name = "manylinux_2_28_aarch64";
+      hashes = {
+        cp312 = "sha256-C3Ndi70LgbXoYa6NqhsZSmRK/tPoguvEgD7QrbSFKcw=";
+      };
+    };
+    aarch64-darwin = {
+      name = "macosx_11_0_arm64";
+      hashes = {
+        cp312 = "sha256-+XiH5c3zO4++nfoBjeDsyzph1HNYwHX4MsWgI48vJ/I=";
+      };
+    };
+  };
+  currentPlatform =
+    platforms.${stdenv.hostPlatform.system}
+      or (throw "mistralai-vibe-local-harness is not supported on ${stdenv.hostPlatform.system}");
+
+  dist = "cp${lib.replaceStrings [ "." ] [ "" ] python.pythonVersion}";
+in
+buildPythonPackage (finalAttrs: {
+  pname = "mistralai-vibe-local-harness";
+  version = "0.5.1";
+  format = "wheel";
+  __structuredAttrs = true;
+
+  src = fetchPypi {
+    pname = "mistralai_vibe_local_harness";
+    inherit (finalAttrs) version;
+    format = "wheel";
+    inherit dist;
+    python = dist;
+    abi = "abi3";
+    platform = currentPlatform.name;
+    hash =
+      currentPlatform.hashes.${dist}
+        or (throw "python${python.pythonVersion}Packages.mistralai-vibe-local-harness is not supported");
+  };
+
+  nativeBuildInputs = lib.optionals stdenv.hostPlatform.isLinux [
+    autoPatchelfHook
+  ];
+
+  pythonRelaxDeps = [
+    "certifi"
+  ];
+  dependencies = [
+    anyio
+    certifi
+    httpx
+    mcp
+    mistralai
+    opentelemetry-api
+    pydantic
+    rfc8785
+    truststore
+  ];
+
+  pythonImportsCheck = [ "mistralai_vibe_local_harness" ];
+
+  # No tests
+  doCheck = false;
+
+  meta = {
+    description = "Local unified harness runtime and native bindings for Vibe";
+    homepage = "https://pypi.org/project/mistralai-vibe-local-harness/";
+    license = lib.licenses.asl20;
+    platforms = lib.attrNames platforms;
+    sourceProvenance = with lib.sourceTypes; [ binaryNativeCode ];
+  };
+})
diff --git a/pkgs/top-level/python-packages.nix b/pkgs/top-level/python-packages.nix
index 27f82626d138..0ce147d29334 100644
--- a/pkgs/top-level/python-packages.nix
+++ b/pkgs/top-level/python-packages.nix
@@ -10915,6 +10915,10 @@ self: super: with self; {
 
   mistralai = callPackage ../development/python-modules/mistralai { };
 
+  mistralai-vibe-local-harness =
+    callPackage ../development/python-modules/mistralai-vibe-local-harness
+      { };
+
   mistune = callPackage ../development/python-modules/mistune { };
 
   mistune_2 = callPackage ../development/python-modules/mistune/2.nix { };
